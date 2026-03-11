using System;
using System.Collections.Generic;

namespace GradkoBackend.DTOs
{
    /// <summary>
    /// DTO for user login request
    /// </summary>
    public class LoginRequest
    {
        public string Email { get; set; }
        public string Password { get; set; }
    }

    /// <summary>
    /// DTO for user login response
    /// </summary>
    public class LoginResponse
    {
        public LoginData Data { get; set; }
        public string Message { get; set; }
        public int Status { get; set; }
    }

    public class LoginData
    {
        public string UserEmail { get; set; }
        public string UserAccountStatus { get; set; }
        public List<string> Roles { get; set; }
        public DateTime UserRegistered { get; set; }
        public string LastName { get; set; }
        public string DisplayName { get; set; }
        public string Token { get; set; }
        public string UserLogin { get; set; }
        public string UserUrl { get; set; }
        public string UserNicename { get; set; }
        public int Id { get; set; }
        public string UserActivationKey { get; set; }
        public string FirstName { get; set; }
    }

    /// <summary>
    /// DTO for change password request
    /// </summary>
    public class ChangePasswordRequest
    {
        public string CurrentPassword { get; set; }
        public string NewPassword { get; set; }
        public string ConfirmPassword { get; set; }
    }

    /// <summary>
    /// DTO for forgot password request
    /// </summary>
    public class ForgotPasswordRequest
    {
        public string Email { get; set; }
    }

    /// <summary>
    /// DTO for update profile request
    /// </summary>
    public class UpdateProfileRequest
    {
        public string FirstName { get; set; }
        public string LastName { get; set; }
        public string DisplayName { get; set; }
        public string UserNicename { get; set; }
    }
}
