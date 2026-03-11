using System;
using System.Collections.Generic;

namespace GradkoBackend.DTOs
{
    /// <summary>
    /// DTO for sync offline data request
    /// </summary>
    public class SyncOfflineDataRequest
    {
        public List<ProjectSyncData> Projects { get; set; }
        public List<BatchSyncData> Batches { get; set; }
        public List<LocationSyncData> Locations { get; set; }
        public List<TubeSyncData> Tubes { get; set; }
    }

    public class ProjectSyncData
    {
        public string ProjectId { get; set; }
        public string ProjectName { get; set; }
        public string ContactName { get; set; }
        public string EmailForReports { get; set; }
        public string EmailForQueries { get; set; }
        public bool IsDeleted { get; set; }
        public bool IsEdited { get; set; }
    }

    public class BatchSyncData
    {
        public string BatchId { get; set; }
        public string ProjectId { get; set; }
        public string BatchName { get; set; }
        public string SorNumber { get; set; }
        public string JobNumber { get; set; }
        public bool IsDeleted { get; set; }
        public bool IsEdited { get; set; }
    }

    public class LocationSyncData
    {
        public string LocationId { get; set; }
        public string ProjectId { get; set; }
        public string LocationName { get; set; }
        public int Status { get; set; }
        public bool IsDeleted { get; set; }
        public bool IsEdited { get; set; }
    }

    public class TubeSyncData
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
        public bool IsDeleted { get; set; }
        public bool IsEdited { get; set; }
    }

    /// <summary>
    /// DTO for default response (used for generic success/failure responses)
    /// </summary>
    public class DefaultResponse
    {
        public string Message { get; set; }
        public int Status { get; set; }
    }

    /// <summary>
    /// DTO for dashboard/user details response
    /// </summary>
    public class DashboardResponse
    {
        public DashboardData Data { get; set; }
        public string Message { get; set; }
        public int Status { get; set; }
    }

    public class DashboardData
    {
        public int UserId { get; set; }
        public string UserEmail { get; set; }
        public string FirstName { get; set; }
        public string LastName { get; set; }
        public string DisplayName { get; set; }
        public int ProjectCount { get; set; }
        public int BatchCount { get; set; }
        public int TubeCount { get; set; }
    }

    /// <summary>
    /// DTO for report generation request
    /// </summary>
    public class GenerateSubmissionReportRequest
    {
        public string ProjectId { get; set; }
        public string AdditionalEmails { get; set; }
    }

    /// <summary>
    /// DTO for report submission response
    /// </summary>
    public class ReportSubmissionResponse
    {
        public ReportData Data { get; set; }
        public string Message { get; set; }
        public int Status { get; set; }
    }

    public class ReportData
    {
        public string ReportId { get; set; }
        public string ReportUrl { get; set; }
        public string ProjectId { get; set; }
    }

    /// <summary>
    /// DTO for share report request
    /// </summary>
    public class ShareReportRequest
    {
        public string ReportId { get; set; }
        public string ProjectId { get; set; }
        public string AdditionalEmails { get; set; }
    }
}
