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
    /// Interface for User repository operations
    /// </summary>
    public interface IUserRepository : IRepository<User>
    {
        Task<User> GetByEmailAsync(string email);
        Task<User> GetByLoginAsync(string login);
        Task<bool> UserExistsByEmailAsync(string email);
        Task<User> AuthenticateAsync(string email, string password);
    }

    /// <summary>
    /// User repository implementation
    /// </summary>
    public class UserRepository : Repository<User>, IUserRepository
    {
        private readonly GradkoDbContext _context;

        public UserRepository(GradkoDbContext context) : base(context)
        {
            _context = context;
        }

        public async Task<User> GetByEmailAsync(string email)
        {
            return await _context.Users.FirstOrDefaultAsync(u => u.UserEmail == email);
        }

        public async Task<User> GetByLoginAsync(string login)
        {
            return await _context.Users.FirstOrDefaultAsync(u => u.UserLogin == login);
        }

        public async Task<bool> UserExistsByEmailAsync(string email)
        {
            return await _context.Users.AnyAsync(u => u.UserEmail == email);
        }

        public async Task<User> AuthenticateAsync(string email, string password)
        {
            var user = await GetByEmailAsync(email);
            if (user == null)
                return null;

            // In real implementation, verify password hash
            // return BCrypt.Net.BCrypt.Verify(password, user.PasswordHash) ? user : null;
            return user;
        }
    }
}
