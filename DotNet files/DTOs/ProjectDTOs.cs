using System;
using System.Collections.Generic;

namespace GradkoBackend.DTOs
{
    /// <summary>
    /// DTO for project create request
    /// </summary>
    public class CreateProjectRequest
    {
        public string ProjectName { get; set; }
        public string ContactName { get; set; }
        public string EmailForReports { get; set; }
        public string EmailForQueries { get; set; }
    }

    /// <summary>
    /// DTO for project update request
    /// </summary>
    public class UpdateProjectRequest
    {
        public string ProjectId { get; set; }
        public string ProjectName { get; set; }
        public string ContactName { get; set; }
        public string EmailForReports { get; set; }
        public string EmailForQueries { get; set; }
    }

    /// <summary>
    /// DTO for project response
    /// </summary>
    public class ProjectResponse
    {
        public string ProjectId { get; set; }
        public int UserId { get; set; }
        public string ProjectName { get; set; }
        public string ContactName { get; set; }
        public string EmailForReports { get; set; }
        public string EmailForQueries { get; set; }
        public string ProjectAccessId { get; set; }
        public bool IsSynced { get; set; }
        public bool IsEdited { get; set; }
        public bool IsDeleted { get; set; }
        public DateTime CreatedAt { get; set; }
        public DateTime UpdatedAt { get; set; }
    }

    /// <summary>
    /// DTO for get projects response
    /// </summary>
    public class GetProjectsResponse
    {
        public List<ProjectResponse> Data { get; set; }
        public string Message { get; set; }
        public int Status { get; set; }
    }

    /// <summary>
    /// DTO for add project response
    /// </summary>
    public class AddProjectResponse
    {
        public AddProjectData Data { get; set; }
        public string Message { get; set; }
        public int Status { get; set; }
    }

    public class AddProjectData
    {
        public string ProjectId { get; set; }
    }

    /// <summary>
    /// DTO for update project response
    /// </summary>
    public class UpdateProjectResponse
    {
        public string Message { get; set; }
        public int Status { get; set; }
    }

    /// <summary>
    /// DTO for delete project request
    /// </summary>
    public class DeleteProjectRequest
    {
        public string ProjectId { get; set; }
        public string EntityName { get; set; } = "project";
    }

    /// <summary>
    /// DTO for delete project response
    /// </summary>
    public class DeleteProjectResponse
    {
        public string Message { get; set; }
        public int Status { get; set; }
    }
}
