using System;
using System.Collections.Generic;

namespace GradkoBackend.DTOs
{
    /// <summary>
    /// DTO for tube create request
    /// </summary>
    public class CreateTubeRequest
    {
        public string TubeType { get; set; }
        public string TubeNumber { get; set; }
        public string DateOn { get; set; }
        public string TimeOn { get; set; }
        public string DateOff { get; set; }
        public string TimeOff { get; set; }
        public string OnNotes { get; set; }
        public string OffNotes { get; set; }
        public string TubeStatus { get; set; }
        public string MissingNotes { get; set; }
        public string ProjectId { get; set; }
        public string BatchName { get; set; }
        public string LocationName { get; set; }
    }

    /// <summary>
    /// DTO for tube update request
    /// </summary>
    public class UpdateTubeRequest
    {
        public string TubeId { get; set; }
        public string TubeType { get; set; }
        public string TubeNumber { get; set; }
        public string DateOn { get; set; }
        public string TimeOn { get; set; }
        public string DateOff { get; set; }
        public string TimeOff { get; set; }
        public string OnNotes { get; set; }
        public string OffNotes { get; set; }
        public string TubeStatus { get; set; }
        public string MissingNotes { get; set; }
        public string ProjectId { get; set; }
        public string BatchName { get; set; }
        public string LocationName { get; set; }
    }

    /// <summary>
    /// DTO for tube edit request
    /// </summary>
    public class EditTubeRequest : UpdateTubeRequest
    {
    }

    /// <summary>
    /// DTO for tube response
    /// </summary>
    public class TubeResponse
    {
        public string TubeId { get; set; }
        public string TubeType { get; set; }
        public string TubeNumber { get; set; }
        public string DateOn { get; set; }
        public string TimeOn { get; set; }
        public string DateOff { get; set; }
        public string TimeOff { get; set; }
        public string OnNotes { get; set; }
        public string OffNotes { get; set; }
        public string TubeStatus { get; set; }
        public string MissingNotes { get; set; }
        public string ProjectId { get; set; }
        public string BatchName { get; set; }
        public string LocationName { get; set; }
        public bool IsSynced { get; set; }
        public bool IsEdited { get; set; }
        public bool IsDeleted { get; set; }
        public DateTime CreatedAt { get; set; }
        public DateTime UpdatedAt { get; set; }
    }

    /// <summary>
    /// DTO for get tubes response
    /// </summary>
    public class GetTubesResponse
    {
        public List<TubeResponse> Data { get; set; }
        public string Message { get; set; }
        public int Status { get; set; }
    }

    /// <summary>
    /// DTO for add tube response
    /// </summary>
    public class AddTubeResponse
    {
        public AddTubeData Data { get; set; }
        public string Message { get; set; }
        public int Status { get; set; }
    }

    public class AddTubeData
    {
        public string TubeId { get; set; }
    }

    /// <summary>
    /// DTO for update tube response
    /// </summary>
    public class UpdateTubeResponse
    {
        public string Message { get; set; }
        public int Status { get; set; }
    }

    /// <summary>
    /// DTO for edit tube response
    /// </summary>
    public class EditTubeResponse
    {
        public string Message { get; set; }
        public int Status { get; set; }
    }

    /// <summary>
    /// DTO for delete tube request
    /// </summary>
    public class DeleteTubeRequest
    {
        public string TubeId { get; set; }
        public string EntityName { get; set; } = "tube";
    }

    /// <summary>
    /// DTO for delete tube response
    /// </summary>
    public class DeleteTubeResponse
    {
        public string Message { get; set; }
        public int Status { get; set; }
    }

    /// <summary>
    /// DTO for check tube status request
    /// </summary>
    public class CheckTubeStatusRequest
    {
        public string TubeId { get; set; }
        public string ProjectId { get; set; }
    }

    /// <summary>
    /// DTO for check tube status response
    /// </summary>
    public class CheckTubeStatusResponse
    {
        public CheckTubeStatusData Data { get; set; }
        public string Message { get; set; }
        public int Status { get; set; }
    }

    public class CheckTubeStatusData
    {
        public string TubeStatus { get; set; }
        public string TubeId { get; set; }
    }
}
