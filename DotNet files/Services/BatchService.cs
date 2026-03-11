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
    /// Interface for batch service operations
    /// </summary>
    public interface IBatchService
    {
        Task<GetBatchesResponse> GetBatchesAsync(string projectId);
        Task<AddBatchResponse> AddBatchAsync(CreateBatchRequest request);
        Task<UpdateBatchResponse> UpdateBatchAsync(UpdateBatchRequest request);
        Task<DeleteBatchResponse> DeleteBatchAsync(string batchId);
    }

    /// <summary>
    /// Batch service implementation
    /// </summary>
    public class BatchService : IBatchService
    {
        private readonly IBatchRepository _batchRepository;

        public BatchService(IBatchRepository batchRepository)
        {
            _batchRepository = batchRepository;
        }

        public async Task<GetBatchesResponse> GetBatchesAsync(string projectId)
        {
            try
            {
                var batches = await _batchRepository.GetBatchesByProjectIdAsync(projectId);
                var batchResponses = batches.Select(b => new BatchResponse
                {
                    BatchId = b.BatchId,
                    ProjectId = b.ProjectId,
                    BatchName = b.BatchName,
                    SorNumber = b.SorNumber,
                    JobNumber = b.JobNumber,
                    IsSynced = b.IsSynced,
                    IsEdited = b.IsEdited,
                    IsDeleted = b.IsDeleted,
                    CreatedAt = b.CreatedAt,
                    UpdatedAt = b.UpdatedAt
                }).ToList();

                return new GetBatchesResponse
                {
                    Data = batchResponses,
                    Message = "Batches retrieved successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new GetBatchesResponse
                {
                    Data = new List<BatchResponse>(),
                    Message = "An error occurred while retrieving batches",
                    Status = 500
                };
            }
        }

        public async Task<AddBatchResponse> AddBatchAsync(CreateBatchRequest request)
        {
            try
            {
                var batch = new Batch
                {
                    BatchId = Guid.NewGuid().ToString(),
                    ProjectId = request.ProjectId,
                    BatchName = request.BatchName,
                    SorNumber = request.SorNumber,
                    JobNumber = request.JobNumber,
                    IsSynced = false,
                    IsEdited = false,
                    IsDeleted = false,
                    CreatedAt = DateTime.UtcNow,
                    UpdatedAt = DateTime.UtcNow
                };

                await _batchRepository.AddAsync(batch);
                await _batchRepository.SaveAsync();

                return new AddBatchResponse
                {
                    Data = new AddBatchData { BatchId = batch.BatchId },
                    Message = "Batch added successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new AddBatchResponse
                {
                    Message = "An error occurred while adding batch",
                    Status = 500
                };
            }
        }

        public async Task<UpdateBatchResponse> UpdateBatchAsync(UpdateBatchRequest request)
        {
            try
            {
                var batch = await _batchRepository.GetByIdAsync(request.BatchId);
                if (batch == null)
                {
                    return new UpdateBatchResponse
                    {
                        Message = "Batch not found",
                        Status = 404
                    };
                }

                batch.BatchName = request.BatchName ?? batch.BatchName;
                batch.SorNumber = request.SorNumber ?? batch.SorNumber;
                batch.JobNumber = request.JobNumber ?? batch.JobNumber;
                batch.UpdatedAt = DateTime.UtcNow;
                batch.IsEdited = true;

                await _batchRepository.UpdateAsync(batch);
                await _batchRepository.SaveAsync();

                return new UpdateBatchResponse
                {
                    Message = "Batch updated successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new UpdateBatchResponse
                {
                    Message = "An error occurred while updating batch",
                    Status = 500
                };
            }
        }

        public async Task<DeleteBatchResponse> DeleteBatchAsync(string batchId)
        {
            try
            {
                var batch = await _batchRepository.GetByIdAsync(batchId);
                if (batch == null)
                {
                    return new DeleteBatchResponse
                    {
                        Message = "Batch not found",
                        Status = 404
                    };
                }

                // Soft delete
                batch.IsDeleted = true;
                batch.UpdatedAt = DateTime.UtcNow;

                await _batchRepository.UpdateAsync(batch);
                await _batchRepository.SaveAsync();

                return new DeleteBatchResponse
                {
                    Message = "Batch deleted successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new DeleteBatchResponse
                {
                    Message = "An error occurred while deleting batch",
                    Status = 500
                };
            }
        }
    }
}
