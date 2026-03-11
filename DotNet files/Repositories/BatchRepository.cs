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
    /// Interface for Batch repository operations
    /// </summary>
    public interface IBatchRepository : IRepository<Batch>
    {
        Task<IEnumerable<Batch>> GetBatchesByProjectIdAsync(string projectId);
        Task<Batch> GetBatchByNameAsync(string batchName, string projectId);
        Task<bool> BatchExistsAsync(string batchId);
        Task<IEnumerable<Batch>> GetUnsyncedBatchesAsync();
    }

    /// <summary>
    /// Batch repository implementation
    /// </summary>
    public class BatchRepository : Repository<Batch>, IBatchRepository
    {
        private readonly GradkoDbContext _context;

        public BatchRepository(GradkoDbContext context) : base(context)
        {
            _context = context;
        }

        public async Task<IEnumerable<Batch>> GetBatchesByProjectIdAsync(string projectId)
        {
            return await _context.Batches
                .Where(b => b.ProjectId == projectId && !b.IsDeleted)
                .OrderByDescending(b => b.CreatedAt)
                .ToListAsync();
        }

        public async Task<Batch> GetBatchByNameAsync(string batchName, string projectId)
        {
            return await _context.Batches
                .FirstOrDefaultAsync(b => b.BatchName == batchName && b.ProjectId == projectId && !b.IsDeleted);
        }

        public async Task<bool> BatchExistsAsync(string batchId)
        {
            return await _context.Batches.AnyAsync(b => b.BatchId == batchId && !b.IsDeleted);
        }

        public async Task<IEnumerable<Batch>> GetUnsyncedBatchesAsync()
        {
            return await _context.Batches
                .Where(b => !b.IsSynced)
                .ToListAsync();
        }
    }
}
