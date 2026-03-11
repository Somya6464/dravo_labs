using System;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Authorization;
using System.Security.Claims;
using GradkoBackend.Services;
using GradkoBackend.DTOs;

namespace GradkoBackend.Controllers
{
    /// <summary>
    /// API controller for authentication operations
    /// </summary>
    [ApiController]
    [Route("v1/[controller]")]
    [Produces("application/json")]
    public class AuthController : ControllerBase
    {
        private readonly IAuthService _authService;

        public AuthController(IAuthService authService)
        {
            _authService = authService;
        }

        /// <summary>
        /// User login endpoint
        /// POST /v1/auth/login
        /// </summary>
        [HttpPost("login")]
        [AllowAnonymous]
        public async Task<IActionResult> Login([FromBody] LoginRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var response = await _authService.LoginAsync(request);
            if (response.Status == 200)
                return Ok(response);

            return StatusCode(response.Status, response);
        }

        /// <summary>
        /// Forgot password endpoint - sends password reset link
        /// POST /v1/auth/forgot-password
        /// </summary>
        [HttpPost("forgot-password")]
        [AllowAnonymous]
        public async Task<IActionResult> ForgotPassword([FromBody] ForgotPasswordRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var response = await _authService.ForgotPasswordAsync(request);
            return Ok(response);
        }

        /// <summary>
        /// Change password endpoint - requires authentication
        /// POST /v1/auth/change-password
        /// </summary>
        [HttpPost("change-password")]
        [Authorize]
        public async Task<IActionResult> ChangePassword([FromBody] ChangePasswordRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var userIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
            if (userIdClaim == null || !int.TryParse(userIdClaim.Value, out var userId))
                return Unauthorized();

            var response = await _authService.ChangePasswordAsync(userId, request);
            return Ok(response);
        }

        /// <summary>
        /// Update user profile endpoint - requires authentication
        /// POST /v1/auth/update-profile
        /// </summary>
        [HttpPost("update-profile")]
        [Authorize]
        public async Task<IActionResult> UpdateProfile([FromBody] UpdateProfileRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var userIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
            if (userIdClaim == null || !int.TryParse(userIdClaim.Value, out var userId))
                return Unauthorized();

            var response = await _authService.UpdateProfileAsync(userId, request);
            return Ok(response);
        }

        /// <summary>
        /// Get user details endpoint - returns dashboard data
        /// GET /v1/auth/get-user-details
        /// </summary>
        [HttpGet("get-user-details")]
        [Authorize]
        public async Task<IActionResult> GetUserDetails()
        {
            var userIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
            if (userIdClaim == null || !int.TryParse(userIdClaim.Value, out var userId))
                return Unauthorized();

            var response = await _authService.GetUserDetailsAsync(userId);
            if (response.Status == 200)
                return Ok(response);

            return StatusCode(response.Status, response);
        }
    }
}
