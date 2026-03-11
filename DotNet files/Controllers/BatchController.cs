using System;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Authorization;
using GradkoBackend.Services;
using GradkoBackend.DTOs;

namespace GradkoBackend.Controllers
{
    /// <summary>
    /// API controller for batch operations
    /// </summary>
    [ApiController]
    [Route("v1/project")]
    [Produces("application/json")]
    [Authorize]
    public class BatchController : ControllerBase
    {
        private readonly IBatchService _batchService;

        public BatchController(IBatchService batchService)
        {
            _batchService = batchService;
        }

        /// <summary>
        /// Get all batches for a project
        /// POST /v1/project/get-batches
        /// </summary>
        [HttpPost("get-batches")]
        public async Task<IActionResult> GetBatches([FromBody] dynamic request)
        {
            // Extract projectId from request body
            string projectId = request?.projectId;
            if (string.IsNullOrEmpty(projectId))
                return BadRequest("Project ID is required");

            var response = await _batchService.GetBatchesAsync(projectId);
            return Ok(response);
        }

        /// <summary>
        /// Add a new batch
        /// POST /v1/project/add-batch
        /// </summary>
        [HttpPost("add-batch")]
        public async Task<IActionResult> AddBatch([FromBody] CreateBatchRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var response = await _batchService.AddBatchAsync(request);
            if (response.Status == 200)
                return StatusCode(200, response);

            return StatusCode(response.Status, response);
        }

        /// <summary>
        /// Update a batch
        /// POST /v1/project/edit-batch
        /// </summary>
        [HttpPost("edit-batch")]
        public async Task<IActionResult> UpdateBatch([FromBody] UpdateBatchRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var response = await _batchService.UpdateBatchAsync(request);
            return Ok(response);
        }

        /// <summary>
        /// Delete a batch
        /// DELETE /v1/project/delete-project-entities
        /// </summary>
        [HttpDelete("delete-project-entities")]
        public async Task<IActionResult> DeleteBatch([FromBody] DeleteBatchRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var response = await _batchService.DeleteBatchAsync(request.BatchId);
            return Ok(response);
        }
    }
}
