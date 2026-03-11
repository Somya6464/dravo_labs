# Gradko Environmental Sampling Management System - .NET Backend

## Project Overview

This is a comprehensive REST API backend for the Gradko environmental sampling management application, built with **ASP.NET Core 8.0** and **Entity Framework Core**. It provides complete CRUD operations for managing projects, batches, locations, tubes, and user authentication with offline synchronization support.

## Architecture Overview

```
GradkoBackend
├── Models/              # Database entities and domain models
├── DTOs/                # Data Transfer Objects for API requests/responses
├── Data/                # Entity Framework Core DbContext
├── Repositories/        # Data access layer with repository pattern
├── Services/            # Business logic layer
├── Controllers/         # API endpoints
├── Database/            # SQL migration scripts
└── Configuration/       # Application settings (appsettings.json, Program.cs)
```

## Technology Stack

- **Framework**: ASP.NET Core 8.0
- **Database**: SQL Server
- **ORM**: Entity Framework Core 8.0
- **Authentication**: JWT Bearer Tokens
- **API Documentation**: Swagger/OpenAPI
- **Security**: BCrypt for password hashing
- **Logging**: Serilog

## Project Structure

### Models (`Models/`)

Core database entities representing the application domain:

- **User** - User accounts with authentication and profile information
- **Project** - Environmental sampling projects
- **Batch** - Batch grouping within projects (SOR/Job batches)
- **Location** - Sampling locations within projects
- **Tube** - Individual sampling tubes with on/off times and status

Each model includes:
- Primary key (UUID or auto-increment)
- Timestamps (CreatedAt, UpdatedAt)
- Soft delete flags (IsDeleted)
- Sync flags (IsSynced, IsEdited) for offline functionality
- Navigation properties for relationships

### DTOs (`DTOs/`)

Data Transfer Objects organized by feature:

- **AuthDTOs.cs** - Login, password change, profile update
- **ProjectDTOs.cs** - Project CRUD operations
- **BatchDTOs.cs** - Batch management
- **LocationDTOs.cs** - Location management
- **TubeDTOs.cs** - Tube operations and status checking
- **CommonDTOs.cs** - Shared DTOs (sync, reports, dashboard)

### Data Layer (`Data/`)

**GradkoDbContext.cs** - Entity Framework DbContext with:
- DbSet configurations for all entities
- Foreign key relationships
- Cascade delete rules
- Database indices for performance
- Default value configurations

### Repository Pattern (`Repositories/`)

Generic and specific repository implementations:

**IRepository&lt;T&gt;** - Generic interface providing:
- GetByIdAsync()
- GetAllAsync()
- FindAsync()
- AddAsync()
- UpdateAsync()
- DeleteAsync()
- SaveAsync()

**Specific Repositories**:
- `IUserRepository` / `UserRepository` - Users with email/login lookup
- `IProjectRepository` / `ProjectRepository` - Projects by user, access ID
- `IBatchRepository` / `BatchRepository` - Batches by project
- `ILocationRepository` / `LocationRepository` - Locations by project
- `ITubeRepository` / `TubeRepository` - Tubes with multiple query methods

### Services (`Services/`)

Business logic layer implementing service interfaces:

- **AuthService** - Authentication, password management, user details
- **ProjectService** - Project CRUD and statistics
- **BatchService** - Batch management operations
- **LocationService** - Location management and barcode missing feature
- **TubeService** - Tube CRUD, status checking, editing
- **SyncService** - Offline data synchronization

### Controllers (`Controllers/`)

RESTful API endpoints following the Flask route structure:

- **AuthController** - Authentication endpoints
- **ProjectController** - Project operations (`v1/project/*`)
- **BatchController** - Batch operations (`v1/project/*`)
- **LocationController** - Location operations (`v1/project/*`)
- **TubeController** - Tube operations (`v1/project/*`)
- **SyncController** - Synchronization endpoints (`v1/sync-*`)

## API Endpoints

### Authentication Endpoints

