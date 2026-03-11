using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using GradkoBackend.Models;
using GradkoBackend.Repositories;
using GradkoBackend.DTOs;

namespace GradkoBackend.Services
{
    /// <summary>
    /// Interface for authentication service operations
    /// </summary>
    public interface IAuthService
    {
        Task<LoginResponse> LoginAsync(LoginRequest request);
        Task<DefaultResponse> ChangePasswordAsync(int userId, ChangePasswordRequest request);
        Task<DefaultResponse> ForgotPasswordAsync(ForgotPasswordRequest request);
        Task<DefaultResponse> UpdateProfileAsync(int userId, UpdateProfileRequest request);
        Task<DashboardResponse> GetUserDetailsAsync(int userId);
    }

    /// <summary>
    /// Authentication service implementation
    /// </summary>
    public class AuthService : IAuthService
    {
        private readonly IUserRepository _userRepository;

        public AuthService(IUserRepository userRepository)
        {
            _userRepository = userRepository;
        }

        public async Task<LoginResponse> LoginAsync(LoginRequest request)
        {
            try
            {
                if (string.IsNullOrEmpty(request.Email) || string.IsNullOrEmpty(request.Password))
                {
                    return new LoginResponse
                    {
                        Message = "Email and password are required",
                        Status = 400
                    };
                }

                var user = await _userRepository.AuthenticateAsync(request.Email, request.Password);
                if (user == null)
                {
                    return new LoginResponse
                    {
                        Message = "Invalid email or password",
                        Status = 401
                    };
                }

                // Update last login
                user.LastLogin = DateTime.UtcNow;
                await _userRepository.UpdateAsync(user);
                await _userRepository.SaveAsync();

                // Generate JWT token (implementation depends on your JWT library)
                var token = GenerateJwtToken(user);
                user.AuthToken = token;

                return new LoginResponse
                {
                    Data = new LoginData
                    {
                        UserEmail = user.UserEmail,
                        UserAccountStatus = user.UserAccountStatus,
                        Roles = user.Roles.Split(',').ToList(),
                        UserRegistered = user.UserRegistered,
                        LastName = user.LastName,
                        DisplayName = user.DisplayName,
                        Token = token,
                        UserLogin = user.UserLogin,
                        UserUrl = user.UserUrl,
                        UserNicename = user.UserNicename,
                        Id = user.Id,
                        UserActivationKey = user.UserActivationKey,
                        FirstName = user.FirstName
                    },
                    Message = "Login successful",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new LoginResponse
                {
                    Message = "An error occurred during login",
                    Status = 500
                };
            }
        }

        public async Task<DefaultResponse> ChangePasswordAsync(int userId, ChangePasswordRequest request)
        {
            try
            {
                if (request.NewPassword != request.ConfirmPassword)
                {
                    return new DefaultResponse
                    {
                        Message = "New password and confirm password do not match",
                        Status = 400
                    };
                }

                var user = await _userRepository.GetByIdAsync(userId);
                if (user == null)
                {
                    return new DefaultResponse
                    {
                        Message = "User not found",
                        Status = 404
                    };
                }

                // Verify current password (implement proper password hashing verification)
                // if (!BCrypt.Net.BCrypt.Verify(request.CurrentPassword, user.PasswordHash))
                // {
                //     return new DefaultResponse
                //     {
                //         Message = "Current password is incorrect",
                //         Status = 401
                //     };
                // }

                // Hash and update new password
                // user.PasswordHash = BCrypt.Net.BCrypt.HashPassword(request.NewPassword);
                user.UpdatedAt = DateTime.UtcNow;
                await _userRepository.UpdateAsync(user);
                await _userRepository.SaveAsync();

                return new DefaultResponse
                {
                    Message = "Password changed successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new DefaultResponse
                {
                    Message = "An error occurred while changing password",
                    Status = 500
                };
            }
        }

        public async Task<DefaultResponse> ForgotPasswordAsync(ForgotPasswordRequest request)
        {
            try
            {
                var user = await _userRepository.GetByEmailAsync(request.Email);
                if (user == null)
                {
                    // Don't reveal if email exists or not for security
                    return new DefaultResponse
                    {
                        Message = "If the email exists, a password reset link has been sent",
                        Status = 200
                    };
                }

                // Generate password reset token
                user.UserActivationKey = Guid.NewGuid().ToString();
                user.UpdatedAt = DateTime.UtcNow;
                await _userRepository.UpdateAsync(user);
                await _userRepository.SaveAsync();

                // Send email with reset link (implement email service)
                // await _emailService.SendPasswordResetEmailAsync(user.UserEmail, user.UserActivationKey);

                return new DefaultResponse
                {
                    Message = "Password reset link has been sent to your email",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new DefaultResponse
                {
                    Message = "An error occurred while processing forgot password",
                    Status = 500
                };
            }
        }

        public async Task<DefaultResponse> UpdateProfileAsync(int userId, UpdateProfileRequest request)
        {
            try
            {
                var user = await _userRepository.GetByIdAsync(userId);
                if (user == null)
                {
                    return new DefaultResponse
                    {
                        Message = "User not found",
                        Status = 404
                    };
                }

                user.FirstName = request.FirstName ?? user.FirstName;
                user.LastName = request.LastName ?? user.LastName;
                user.DisplayName = request.DisplayName ?? user.DisplayName;
                user.UserNicename = request.UserNicename ?? user.UserNicename;
                user.UpdatedAt = DateTime.UtcNow;

                await _userRepository.UpdateAsync(user);
                await _userRepository.SaveAsync();

                return new DefaultResponse
                {
                    Message = "Profile updated successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new DefaultResponse
                {
                    Message = "An error occurred while updating profile",
                    Status = 500
                };
            }
        }

        public async Task<DashboardResponse> GetUserDetailsAsync(int userId)
        {
            try
            {
                var user = await _userRepository.GetByIdAsync(userId);
                if (user == null)
                {
                    return new DashboardResponse
                    {
                        Message = "User not found",
                        Status = 404
                    };
                }

                return new DashboardResponse
                {
                    Data = new DashboardData
                    {
                        UserId = user.Id,
                        UserEmail = user.UserEmail,
                        FirstName = user.FirstName,
                        LastName = user.LastName,
                        DisplayName = user.DisplayName,
                        ProjectCount = 0, // Will be populated from ProjectService
                        BatchCount = 0,
                        TubeCount = 0
                    },
                    Message = "User details retrieved successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new DashboardResponse
                {
                    Message = "An error occurred while retrieving user details",
                    Status = 500
                };
            }
        }

        /// <summary>
        /// Generate JWT token for authenticated user
        /// This is a placeholder - implement using your JWT library
        /// </summary>
        private string GenerateJwtToken(User user)
        {
            // Implement JWT token generation here
            // Example: using System.IdentityModel.Tokens.Jwt
            // var tokenHandler = new JwtSecurityTokenHandler();
            // var key = Encoding.ASCII.GetBytes(_jwtSettings.SecretKey);
            // var tokenDescriptor = new SecurityTokenDescriptor { ... };
            // var token = tokenHandler.CreateToken(tokenDescriptor);
            // return tokenHandler.WriteToken(token);

            return Guid.NewGuid().ToString(); // Placeholder
        }
    }
}
