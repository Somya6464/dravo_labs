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
    /// Interface for tube service operations
    /// </summary>
    public interface ITubeService
    {
        Task<GetTubesResponse> GetTubesAsync(string projectId);
        Task<AddTubeResponse> AddTubeAsync(CreateTubeRequest request);
        Task<UpdateTubeResponse> UpdateTubeAsync(UpdateTubeRequest request);
        Task<EditTubeResponse> EditTubeAsync(EditTubeRequest request);
        Task<DeleteTubeResponse> DeleteTubeAsync(string tubeId);
        Task<CheckTubeStatusResponse> CheckTubeStatusAsync(string tubeId, string projectId);
    }

    /// <summary>
    /// Tube service implementation
    /// </summary>
    public class TubeService : ITubeService
    {
        private readonly ITubeRepository _tubeRepository;

        public TubeService(ITubeRepository tubeRepository)
        {
            _tubeRepository = tubeRepository;
        }

        public async Task<GetTubesResponse> GetTubesAsync(string projectId)
        {
            try
            {
                var tubes = await _tubeRepository.GetTubesByProjectIdAsync(projectId);
                var tubeResponses = tubes.Select(t => new TubeResponse
                {
                    TubeId = t.TubeId,
                    TubeType = t.TubeType,
                    TubeNumber = t.TubeNumber,
                    DateOn = t.DateOn,
                    TimeOn = t.TimeOn,
                    DateOff = t.DateOff,
                    TimeOff = t.TimeOff,
                    OnNotes = t.OnNotes,
                    OffNotes = t.OffNotes,
                    TubeStatus = t.TubeStatus,
                    MissingNotes = t.MissingNotes,
                    ProjectId = t.ProjectId,
                    BatchName = t.BatchName,
                    LocationName = t.LocationName,
                    IsSynced = t.IsSynced,
                    IsEdited = t.IsEdited,
                    IsDeleted = t.IsDeleted,
                    CreatedAt = t.CreatedAt,
                    UpdatedAt = t.UpdatedAt
                }).ToList();

                return new GetTubesResponse
                {
                    Data = tubeResponses,
                    Message = "Tubes retrieved successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new GetTubesResponse
                {
                    Data = new List<TubeResponse>(),
                    Message = "An error occurred while retrieving tubes",
                    Status = 500
                };
            }
        }

        public async Task<AddTubeResponse> AddTubeAsync(CreateTubeRequest request)
        {
            try
            {
                var tube = new Tube
                {
                    TubeId = Guid.NewGuid().ToString(),
                    TubeType = request.TubeType,
                    TubeNumber = request.TubeNumber,
                    DateOn = request.DateOn,
                    TimeOn = request.TimeOn,
                    DateOff = request.DateOff,
                    TimeOff = request.TimeOff,
                    OnNotes = request.OnNotes,
                    OffNotes = request.OffNotes,
                    TubeStatus = request.TubeStatus,
                    MissingNotes = request.MissingNotes,
                    ProjectId = request.ProjectId,
                    BatchName = request.BatchName,
                    LocationName = request.LocationName,
                    IsSynced = false,
                    IsEdited = false,
                    IsDeleted = false,
                    CreatedAt = DateTime.UtcNow,
                    UpdatedAt = DateTime.UtcNow
                };

                await _tubeRepository.AddAsync(tube);
                await _tubeRepository.SaveAsync();

                return new AddTubeResponse
                {
                    Data = new AddTubeData { TubeId = tube.TubeId },
                    Message = "Tube added successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new AddTubeResponse
                {
                    Message = "An error occurred while adding tube",
                    Status = 500
                };
            }
        }

        public async Task<UpdateTubeResponse> UpdateTubeAsync(UpdateTubeRequest request)
        {
            try
            {
                var tube = await _tubeRepository.GetByIdAsync(request.TubeId);
                if (tube == null)
                {
                    return new UpdateTubeResponse
                    {
                        Message = "Tube not found",
                        Status = 404
                    };
                }

                tube.TubeType = request.TubeType ?? tube.TubeType;
                tube.TubeNumber = request.TubeNumber ?? tube.TubeNumber;
                tube.DateOn = request.DateOn ?? tube.DateOn;
                tube.TimeOn = request.TimeOn ?? tube.TimeOn;
                tube.DateOff = request.DateOff ?? tube.DateOff;
                tube.TimeOff = request.TimeOff ?? tube.TimeOff;
                tube.OnNotes = request.OnNotes ?? tube.OnNotes;
                tube.OffNotes = request.OffNotes ?? tube.OffNotes;
                tube.TubeStatus = request.TubeStatus ?? tube.TubeStatus;
                tube.MissingNotes = request.MissingNotes ?? tube.MissingNotes;
                tube.UpdatedAt = DateTime.UtcNow;
                tube.IsEdited = true;

                await _tubeRepository.UpdateAsync(tube);
                await _tubeRepository.SaveAsync();

                return new UpdateTubeResponse
                {
                    Message = "Tube updated successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new UpdateTubeResponse
                {
                    Message = "An error occurred while updating tube",
                    Status = 500
                };
            }
        }

        public async Task<EditTubeResponse> EditTubeAsync(EditTubeRequest request)
        {
            try
            {
                var tube = await _tubeRepository.GetByIdAsync(request.TubeId);
                if (tube == null)
                {
                    return new EditTubeResponse
                    {
                        Message = "Tube not found",
                        Status = 404
                    };
                }

                tube.TubeType = request.TubeType ?? tube.TubeType;
                tube.TubeNumber = request.TubeNumber ?? tube.TubeNumber;
                tube.DateOn = request.DateOn ?? tube.DateOn;
                tube.TimeOn = request.TimeOn ?? tube.TimeOn;
                tube.DateOff = request.DateOff ?? tube.DateOff;
                tube.TimeOff = request.TimeOff ?? tube.TimeOff;
                tube.OnNotes = request.OnNotes ?? tube.OnNotes;
                tube.OffNotes = request.OffNotes ?? tube.OffNotes;
                tube.TubeStatus = request.TubeStatus ?? tube.TubeStatus;
                tube.MissingNotes = request.MissingNotes ?? tube.MissingNotes;
                tube.UpdatedAt = DateTime.UtcNow;
                tube.IsEdited = true;

                await _tubeRepository.UpdateAsync(tube);
                await _tubeRepository.SaveAsync();

                return new EditTubeResponse
                {
                    Message = "Tube edited successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new EditTubeResponse
                {
                    Message = "An error occurred while editing tube",
                    Status = 500
                };
            }
        }

        public async Task<DeleteTubeResponse> DeleteTubeAsync(string tubeId)
        {
            try
            {
                var tube = await _tubeRepository.GetByIdAsync(tubeId);
                if (tube == null)
                {
                    return new DeleteTubeResponse
                    {
                        Message = "Tube not found",
                        Status = 404
                    };
                }

                // Soft delete
                tube.IsDeleted = true;
                tube.UpdatedAt = DateTime.UtcNow;

                await _tubeRepository.UpdateAsync(tube);
                await _tubeRepository.SaveAsync();

                return new DeleteTubeResponse
                {
                    Message = "Tube deleted successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new DeleteTubeResponse
                {
                    Message = "An error occurred while deleting tube",
                    Status = 500
                };
            }
        }

        public async Task<CheckTubeStatusResponse> CheckTubeStatusAsync(string tubeId, string projectId)
        {
            try
            {
                var tube = await _tubeRepository.GetByIdAsync(tubeId);
                if (tube == null)
                {
                    return new CheckTubeStatusResponse
                    {
                        Message = "Tube not found",
                        Status = 404
                    };
                }

                return new CheckTubeStatusResponse
                {
                    Data = new CheckTubeStatusData
                    {
                        TubeId = tube.TubeId,
                        TubeStatus = tube.TubeStatus
                    },
                    Message = "Tube status retrieved successfully",
                    Status = 200
                };
            }
            catch (Exception ex)
            {
                // Log exception here
                return new CheckTubeStatusResponse
                {
                    Message = "An error occurred while checking tube status",
                    Status = 500
                };
            }
        }
    }
}
