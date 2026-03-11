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
    /// Interface for Tube repository operations
    /// </summary>
    public interface ITubeRepository : IRepository<Tube>
    {
        Task<IEnumerable<Tube>> GetTubesByProjectIdAsync(string projectId);
        Task<IEnumerable<Tube>> GetTubesByBatchIdAsync(string batchId);
        Task<IEnumerable<Tube>> GetTubesByLocationIdAsync(string locationId);
        Task<Tube> GetTubeByNumberAsync(string tubeNumber, string projectId);
        Task<bool> TubeExistsAsync(string tubeId);
        Task<IEnumerable<Tube>> GetUnsyncedTubesAsync();
        Task<IEnumerable<Tube>> GetMissingTubesAsync(string projectId);
    }

    /// <summary>
    /// Tube repository implementation
    /// </summary>
    public class TubeRepository : Repository<Tube>, ITubeRepository
    {
        private readonly GradkoDbContext _context;

        public TubeRepository(GradkoDbContext context) : base(context)
        {
            _context = context;
        }

        public async Task<IEnumerable<Tube>> GetTubesByProjectIdAsync(string projectId)
        {
            return await _context.Tubes
                .Where(t => t.ProjectId == projectId && !t.IsDeleted)
                .OrderByDescending(t => t.CreatedAt)
                .ToListAsync();
        }

        public async Task<IEnumerable<Tube>> GetTubesByBatchIdAsync(string batchId)
        {
            return await _context.Tubes
                .Where(t => t.BatchName == batchId && !t.IsDeleted)
                .OrderByDescending(t => t.CreatedAt)
                .ToListAsync();
        }

        public async Task<IEnumerable<Tube>> GetTubesByLocationIdAsync(string locationId)
        {
            return await _context.Tubes
                .Where(t => t.LocationName == locationId && !t.IsDeleted)
                .OrderByDescending(t => t.CreatedAt)
                .ToListAsync();
        }

        public async Task<Tube> GetTubeByNumberAsync(string tubeNumber, string projectId)
        {
            return await _context.Tubes
                .FirstOrDefaultAsync(t => t.TubeNumber == tubeNumber && t.ProjectId == projectId && !t.IsDeleted);
        }

        public async Task<bool> TubeExistsAsync(string tubeId)
        {
            return await _context.Tubes.AnyAsync(t => t.TubeId == tubeId && !t.IsDeleted);
        }

        public async Task<IEnumerable<Tube>> GetUnsyncedTubesAsync()
        {
            return await _context.Tubes
                .Where(t => !t.IsSynced)
                .ToListAsync();
        }

        public async Task<IEnumerable<Tube>> GetMissingTubesAsync(string projectId)
        {
            return await _context.Tubes
                .Where(t => t.ProjectId == projectId && t.TubeStatus == TubeStatus.Missing && !t.IsDeleted)
                .ToListAsync();
        }
    }
}
