using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using GradkoBackend.Models;
using GradkoBackend.Data;

namespace GradkoBackend.Repositories
{
    /// <summary>
    /// Interface for Location repository operations
    /// </summary>
    public interface ILocationRepository : IRepository<Location>
    {
        Task<IEnumerable<Location>> GetLocationsByProjectIdAsync(string projectId);
        Task<Location> GetLocationByNameAsync(string locationName, string projectId);
        Task<bool> LocationExistsAsync(string locationId);
        Task<IEnumerable<Location>> GetUnsyncedLocationsAsync();
    }

    /// <summary>
    /// Location repository implementation
    /// </summary>
    public class LocationRepository : Repository<Location>, ILocationRepository
    {
        private readonly GradkoDbContext _context;

        public LocationRepository(GradkoDbContext context) : base(context)
        {
            _context = context;
        }

        public async Task<IEnumerable<Location>> GetLocationsByProjectIdAsync(string projectId)
        {
            return await _context.Locations
                .Where(l => l.ProjectId == projectId && !l.IsDeleted)
                .OrderByDescending(l => l.CreatedAt)
                .ToListAsync();
        }

        public async Task<Location> GetLocationByNameAsync(string locationName, string projectId)
        {
            return await _context.Locations
                .FirstOrDefaultAsync(l => l.LocationName == locationName && l.ProjectId == projectId && !l.IsDeleted);
        }

        public async Task<bool> LocationExistsAsync(string locationId)
        {
            return await _context.Locations.AnyAsync(l => l.LocationId == locationId && !l.IsDeleted);
        }

        public async Task<IEnumerable<Location>> GetUnsyncedLocationsAsync()
        {
            return await _context.Locations
                .Where(l => !l.IsSynced)
                .ToListAsync();
        }
    }
}
