using System;

namespace GradkoBackend.Models
{
    /// <summary>
    /// Represents a sampling tube in the Gradko application
    /// </summary>
    public class Tube
    {
        /// <summary>
        /// Unique identifier for the tube (UUID format)
        /// </summary>
        public string TubeId { get; set; } = Guid.NewGuid().ToString();

        /// <summary>
        /// Type of the tube
        /// </summary>
        public string TubeType { get; set; }

        /// <summary>
        /// Tube number/identifier
        /// </summary>
        public string TubeNumber { get; set; }

        /// <summary>
        /// Date when the tube was turned on (YYYY-MM-DD format)
        /// </summary>
        public string DateOn { get; set; }

        /// <summary>
        /// Time when the tube was turned on (HH:MM format)
        /// </summary>
        public string TimeOn { get; set; }

        /// <summary>
        /// Date when the tube was turned off (YYYY-MM-DD format)
        /// </summary>
        public string DateOff { get; set; }

        /// <summary>
        /// Time when the tube was turned off (HH:MM format)
        /// </summary>
        public string TimeOff { get; set; }

        /// <summary>
        /// Notes taken when the tube was activated
        /// </summary>
        public string OnNotes { get; set; }

        /// <summary>
        /// Notes taken when the tube was deactivated
        /// </summary>
        public string OffNotes { get; set; }

        /// <summary>
        /// Status of the tube (TimeOn, TimedOff, Completed, Missing, etc.)
        /// </summary>
        public string TubeStatus { get; set; }

        /// <summary>
        /// Notes about missing tubes
        /// </summary>
        public string MissingNotes { get; set; }

        /// <summary>
        /// Foreign key to the Project
        /// </summary>
        public string ProjectId { get; set; }

        /// <summary>
        /// Name of the batch this tube belongs to
        /// </summary>
        public string BatchName { get; set; }

        /// <summary>
        /// Name of the location where this tube is/was placed
        /// </summary>
        public string LocationName { get; set; }

        /// <summary>
        /// Flag indicating if the tube has been synced with the server
        /// </summary>
        public bool IsSynced { get; set; } = false;

        /// <summary>
        /// Flag indicating if the tube has been edited locally (offline)
        /// </summary>
        public bool IsEdited { get; set; } = false;

        /// <summary>
        /// Flag indicating if the tube has been soft-deleted
        /// </summary>
        public bool IsDeleted { get; set; } = false;

        /// <summary>
        /// Timestamp when the tube record was created
        /// </summary>
        public DateTime CreatedAt { get; set; }

        /// <summary>
        /// Timestamp when the tube record was last updated
        /// </summary>
        public DateTime UpdatedAt { get; set; }

        /// <summary>
        /// Navigation property: Project this tube belongs to
        /// </summary>
        public Project Project { get; set; }

        /// <summary>
        /// Navigation property: Location this tube is at
        /// </summary>
        public Location Location { get; set; }

        /// <summary>
        /// Navigation property: Batch this tube belongs to
        /// </summary>
        public Batch Batch { get; set; }
    }
}
