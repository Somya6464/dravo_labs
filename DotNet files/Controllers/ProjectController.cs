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
    /// API controller for project operations
    /// </summary>
    [ApiController]
    [Route("v1/project")]
    [Produces("application/json")]
    [Authorize]
    public class ProjectController : ControllerBase
    {
        private readonly IProjectService _projectService;

        public ProjectController(IProjectService projectService)
        {
            _projectService = projectService;
        }

        /// <summary>
        /// Get all projects for the authenticated user
        /// POST /v1/project/get-projects
        /// </summary>
        [HttpPost("get-projects")]
        public async Task<IActionResult> GetProjects()
        {
            var userIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
            if (userIdClaim == null || !int.TryParse(userIdClaim.Value, out var userId))
                return Unauthorized();

            var response = await _projectService.GetProjectsAsync(userId);
            return Ok(response);
        }

        /// <summary>
        /// Add a new project
        /// POST /v1/project/add
        /// </summary>
        [HttpPost("add")]
        public async Task<IActionResult> AddProject([FromBody] CreateProjectRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var userIdClaim = User.FindFirst(ClaimTypes.NameIdentifier);
            if (userIdClaim == null || !int.TryParse(userIdClaim.Value, out var userId))
                return Unauthorized();

            var response = await _projectService.AddProjectAsync(userId, request);
            if (response.Status == 200)
                return StatusCode(200, response);

            return StatusCode(response.Status, response);
        }

        /// <summary>
        /// Update a project
        /// POST /v1/project/edit
        /// </summary>
        [HttpPost("edit")]
        public async Task<IActionResult> UpdateProject([FromBody] UpdateProjectRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var response = await _projectService.UpdateProjectAsync(request);
            return Ok(response);
        }

        /// <summary>
        /// Delete a project
        /// DELETE /v1/project/delete-project-entities
        /// </summary>
        [HttpDelete("delete-project-entities")]
        public async Task<IActionResult> DeleteProject([FromBody] DeleteProjectRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var response = await _projectService.DeleteProjectAsync(request.ProjectId);
            return Ok(response);
        }
    }
}
