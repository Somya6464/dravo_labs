using System;
using System.Collections.Generic;
using System.Threading.Tasks;
using GradkoBackend.Models;
using GradkoBackend.Repositories;
using GradkoBackend.DTOs;

namespace GradkoBackend.Services
{
    /// <summary>
    /// Interface for sync service operations
    /// </summary>
    public interface ISyncService
    {
        Task<DefaultResponse> SyncOfflineDataAsync(SyncOfflineDataRequest request, int userId);
    }

    /// <summary>
    /// Sync service implementation for handling offline data synchronization
    /// </summary>
    public class SyncService : ISyncService
    {
        private readonly IProjectRepository _projectRepository;
        private readonly IBatchRepository _batchRepository;
        private readonly ILocationRepository _locationRepository;
        private readonly ITubeRepository _tubeRepository;

        public SyncService(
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

        public async Task<DefaultResponse> SyncOfflineDataAsync(SyncOfflineDataRequest request, int userId)
        {
            try
            {
                int projectsSynced = 0;
                int batchesSynced = 0;
                int locationsSynced = 0;
                int tubesSynced = 0;

                // Sync projects
                if (request.Projects != null && request.Projects.Count > 0)
                {
                    foreach (var projectData in request.Projects)
                    {
                        var existingProject = await _projectRepository.GetByIdAsync(projectData.ProjectId);
                        if (existingProject != null)
                        {
                            if (projectData.IsDeleted)
                            {
                                existingProject.IsDeleted = true;
                            }
                            else
                            {
                                existingProject.ProjectName = projectData.ProjectName;
                                existingProject.ContactName = projectData.ContactName;
                                existingProject.EmailForReports = projectData.EmailForReports;
                                existingProject.EmailForQueries = projectData.EmailForQueries;
                            }
                            existingProject.IsSynced = true;
                            existingProject.IsEdited = false;
                            existingProject.UpdatedAt = DateTime.UtcNow;

                            await _projectRepository.UpdateAsync(existingProject);
                            projectsSynced++;
                        }
                    }
                    await _projectRepository.SaveAsync();
                }

                // Sync batches
                if (request.Batches != null && request.Batches.Count > 0)
                {
                    foreach (var batchData in request.Batches)
                    {
                        var existingBatch = await _batchRepository.GetByIdAsync(batchData.BatchId);
                        if (existingBatch != null)
                        {
                            if (batchData.IsDeleted)
                            {
                                existingBatch.IsDeleted = true;
                            }
                            else
                            {
                                existingBatch.BatchName = batchData.BatchName;
                                existingBatch.SorNumber = batchData.SorNumber;
                                existingBatch.JobNumber = batchData.JobNumber;
                            }
                            existingBatch.IsSynced = true;
                            existingBatch.IsEdited = false;
                            existingBatch.UpdatedAt = DateTime.UtcNow;

                            await _batchRepository.UpdateAsync(existingBatch);
                            batchesSynced++;
                        }
                    }
                    await _batchRepository.SaveAsync();
                }

                // Sync locations
                if (request.Locations != null && request.Locations.Count > 0)
                {
                    foreach (var locationData in request.Locations)
                    {
                        var existingLocation = await _locationRepository.GetByIdAsync(locationData.LocationId);
                        if (existingLocation != null)
                        {
                            if (locationData.IsDeleted)
                            {
                                existingLocation.IsDeleted = true;
                            }
                            else
                            {
                                existingLocation.LocationName = locationData.LocationName;
                                existingLocation.Status = locationData.Status;
                            }
                            existingLocation.IsSynced = true;
                            existingLocation.IsEdited = false;
                            existingLocation.UpdatedAt = DateTime.UtcNow;

                            await _locationRepository.UpdateAsync(existingLocation);
                            locationsSynced++;
                        }
                    }
                    await _locationRepository.SaveAsync();
                }

                // Sync tubes
                if (request.Tubes != null && request.Tubes.Count > 0)
                {
                    foreach (var tubeData in request.Tubes)
                    {
                        var existingTube = await _tubeRepository.GetByIdAsync(tubeData.TubeId);
                        if (existingTube != null)
                        {
                            if (tubeData.IsDeleted)
                            {
                                existingTube.IsDeleted = true;
                            }
                            else
                            {
                                existingTube.TubeType = tubeData.TubeType;
                                existingTube.TubeNumber = tubeData.TubeNumber;
                                existingTube.DateOn = tubeData.DateOn;
                                existingTube.TimeOn = tubeData.TimeOn;
                                existingTube.DateOff = tubeData.DateOff;
                                existingTube.TimeOff = tubeData.TimeOff;
                                existingTube.OnNotes = tubeData.OnNotes;
                                existingTube.OffNotes = tubeData.OffNotes;
                                existingTube.TubeStatus = tubeData.TubeStatus;
                                existingTube.MissingNotes = tubeData.MissingNotes;
                            }
                            existingTube.IsSynced = true;
                            existingTube.IsEdited = false;
                            existingTube.UpdatedAt = DateTime.UtcNow;

                            await _tubeRepository.UpdateAsync(existingTube);
                            tubesSynced++;
                        }
                    }
                    await _tubeRepository.SaveAsync();
                }

                return new DefaultResponse
                {
                    Message = $"Sync completed. Projects: {projectsSynced}, Batches: {batchesSynced}, Locations: {locationsSynced}, Tubes: {tubesSynced}",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new DefaultResponse
                {
                    Message = "An error occurred during sync",
                    Status = 500
                };
            }
        }
    }
}
