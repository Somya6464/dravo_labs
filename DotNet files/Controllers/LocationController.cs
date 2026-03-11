using System;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Authorization;
using GradkoBackend.Services;
using GradkoBackend.DTOs;

namespace GradkoBackend.Controllers
{
    /// <summary>
    /// API controller for location operations
    /// </summary>
    [ApiController]
    [Route("v1/project")]
    [Produces("application/json")]
    [Authorize]
    public class LocationController : ControllerBase
    {
        private readonly ILocationService _locationService;

        public LocationController(ILocationService locationService)
        {
            _locationService = locationService;
        }

        /// <summary>
        /// Get all locations for a project
        /// POST /v1/project/get-locations
        /// </summary>
        [HttpPost("get-locations")]
        public async Task<IActionResult> GetLocations([FromBody] dynamic request)
        {
            // Extract projectId from request body
            string projectId = request?.projectId;
            if (string.IsNullOrEmpty(projectId))
                return BadRequest("Project ID is required");

            var response = await _locationService.GetLocationsAsync(projectId);
            return Ok(response);
        }

        /// <summary>
        /// Add a new location
        /// POST /v1/project/add-location
        /// </summary>
        [HttpPost("add-location")]
        public async Task<IActionResult> AddLocation([FromBody] CreateLocationRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var response = await _locationService.AddLocationAsync(request);
            if (response.Status == 200)
                return StatusCode(200, response);

            return StatusCode(response.Status, response);
        }

        /// <summary>
        /// Update a location
        /// POST /v1/project/edit-location
        /// </summary>
        [HttpPost("edit-location")]
        public async Task<IActionResult> UpdateLocation([FromBody] UpdateLocationRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var response = await _locationService.UpdateLocationAsync(request);
            return Ok(response);
        }

        /// <summary>
        /// Delete a location
        /// DELETE /v1/project/delete-project-entities
        /// </summary>
        [HttpDelete("delete-project-entities")]
        public async Task<IActionResult> DeleteLocation([FromBody] DeleteLocationRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var response = await _locationService.DeleteLocationAsync(request.LocationId);
            return Ok(response);
        }

        /// <summary>
        /// Get locations for barcode missing feature
        /// POST /v1/project/barcode-missing
        /// </summary>
        [HttpPost("barcode-missing")]
        public async Task<IActionResult> GetSelectLocationData([FromBody] SelectLocationRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var response = await _locationService.GetSelectLocationDataAsync(request.ProjectId);
            return Ok(response);
        }
    }
}
