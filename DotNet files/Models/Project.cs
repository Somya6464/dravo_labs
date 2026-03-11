using System;
using System.Collections.Generic;

namespace GradkoBackend.Models
{
    /// <summary>
    /// Represents a project in the Gradko application
    /// </summary>
    public class Project
    {
        /// <summary>
        /// Unique identifier for the project (UUID format)
        /// </summary>
        public string ProjectId { get; set; } = Guid.NewGuid().ToString();

        /// <summary>
        /// Foreign key to the User who created this project
        /// </summary>
        public int UserId { get; set; }

        /// <summary>
        /// Project name
        /// </summary>
        public string ProjectName { get; set; }

        /// <summary>
        /// Contact person name for the project
        /// </summary>
        public string ContactName { get; set; }

        /// <summary>
        /// Email address for sending reports
        /// </summary>
        public string EmailForReports { get; set; }

        /// <summary>
        /// Email address for queries/questions about the project
        /// </summary>
        public string EmailForQueries { get; set; }

        /// <summary>
        /// Project access ID for sharing/permissions
        /// </summary>
        public string ProjectAccessId { get; set; }

        /// <summary>
        /// Flag indicating if the project has been synced with the server
        /// </summary>
        public bool IsSynced { get; set; } = false;

        /// <summary>
        /// Flag indicating if the project has been edited locally (offline)
        /// </summary>
        public bool IsEdited { get; set; } = false;

        /// <summary>
        /// Flag indicating if the project has been soft-deleted
        /// </summary>
        public bool IsDeleted { get; set; } = false;

        /// <summary>
        /// Timestamp when the project was created
        /// </summary>
        public DateTime CreatedAt { get; set; }

        /// <summary>
        /// Timestamp when the project was last updated
        /// </summary>
        public DateTime UpdatedAt { get; set; }

        /// <summary>
        /// Navigation property: User who created this project
        /// </summary>
        public User User { get; set; }

        /// <summary>
        /// Navigation property: Collection of batches in this project
        /// </summary>
        public ICollection<Batch> Batches { get; set; } = new List<Batch>();

        /// <summary>
        /// Navigation property: Collection of locations in this project
        /// </summary>
        public ICollection<Location> Locations { get; set; } = new List<Location>();

        /// <summary>
        /// Navigation property: Collection of tubes in this project
        /// </summary>
        public ICollection<Tube> Tubes { get; set; } = new List<Tube>();
    }
}
