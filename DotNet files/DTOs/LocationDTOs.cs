using System;
using System.Collections.Generic;

namespace GradkoBackend.DTOs
{
    /// <summary>
    /// DTO for location create request
    /// </summary>
    public class CreateLocationRequest
    {
        public string ProjectId { get; set; }
        public string LocationName { get; set; }
        public int Status { get; set; } = 0;
    }

    /// <summary>
    /// DTO for location update request
    /// </summary>
    public class UpdateLocationRequest
    {
        public string LocationId { get; set; }
        public string ProjectId { get; set; }
        public string LocationName { get; set; }
        public int Status { get; set; } = 0;
    }

    /// <summary>
    /// DTO for location response
    /// </summary>
    public class LocationResponse
    {
        public string LocationId { get; set; }
        public string ProjectId { get; set; }
        public string LocationName { get; set; }
        public int Status { get; set; }
        public bool IsSynced { get; set; }
        public bool IsEdited { get; set; }
        public bool IsDeleted { get; set; }
        public DateTime CreatedAt { get; set; }
        public DateTime UpdatedAt { get; set; }
    }

    /// <summary>
    /// DTO for get locations response
    /// </summary>
    public class GetLocationsResponse
    {
        public List<LocationResponse> Data { get; set; }
        public string Message { get; set; }
        public int Status { get; set; }
    }

    /// <summary>
    /// DTO for add location response
    /// </summary>
    public class AddLocationResponse
    {
        public AddLocationData Data { get; set; }
        public string Message { get; set; }
        public int Status { get; set; }
    }

    public class AddLocationData
    {
        public string LocationId { get; set; }
    }

    /// <summary>
    /// DTO for update location response
    /// </summary>
    public class UpdateLocationResponse
    {
        public string Message { get; set; }
        public int Status { get; set; }
    }

    /// <summary>
    /// DTO for delete location request
    /// </summary>
    public class DeleteLocationRequest
    {
        public string LocationId { get; set; }
        public string EntityName { get; set; } = "location";
    }

    /// <summary>
    /// DTO for delete location response
    /// </summary>
    public class DeleteLocationResponse
    {
        public string Message { get; set; }
        public int Status { get; set; }
    }

    /// <summary>
    /// DTO for select location request (barcode missing)
    /// </summary>
    public class SelectLocationRequest
    {
        public string ProjectId { get; set; }
    }

    /// <summary>
    /// DTO for select location response
    /// </summary>
    public class SelectLocationResponse
    {
        public SelectLocationData Data { get; set; }
        public string Message { get; set; }
        public int Status { get; set; }
    }

    public class SelectLocationData
    {
        public List<LocationResponse> Locations { get; set; }
    }
}