```
POST   /v1/login                    - User login
POST   /v1/forgot-password          - Request password reset
POST   /v1/change-password          - Change password (requires auth)
POST   /v1/update-profile           - Update user profile (requires auth)
GET    /v1/get-user-details         - Get user dashboard data (requires auth)
```

### Project Endpoints

```
POST   /v1/project/get-projects     - Get all projects for user (requires auth)
POST   /v1/project/add              - Create new project (requires auth)
POST   /v1/project/edit             - Update project (requires auth)
DELETE /v1/project/delete-project-entities - Delete project (requires auth)
```

### Batch Endpoints

```
POST   /v1/project/get-batches      - Get batches for project (requires auth)
POST   /v1/project/add-batch        - Create batch (requires auth)
POST   /v1/project/edit-batch       - Update batch (requires auth)
DELETE /v1/project/delete-project-entities - Delete batch (requires auth)
```

### Location Endpoints

```
POST   /v1/project/get-locations    - Get locations for project (requires auth)
POST   /v1/project/add-location     - Create location (requires auth)
POST   /v1/project/edit-location    - Update location (requires auth)
DELETE /v1/project/delete-project-entities - Delete location (requires auth)
POST   /v1/project/barcode-missing  - Get locations (barcode missing feature)
```

### Tube Endpoints

```
POST   /v1/project/get-tubes        - Get tubes for project (requires auth)
POST   /v1/project/add-tube         - Create tube (requires auth)
POST   /v1/project/update-tube      - Update tube (requires auth)
POST   /v1/project/edit-tube        - Edit tube (requires auth)
DELETE /v1/project/delete-project-entities - Delete tube (requires auth)
POST   /v1/project/check-tube       - Check tube status (requires auth)
```

### Sync Endpoints

```
POST   /v1/sync-projects-offline    - Sync offline data (requires auth)
```

## Database Schema

### Tables

#### Users
- Primary storage for user accounts
- Unique constraints on email and username
- Password stored as hash (BCrypt)
- Session token management
- Last login tracking

#### Projects
- User-owned projects
- UUID primary key
- Unique project access ID for sharing
- Soft delete support
- Sync status tracking

#### Batches
- Grouped under projects
- SOR and Job number tracking
- Cascade delete with projects
- Edit and sync status flags

#### Locations
- Sampling locations within projects
- Status field (0=not selected, 1=selected)
- Indexed for fast queries
- Supports soft deletion

#### Tubes
- Individual sampling tubes
- On/off date and time tracking
- Status tracking (TimeOn, TimedOff, Missing, etc.)
- Denormalized batch and location names
- Comprehensive notemaking support

### Indices

Performance-optimized indices on:
- User email and login
- Project user ID and access ID
- Batch and location project IDs
- Tube project ID and number
- Status fields for filtering

### Stored Procedures

- `sp_GetUserDashboard` - User statistics
- `sp_GetMissingTubes` - Missing tube reports
- `sp_GetUnsyncedData` - Offline sync data retrieval

### Views

- `vw_ProjectsWithUsers` - Projects with user details
- `vw_ProjectStatistics` - Project counts and statistics

## Authentication & Authorization

### JWT Token Flow

1. User logs in with email/password
2. System verifies credentials
3. JWT token generated with 24-hour expiration
4. Token included in Authorization header for subsequent requests
5. Token validated on each protected endpoint

### JWT Claims

- `sub` (Subject) - User ID
- `email` - User email
- `roles` - User roles
- `exp` - Token expiration
- `iat` - Token issued at

### Bearer Token Usage

```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

## Setup & Installation

### Prerequisites

- .NET 8.0 SDK or later
- SQL Server 2019 or later (or LocalDB for development)
- Visual Studio 2022 or VS Code

### Installation Steps

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd GradkoBackend
   ```

2. **Restore NuGet packages**
   ```bash
   dotnet restore
   ```

3. **Update connection string** in `appsettings.json`
   ```json
   "ConnectionStrings": {
     "DefaultConnection": "Server=YOUR_SERVER;Database=GradkoDb;Trusted_Connection=true;"
   }
   ```

