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
    /// Interface for project service operations
    /// </summary>
    public interface IProjectService
    {
        Task<GetProjectsResponse> GetProjectsAsync(int userId);
        Task<AddProjectResponse> AddProjectAsync(int userId, CreateProjectRequest request);
        Task<UpdateProjectResponse> UpdateProjectAsync(UpdateProjectRequest request);
        Task<DeleteProjectResponse> DeleteProjectAsync(string projectId);
        Task<DashboardResponse> GetProjectDetailsAsync(int userId);
    }

    /// <summary>
    /// Project service implementation
    /// </summary>
    public class ProjectService : IProjectService
    {
        private readonly IProjectRepository _projectRepository;
        private readonly IBatchRepository _batchRepository;
        private readonly ILocationRepository _locationRepository;
        private readonly ITubeRepository _tubeRepository;

        public ProjectService(
            IProjectRepository projectRepository,
            IBatchRepository batchRepository,
            ILocationRepository locationRepository,
            ITubeRepository tubeRepository)
        {
            _projectRepository = projectRepository;
            _batchRepository = batchRepository;
            _locationRepository = locationRepository;
            _tubeRepository = tubeRepository;
        }

        public async Task<GetProjectsResponse> GetProjectsAsync(int userId)
        {
            try
            {
                var projects = await _projectRepository.GetProjectsByUserIdAsync(userId);
                var projectResponses = projects.Select(p => new ProjectResponse
                {
                    ProjectId = p.ProjectId,
                    UserId = p.UserId,
                    ProjectName = p.ProjectName,
                    ContactName = p.ContactName,
                    EmailForReports = p.EmailForReports,
                    EmailForQueries = p.EmailForQueries,
                    ProjectAccessId = p.ProjectAccessId,
                    IsSynced = p.IsSynced,
                    IsEdited = p.IsEdited,
                    IsDeleted = p.IsDeleted,
                    CreatedAt = p.CreatedAt,
                    UpdatedAt = p.UpdatedAt
                }).ToList();

                return new GetProjectsResponse
                {
                    Data = projectResponses,
                    Message = "Projects retrieved successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new GetProjectsResponse
                {
                    Data = new List<ProjectResponse>(),
                    Message = "An error occurred while retrieving projects",
                    Status = 500
                };
            }
        }

        public async Task<AddProjectResponse> AddProjectAsync(int userId, CreateProjectRequest request)
        {
            try
            {
                var project = new Project
                {
                    ProjectId = Guid.NewGuid().ToString(),
                    UserId = userId,
                    ProjectName = request.ProjectName,
                    ContactName = request.ContactName,
                    EmailForReports = request.EmailForReports,
                    EmailForQueries = request.EmailForQueries,
                    ProjectAccessId = Guid.NewGuid().ToString(),
                    IsSynced = false,
                    IsEdited = false,
                    IsDeleted = false,
                    CreatedAt = DateTime.UtcNow,
                    UpdatedAt = DateTime.UtcNow
                };

                await _projectRepository.AddAsync(project);
                await _projectRepository.SaveAsync();

                return new AddProjectResponse
                {
                    Data = new AddProjectData { ProjectId = project.ProjectId },
                    Message = "Project added successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new AddProjectResponse
                {
                    Message = "An error occurred while adding project",
                    Status = 500
                };
            }
        }

        public async Task<UpdateProjectResponse> UpdateProjectAsync(UpdateProjectRequest request)
        {
            try
            {
                var project = await _projectRepository.GetByIdAsync(request.ProjectId);
                if (project == null)
                {
                    return new UpdateProjectResponse
                    {
                        Message = "Project not found",
                        Status = 404
                    };
                }

                project.ProjectName = request.ProjectName ?? project.ProjectName;
                project.ContactName = request.ContactName ?? project.ContactName;
                project.EmailForReports = request.EmailForReports ?? project.EmailForReports;
                project.EmailForQueries = request.EmailForQueries ?? project.EmailForQueries;
                project.UpdatedAt = DateTime.UtcNow;
                project.IsEdited = true;

                await _projectRepository.UpdateAsync(project);
                await _projectRepository.SaveAsync();

                return new UpdateProjectResponse
                {
                    Message = "Project updated successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new UpdateProjectResponse
                {
                    Message = "An error occurred while updating project",
                    Status = 500
                };
            }
        }

        public async Task<DeleteProjectResponse> DeleteProjectAsync(string projectId)
        {
            try
            {
                var project = await _projectRepository.GetByIdAsync(projectId);
                if (project == null)
                {
                    return new DeleteProjectResponse
                    {
                        Message = "Project not found",
                        Status = 404
                    };
                }

                // Soft delete
                project.IsDeleted = true;
                project.UpdatedAt = DateTime.UtcNow;

                await _projectRepository.UpdateAsync(project);
                await _projectRepository.SaveAsync();

                return new DeleteProjectResponse
                {
                    Message = "Project deleted successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new DeleteProjectResponse
                {
                    Message = "An error occurred while deleting project",
                    Status = 500
                };
            }
        }

        public async Task<DashboardResponse> GetProjectDetailsAsync(int userId)
        {
            try
            {
                var projects = await _projectRepository.GetProjectsByUserIdAsync(userId);
                var projectCount = projects.Count();
                var batchCount = 0;
                var tubeCount = 0;

                foreach (var project in projects)
                {
                    var batches = await _batchRepository.GetBatchesByProjectIdAsync(project.ProjectId);
                    batchCount += batches.Count();

                    var tubes = await _tubeRepository.GetTubesByProjectIdAsync(project.ProjectId);
                    tubeCount += tubes.Count();
                }

                return new DashboardResponse
                {
                    Data = new DashboardData
                    {
                        ProjectCount = projectCount,
                        BatchCount = batchCount,
                        TubeCount = tubeCount
                    },
                    Message = "Project details retrieved successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new DashboardResponse
                {
                    Message = "An error occurred while retrieving project details",
                    Status = 500
                };
            }
        }
    }
}
