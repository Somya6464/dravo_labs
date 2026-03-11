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
    /// API controller for sync operations
    /// </summary>
    [ApiController]
    [Route("v1")]
    [Produces("application/json")]
    [Authorize]
    public class SyncController : ControllerBase
    {
        private readonly ISyncService _syncService;

        public SyncController(ISyncService syncService)
        {
            _syncService = syncService;
        }

        /// <summary>
        /// Sync offline data - handles batches of offline changes
        /// POST /v1/sync-projects-offline
        /// </summary>
        [HttpPost("sync-projects-offline")]
        public async Task<IActionResult> SyncOfflineData([FromBody] SyncOfflineDataRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var userIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
            if (userIdClaim == null || !int.TryParse(userIdClaim.Value, out var userId))
                return Unauthorized();

            var response = await _syncService.SyncOfflineDataAsync(request, userId);
            return Ok(response);
        }
    }
}