4. **Create database** - Execute the migration script
   ```bash
   -- Run GradkoDb_Migration.sql on your SQL Server
   ```

5. **Apply Entity Framework migrations**
   ```bash
   dotnet ef database update
   ```

6. **Run the application**
   ```bash
   dotnet run
   ```

7. **Access Swagger documentation**
   Navigate to `https://localhost:7001` (or your configured port)

## Configuration

### appsettings.json

```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=.;Database=GradkoDb;..."
  },
  "JwtSettings": {
    "SecretKey": "your-secret-key-min-32-characters",
    "Issuer": "GradkoApp",
    "Audience": "GradkoAppUsers",
    "ExpirationMinutes": 1440
  },
  "Cors": {
    "AllowedOrigins": [
      "http://localhost:3000",
      "https://app.gradko.com"
    ]
  }
}
```

### CORS Configuration

- Development: Allow all origins
- Production: Restrict to specified origins
- Configure in `Program.cs`

## Running the Application

### Development Mode

```bash
dotnet run --configuration Debug
```

Swagger UI available at: `https://localhost:7001`

### Production Mode

```bash
dotnet run --configuration Release
```

## Testing

### Sample Login Request

```bash
curl -X POST https://localhost:7001/v1/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123"
  }'
```

### Sample Project Creation

```bash
curl -X POST https://localhost:7001/v1/project/add \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "projectName": "Site A Monitoring",
    "contactName": "John Doe",
    "emailForReports": "reports@example.com",
    "emailForQueries": "queries@example.com"
  }'
```

## Sync Mechanism

Supports offline functionality with the following sync process:

1. Client maintains local database (SQLite)
2. Changes marked with sync flags (IsSynced, IsEdited)
3. When online, client submits batches of changes
4. Server processes and reconciles data
5. Returns sync confirmation
6. Client updates local sync status

## Error Handling

### Response Status Codes

- **200** - Success
- **400** - Bad Request (validation error)
- **401** - Unauthorized (missing/invalid token)
- **404** - Not Found
- **500** - Server Error

### Error Response Format

```json
{
  "message": "Error description",
  "status": 400
}
```

## Best Practices

1. **Always use HTTPS** in production
2. **Rotate JWT secret key** regularly
3. **Use parameterized queries** (EF Core handles this)
4. **Implement rate limiting** for auth endpoints
5. **Log all authentication attempts**
6. **Keep database backups** updated
7. **Use stored procedures** for complex queries
8. **Monitor slow queries** and optimize indices
9. **Implement request validation** on all inputs
10. **Use soft deletes** for audit trail support

## Performance Optimization

### Database Optimization

- Indices on foreign keys and frequently queried columns
- Async/await for all database operations
- Query projection to retrieve only needed fields
- Connection pooling configured in EF Core

### API Optimization

- Response caching for suitable endpoints
- Compression enabled for HTTP responses
- Pagination for large result sets
- Lazy loading disabled, eager loading where needed

## Monitoring & Logging

### Serilog Configuration

- File logging to `logs/` directory
- Console output for debugging
- Structured logging for analysis
- Different log levels by environment

### Key Metrics to Monitor

- Authentication failure rate
- API response times
- Database query performance
- Sync operation success rate
- Error rates by endpoint

## Deployment

### Docker (Optional)

```dockerfile
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS base
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
...
```

### Azure App Service

1. Build release version
2. Publish to Azure App Service
3. Configure connection strings
4. Set JWT secret in Key Vault
5. Enable authentication in App Service

### CI/CD Pipeline

- Automated build on commit
- Unit tests execution
- Database migration testing
- Automated deployment to staging
- Manual promotion to production

## Support & Documentation

- **API Documentation**: Available via Swagger UI
- **Database Scripts**: In `Database/` folder
- **Sample Data**: Commented in migration script
- **Error Messages**: Standard HTTP status codes

## License

© 2026 Gradko Labs. All rights reserved.

---

**Version**: 1.0.0  
**Last Updated**: March 6, 2026  
**Framework**: ASP.NET Core 8.0  
**Database**: SQL Server
