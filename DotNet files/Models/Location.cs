using System;
using System.Collections.Generic;

namespace GradkoBackend.Models
{
    /// <summary>
    /// Represents a sampling location within a project
    /// </summary>
    public class Location
    {
        /// <summary>
        /// Unique identifier for the location (UUID format)
        /// </summary>
        public string LocationId { get; set; } = Guid.NewGuid().ToString();

        /// <summary>
        /// Foreign key to the Project this location belongs to
        /// </summary>
        public string ProjectId { get; set; }

        /// <summary>
        /// Name of the location
        /// </summary>
        public string LocationName { get; set; }

        /// <summary>
        /// Status of the location (0 = not selected, 1 = selected)
        /// </summary>
        public int Status { get; set; } = 0;

        /// <summary>
        /// Flag indicating if the location has been synced with the server
        /// </summary>
        public bool IsSynced { get; set; } = false;

        /// <summary>
        /// Flag indicating if the location has been edited locally (offline)
        /// </summary>
        public bool IsEdited { get; set; } = false;

        /// <summary>
        /// Flag indicating if the location has been soft-deleted
        /// </summary>
        public bool IsDeleted { get; set; } = false;

        /// <summary>
        /// Timestamp when the location was created
        /// </summary>
        public DateTime CreatedAt { get; set; }

        /// <summary>
        /// Timestamp when the location was last updated
        /// </summary>
        public DateTime UpdatedAt { get; set; }

        /// <summary>
        /// Navigation property: Project this location belongs to
        /// </summary>
        public Project Project { get; set; }

        /// <summary>
        /// Navigation property: Collection of tubes at this location
        /// </summary>
        public ICollection<Tube> Tubes { get; set; } = new List<Tube>();
    }
}
