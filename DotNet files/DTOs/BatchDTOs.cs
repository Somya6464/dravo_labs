using System;
using System.Collections.Generic;

namespace GradkoBackend.DTOs
{
    /// <summary>
    /// DTO for batch create request
    /// </summary>
    public class CreateBatchRequest
    {
        public string ProjectId { get; set; }
        public string BatchName { get; set; }
        public string SorNumber { get; set; }
        public string JobNumber { get; set; }
    }

    /// <summary>
    /// DTO for batch update request
    /// </summary>
    public class UpdateBatchRequest
    {
        public string BatchId { get; set; }
        public string ProjectId { get; set; }
        public string BatchName { get; set; }
        public string SorNumber { get; set; }
        public string JobNumber { get; set; }
    }

    /// <summary>
    /// DTO for batch response
    /// </summary>
    public class BatchResponse
    {
        public string BatchId { get; set; }
        public string ProjectId { get; set; }
        public string BatchName { get; set; }
        public string SorNumber { get; set; }
        public string JobNumber { get; set; }
        public bool IsSynced { get; set; }
        public bool IsEdited { get; set; }
        public bool IsDeleted { get; set; }
        public DateTime CreatedAt { get; set; }
        public DateTime UpdatedAt { get; set; }
    }

    /// <summary>
    /// DTO for get batches response
    /// </summary>
    public class GetBatchesResponse
    {
        public List<BatchResponse> Data { get; set; }
        public string Message { get; set; }
        public int Status { get; set; }
    }

    /// <summary>
    /// DTO for add batch response
    /// </summary>
    public class AddBatchResponse
    {
        public AddBatchData Data { get; set; }
        public string Message { get; set; }
        public int Status { get; set; }
    }

    public class AddBatchData
    {
        public string BatchId { get; set; }
    }

    /// <summary>
    /// DTO for update batch response
    /// </summary>
    public class UpdateBatchResponse
    {
        public string Message { get; set; }
        public int Status { get; set; }
    }

    /// <summary>
    /// DTO for delete batch request
    /// </summary>
    public class DeleteBatchRequest
    {
        public string BatchId { get; set; }
        public string EntityName { get; set; } = "batch";
    }

    /// <summary>
    /// DTO for delete batch response
    /// </summary>
    public class DeleteBatchResponse
    {
        public string Message { get; set; }
        public int Status { get; set; }
    }
}
