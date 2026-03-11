using Microsoft.EntityFrameworkCore;
using GradkoBackend.Models;

namespace GradkoBackend.Data
{
    /// <summary>
    /// Entity Framework Core DbContext for Gradko application
    /// This context manages all database operations and entity relationships
    /// </summary>
    public class GradkoDbContext : DbContext
    {
        public GradkoDbContext(DbContextOptions<GradkoDbContext> options) : base(options)
        {
        }

        /// <summary>
        /// DbSet for User entities
        /// </summary>
        public DbSet<User> Users { get; set; }

        /// <summary>
        /// DbSet for Project entities
        /// </summary>
        public DbSet<Project> Projects { get; set; }

        /// <summary>
        /// DbSet for Batch entities
        /// </summary>
        public DbSet<Batch> Batches { get; set; }

        /// <summary>
        /// DbSet for Location entities
        /// </summary>
        public DbSet<Location> Locations { get; set; }

        /// <summary>
        /// DbSet for Tube entities
        /// </summary>
        public DbSet<Tube> Tubes { get; set; }

        /// <summary>
        /// Configures the model (entity relationships, constraints, indices)
        /// </summary>
        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);

            // User configuration
            modelBuilder.Entity<User>()
                .HasKey(u => u.Id);

            modelBuilder.Entity<User>()
                .HasIndex(u => u.UserEmail)
                .IsUnique();

            modelBuilder.Entity<User>()
                .HasIndex(u => u.UserLogin)
                .IsUnique();

            modelBuilder.Entity<User>()
                .HasMany(u => u.Projects)
                .WithOne(p => p.User)
                .HasForeignKey(p => p.UserId)
                .OnDelete(DeleteBehavior.Cascade);

            // Project configuration
            modelBuilder.Entity<Project>()
                .HasKey(p => p.ProjectId);

            modelBuilder.Entity<Project>()
                .Property(p => p.ProjectId)
                .HasDefaultValueSql("NEWID()");

            modelBuilder.Entity<Project>()
                .HasIndex(p => p.UserId);

            modelBuilder.Entity<Project>()
                .HasIndex(p => p.ProjectAccessId)
                .IsUnique();

            modelBuilder.Entity<Project>()
                .HasMany(p => p.Batches)
                .WithOne(b => b.Project)
                .HasForeignKey(b => b.ProjectId)
                .OnDelete(DeleteBehavior.Cascade);

            modelBuilder.Entity<Project>()
                .HasMany(p => p.Locations)
                .WithOne(l => l.Project)
                .HasForeignKey(l => l.ProjectId)
                .OnDelete(DeleteBehavior.Cascade);

            modelBuilder.Entity<Project>()
                .HasMany(p => p.Tubes)
                .WithOne(t => t.Project)
                .HasForeignKey(t => t.ProjectId)
                .OnDelete(DeleteBehavior.NoAction);

            // Batch configuration
            modelBuilder.Entity<Batch>()
                .HasKey(b => b.BatchId);

            modelBuilder.Entity<Batch>()
                .Property(b => b.BatchId)
                .HasDefaultValueSql("NEWID()");

            modelBuilder.Entity<Batch>()
                .HasIndex(b => b.ProjectId);

            modelBuilder.Entity<Batch>()
                .HasMany(b => b.Tubes)
                .WithOne(t => t.Batch)
                .HasForeignKey(t => t.ProjectId)
                .OnDelete(DeleteBehavior.NoAction);

            // Location configuration
            modelBuilder.Entity<Location>()
                .HasKey(l => l.LocationId);

            modelBuilder.Entity<Location>()
                .Property(l => l.LocationId)
                .HasDefaultValueSql("NEWID()");

            modelBuilder.Entity<Location>()
                .HasIndex(l => l.ProjectId);

            modelBuilder.Entity<Location>()
                .HasMany(l => l.Tubes)
                .WithOne(t => t.Location)
                .HasForeignKey(t => t.ProjectId)
                .OnDelete(DeleteBehavior.NoAction);

            // Tube configuration
            modelBuilder.Entity<Tube>()
                .HasKey(t => t.TubeId);

            modelBuilder.Entity<Tube>()
                .Property(t => t.TubeId)
                .HasDefaultValueSql("NEWID()");

            modelBuilder.Entity<Tube>()
                .HasIndex(t => t.ProjectId);

            modelBuilder.Entity<Tube>()
                .HasIndex(t => new { t.ProjectId, t.TubeNumber });

            // Add data seeding for status examples if needed
            // Seed can be added here
        }
    }
}
