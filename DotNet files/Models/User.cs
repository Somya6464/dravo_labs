using System;
using System.Collections.Generic;

namespace GradkoBackend.Models
{
    /// <summary>
    /// Represents a user in the Gradko application
    /// </summary>
    public class User
    {
        /// <summary>
        /// Unique identifier for the user
        /// </summary>
        public int Id { get; set; }

        /// <summary>
        /// User login/username
        /// </summary>
        public string UserLogin { get; set; }

        /// <summary>
        /// User email address (unique)
        /// </summary>
        public string UserEmail { get; set; }

        /// <summary>
        /// Password hash (should be hashed using bcrypt or similar)
        /// </summary>
        public string PasswordHash { get; set; }

        /// <summary>
        /// User's first name
        /// </summary>
        public string FirstName { get; set; }

        /// <summary>
        /// User's last name
        /// </summary>
        public string LastName { get; set; }

        /// <summary>
        /// User's display name
        /// </summary>
        public string DisplayName { get; set; }

        /// <summary>
        /// User registration date
        /// </summary>
        public DateTime UserRegistered { get; set; }

        /// <summary>
        /// User account status (active, inactive, pending, etc.)
        /// </summary>
        public string UserAccountStatus { get; set; } = "active";

        /// <summary>
        /// User activation key for email verification
        /// </summary>
        public string UserActivationKey { get; set; }

        /// <summary>
        /// User roles (comma-separated or reference to UserRole table)
        /// </summary>
        public string Roles { get; set; } = "user";

        /// <summary>
        /// User URL/profile link
        /// </summary>
        public string UserUrl { get; set; }

        /// <summary>
        /// User nicename (URL-friendly username)
        /// </summary>
        public string UserNicename { get; set; }

        /// <summary>
        /// Flag to indicate if email is verified
        /// </summary>
        public bool IsEmailVerified { get; set; } = false;

        /// <summary>
        /// JWT authentication token
        /// </summary>
        public string AuthToken { get; set; }

        /// <summary>
        /// Last login timestamp
        /// </summary>
        public DateTime? LastLogin { get; set; }

        /// <summary>
        /// Timestamp when the record was created
        /// </summary>
        public DateTime CreatedAt { get; set; }

        /// <summary>
        /// Timestamp when the record was last updated
        /// </summary>
        public DateTime UpdatedAt { get; set; }

        /// <summary>
        /// Navigation property: Collection of projects created by this user
        /// </summary>
        public ICollection<Project> Projects { get; set; } = new List<Project>();
    }
}
