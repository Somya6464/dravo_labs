using System;
using System.Collections.Generic;

namespace GradkoBackend.Models
{
    /// <summary>
    /// Represents a batch within a project
    /// </summary>
    public class Batch
    {
        /// <summary>
        /// Unique identifier for the batch (UUID format)
        /// </summary>
        public string BatchId { get; set; } = Guid.NewGuid().ToString();

        /// <summary>
        /// Foreign key to the Project this batch belongs to
        /// </summary>
        public string ProjectId { get; set; }

        /// <summary>
        /// Name of the batch
        /// </summary>
        public string BatchName { get; set; }

        /// <summary>
        /// Statement of Results (SOR) number
        /// </summary>
        public string SorNumber { get; set; }

        /// <summary>
        /// Job number associated with this batch
        /// </summary>
        public string JobNumber { get; set; }

        /// <summary>
        /// Flag indicating if the batch has been synced with the server
        /// </summary>
        public bool IsSynced { get; set; } = false;

        /// <summary>
        /// Flag indicating if the batch has been edited locally (offline)
        /// </summary>
        public bool IsEdited { get; set; } = false;

        /// <summary>
        /// Flag indicating if the batch has been soft-deleted
        /// </summary>
        public bool IsDeleted { get; set; } = false;

        /// <summary>
        /// Timestamp when the batch was created
        /// </summary>
        public DateTime CreatedAt { get; set; }

        /// <summary>
        /// Timestamp when the batch was last updated
        /// </summary>
        public DateTime UpdatedAt { get; set; }

        /// <summary>
        /// Navigation property: Project this batch belongs to
        /// </summary>
        public Project Project { get; set; }

        /// <summary>
        /// Navigation property: Collection of tubes in this batch
        /// </summary>
        public ICollection<Tube> Tubes { get; set; } = new List<Tube>();
    }
}
