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
    /// Interface for Project repository operations
    /// </summary>
    public interface IProjectRepository : IRepository<Project>
    {
        Task<IEnumerable<Project>> GetProjectsByUserIdAsync(int userId);
        Task<Project> GetByProjectAccessIdAsync(string accessId);
        Task<bool> ProjectExistsAsync(string projectId);
        Task<IEnumerable<Project>> GetUnsyncedProjectsAsync();
    }

    /// <summary>
    /// Project repository implementation
    /// </summary>
    public class ProjectRepository : Repository<Project>, IProjectRepository
    {
        private readonly GradkoDbContext _context;

        public ProjectRepository(GradkoDbContext context) : base(context)
        {
            _context = context;
        }

        public async Task<IEnumerable<Project>> GetProjectsByUserIdAsync(int userId)
        {
            return await _context.Projects
                .Where(p => p.UserId == userId && !p.IsDeleted)
                .OrderByDescending(p => p.CreatedAt)
                .ToListAsync();
        }

        public async Task<Project> GetByProjectAccessIdAsync(string accessId)
        {
            return await _context.Projects
                .Include(p => p.Batches)
                .Include(p => p.Locations)
                .Include(p => p.Tubes)
                .FirstOrDefaultAsync(p => p.ProjectAccessId == accessId && !p.IsDeleted);
        }

        public async Task<bool> ProjectExistsAsync(string projectId)
        {
            return await _context.Projects.AnyAsync(p => p.ProjectId == projectId && !p.IsDeleted);
        }

        public async Task<IEnumerable<Project>> GetUnsyncedProjectsAsync()
        {
            return await _context.Projects
                .Where(p => !p.IsSynced)
                .ToListAsync();
        }
    }
}
