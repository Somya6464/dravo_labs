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
    /// Interface for location service operations
    /// </summary>
    public interface ILocationService
    {
        Task<GetLocationsResponse> GetLocationsAsync(string projectId);
        Task<AddLocationResponse> AddLocationAsync(CreateLocationRequest request);
        Task<UpdateLocationResponse> UpdateLocationAsync(UpdateLocationRequest request);
        Task<DeleteLocationResponse> DeleteLocationAsync(string locationId);
        Task<SelectLocationResponse> GetSelectLocationDataAsync(string projectId);
    }

    /// <summary>
    /// Location service implementation
    /// </summary>
    public class LocationService : ILocationService
    {
        private readonly ILocationRepository _locationRepository;

        public LocationService(ILocationRepository locationRepository)
        {
            _locationRepository = locationRepository;
        }

        public async Task<GetLocationsResponse> GetLocationsAsync(string projectId)
        {
            try
            {
                var locations = await _locationRepository.GetLocationsByProjectIdAsync(projectId);
                var locationResponses = locations.Select(l => new LocationResponse
                {
                    LocationId = l.LocationId,
                    ProjectId = l.ProjectId,
                    LocationName = l.LocationName,
                    Status = l.Status,
                    IsSynced = l.IsSynced,
                    IsEdited = l.IsEdited,
                    IsDeleted = l.IsDeleted,
                    CreatedAt = l.CreatedAt,
                    UpdatedAt = l.UpdatedAt
                }).ToList();

                return new GetLocationsResponse
                {
                    Data = locationResponses,
                    Message = "Locations retrieved successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new GetLocationsResponse
                {
                    Data = new List<LocationResponse>(),
                    Message = "An error occurred while retrieving locations",
                    Status = 500
                };
            }
        }

        public async Task<AddLocationResponse> AddLocationAsync(CreateLocationRequest request)
        {
            try
            {
                var location = new Location
                {
                    LocationId = Guid.NewGuid().ToString(),
                    ProjectId = request.ProjectId,
                    LocationName = request.LocationName,
                    Status = request.Status,
                    IsSynced = false,
                    IsEdited = false,
                    IsDeleted = false,
                    CreatedAt = DateTime.UtcNow,
                    UpdatedAt = DateTime.UtcNow
                };

                await _locationRepository.AddAsync(location);
                await _locationRepository.SaveAsync();

                return new AddLocationResponse
                {
                    Data = new AddLocationData { LocationId = location.LocationId },
                    Message = "Location added successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new AddLocationResponse
                {
                    Message = "An error occurred while adding location",
                    Status = 500
                };
            }
        }

        public async Task<UpdateLocationResponse> UpdateLocationAsync(UpdateLocationRequest request)
        {
            try
            {
                var location = await _locationRepository.GetByIdAsync(request.LocationId);
                if (location == null)
                {
                    return new UpdateLocationResponse
                    {
                        Message = "Location not found",
                        Status = 404
                    };
                }

                location.LocationName = request.LocationName ?? location.LocationName;
                location.Status = request.Status;
                location.UpdatedAt = DateTime.UtcNow;
                location.IsEdited = true;

                await _locationRepository.UpdateAsync(location);
                await _locationRepository.SaveAsync();

                return new UpdateLocationResponse
                {
                    Message = "Location updated successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new UpdateLocationResponse
                {
                    Message = "An error occurred while updating location",
                    Status = 500
                };
            }
        }

        public async Task<DeleteLocationResponse> DeleteLocationAsync(string locationId)
        {
            try
            {
                var location = await _locationRepository.GetByIdAsync(locationId);
                if (location == null)
                {
                    return new DeleteLocationResponse
                    {
                        Message = "Location not found",
                        Status = 404
                    };
                }

                // Soft delete
                location.IsDeleted = true;
                location.UpdatedAt = DateTime.UtcNow;

                await _locationRepository.UpdateAsync(location);
                await _locationRepository.SaveAsync();

                return new DeleteLocationResponse
                {
                    Message = "Location deleted successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new DeleteLocationResponse
                {
                    Message = "An error occurred while deleting location",
                    Status = 500
                };
            }
        }

        public async Task<SelectLocationResponse> GetSelectLocationDataAsync(string projectId)
        {
            try
            {
                var locations = await _locationRepository.GetLocationsByProjectIdAsync(projectId);
                var locationResponses = locations.Select(l => new LocationResponse
                {
                    LocationId = l.LocationId,
                    ProjectId = l.ProjectId,
                    LocationName = l.LocationName,
                    Status = l.Status,
                    IsSynced = l.IsSynced,
                    IsEdited = l.IsEdited,
                    IsDeleted = l.IsDeleted,
                    CreatedAt = l.CreatedAt,
                    UpdatedAt = l.UpdatedAt
                }).ToList();

                return new SelectLocationResponse
                {
                    Data = new SelectLocationData { Locations = locationResponses },
                    Message = "Location data retrieved successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new SelectLocationResponse
                {
                    Data = new SelectLocationData { Locations = new List<LocationResponse>() },
                    Message = "An error occurred while retrieving location data",
                    Status = 500
                };
            }
        }
    }
}
