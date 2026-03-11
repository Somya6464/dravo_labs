using System;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Authorization;
using GradkoBackend.Services;
using GradkoBackend.DTOs;

namespace GradkoBackend.Controllers
{
    /// <summary>
    /// API controller for tube operations
    /// </summary>
    [ApiController]
    [Route("v1/project")]
    [Produces("application/json")]
    [Authorize]
    public class TubeController : ControllerBase
    {
        private readonly ITubeService _tubeService;

        public TubeController(ITubeService tubeService)
        {
            _tubeService = tubeService;
        }

        /// <summary>
        /// Get all tubes for a project
        /// POST /v1/project/get-tubes
        /// </summary>
        [HttpPost("get-tubes")]
        public async Task<IActionResult> GetTubes([FromBody] dynamic request)
        {
            // Extract projectId from request body
            string projectId = request?.projectId;
            if (string.IsNullOrEmpty(projectId))
                return BadRequest("Project ID is required");

            var response = await _tubeService.GetTubesAsync(projectId);
            return Ok(response);
        }

        /// <summary>
        /// Add a new tube
        /// POST /v1/project/add-tube
        /// </summary>
        [HttpPost("add-tube")]
        public async Task<IActionResult> AddTube([FromBody] CreateTubeRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var response = await _tubeService.AddTubeAsync(request);
            if (response.Status == 200)
                return StatusCode(200, response);

            return StatusCode(response.Status, response);
        }

        /// <summary>
        /// Update a tube
        /// POST /v1/project/update-tube
        /// </summary>
        [HttpPost("update-tube")]
        public async Task<IActionResult> UpdateTube([FromBody] UpdateTubeRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var response = await _tubeService.UpdateTubeAsync(request);
            return Ok(response);
        }

        /// <summary>
        /// Edit a tube
        /// POST /v1/project/edit-tube
        /// </summary>
        [HttpPost("edit-tube")]
        public async Task<IActionResult> EditTube([FromBody] EditTubeRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var response = await _tubeService.EditTubeAsync(request);
            return Ok(response);
        }

        /// <summary>
        /// Delete a tube
        /// DELETE /v1/project/delete-project-entities
        /// </summary>
        [HttpDelete("delete-project-entities")]
        public async Task<IActionResult> DeleteTube([FromBody] DeleteTubeRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var response = await _tubeService.DeleteTubeAsync(request.TubeId);
            return Ok(response);
        }

        /// <summary>
        /// Check tube status
        /// POST /v1/project/check-tube
        /// </summary>
        [HttpPost("check-tube")]
        public async Task<IActionResult> CheckTubeStatus([FromBody] CheckTubeStatusRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var response = await _tubeService.CheckTubeStatusAsync(request.TubeId, request.ProjectId);
            return Ok(response);
        }
    }
}
