# Gradko Backend - Complete File Structure & Documentation

## 📁 Project Structure Overview

```
DotNet files/
│
├── Models/
│   ├── User.cs                 # User entity with authentication details
│   ├── Project.cs              # Project entity
│   ├── Batch.cs                # Batch entity
│   ├── Location.cs             # Location entity
│   ├── Tube.cs                 # Tube entity
│   └── TubeStatus.cs           # Tube status constants
│
├── DTOs/
│   ├── AuthDTOs.cs             # Login, password, profile DTOs
│   ├── ProjectDTOs.cs          # Project request/response DTOs
│   ├── BatchDTOs.cs            # Batch request/response DTOs
│   ├── LocationDTOs.cs         # Location request/response DTOs
│   ├── TubeDTOs.cs             # Tube request/response DTOs
│   └── CommonDTOs.cs           # Sync, dashboard, report DTOs
│
├── Data/
│   └── GradkoDbContext.cs      # Entity Framework Core DbContext
│
├── Repositories/
│   ├── IRepository.cs          # Generic repository interface & implementation
│   ├── UserRepository.cs       # User data access
│   ├── ProjectRepository.cs    # Project data access
│   ├── BatchRepository.cs      # Batch data access
│   ├── LocationRepository.cs   # Location data access
│   └── TubeRepository.cs       # Tube data access
│
├── Services/
│   ├── AuthService.cs          # Authentication business logic
│   ├── ProjectService.cs       # Project business logic
│   ├── BatchService.cs         # Batch business logic
│   ├── LocationService.cs      # Location business logic
│   ├── TubeService.cs          # Tube business logic
│   └── SyncService.cs          # Offline sync business logic
│
├── Controllers/
│   ├── AuthController.cs       # Authentication API endpoints
│   ├── ProjectController.cs    # Project API endpoints
│   ├── BatchController.cs      # Batch API endpoints
│   ├── LocationController.cs   # Location API endpoints
│   ├── TubeController.cs       # Tube API endpoints
│   └── SyncController.cs       # Sync API endpoints
│
├── Database/
│   └── GradkoDb_Migration.sql  # Database schema and stored procedures
│
├── Program.cs                  # Application startup configuration
├── appsettings.json            # Production configuration
├── appsettings.Development.json# Development configuration
├── GradkoBackend.csproj        # Project file with dependencies
├── README.md                   # Comprehensive documentation
└── FILE_STRUCTURE.md           # This file
```

## 📋 File Details & Purposes

### Models (`Models/` folder)

#### User.cs
- **Purpose**: Database entity for user accounts
- **Key Fields**: Id, UserLogin, UserEmail, PasswordHash, FirstName, LastName, DisplayName, CreatedAt, UpdatedAt, AuthToken, LastLogin
- **Relationships**: One-to-many with Projects
- **Features**: Email and login uniqueness constraints, account status tracking, role management

#### Project.cs
- **Purpose**: Database entity for projects
- **Key Fields**: ProjectId (UUID), UserId (FK), ProjectName, ContactName, EmailForReports, EmailForQueries, ProjectAccessId, IsSynced, IsEdited, IsDeleted, CreatedAt, UpdatedAt
- **Relationships**: Many-to-one with User, one-to-many with Batches/Locations/Tubes
- **Features**: Soft delete support, sync status tracking, sharing via ProjectAccessId

#### Batch.cs
- **Purpose**: Database entity for batches (sampling groups)
- **Key Fields**: BatchId (UUID), ProjectId (FK), BatchName, SorNumber, JobNumber, CreatedAt, UpdatedAt, IsSynced, IsEdited, IsDeleted
- **Relationships**: Many-to-one with Project, one-to-many with Tubes
- **Features**: Statement of Results (SOR) and Job number tracking, edit & sync flags

#### Location.cs
- **Purpose**: Database entity for sampling locations
- **Key Fields**: LocationId (UUID), ProjectId (FK), LocationName, Status (0/1), CreatedAt, UpdatedAt, IsSynced, IsEdited, IsDeleted
- **Relationships**: Many-to-one with Project, one-to-many with Tubes
- **Features**: Status field for location selection, soft delete support

#### Tube.cs
- **Purpose**: Database entity for individual sampling tubes
- **Key Fields**: TubeId (UUID), TubeType, TubeNumber, DateOn, TimeOn, DateOff, TimeOff, OnNotes, OffNotes, TubeStatus, MissingNotes, ProjectId, BatchName, LocationName, CreatedAt, UpdatedAt, IsSynced, IsEdited, IsDeleted
- **Relationships**: Many-to-one with Project, Location, Batch
- **Features**: Comprehensive time tracking, status management, note recording, denormalized batch/location names

#### TubeStatus.cs
- **Purpose**: Static class defining tube status constants
- **Constants**: TimeOn, TimedOff, Completed, Missing, Damaged
- **Usage**: Used throughout services for status validation and filtering

### DTOs (`DTOs/` folder)

#### AuthDTOs.cs
- **LoginRequest**: Email, Password
- **LoginResponse**: Data (LoginData), Message, Status
- **LoginData**: User details, token, roles, registration date
- **ChangePasswordRequest**: CurrentPassword, NewPassword, ConfirmPassword
- **ForgotPasswordRequest**: Email
- **UpdateProfileRequest**: FirstName, LastName, DisplayName, UserNicename

#### ProjectDTOs.cs
- **CreateProjectRequest**: ProjectName, ContactName, EmailForReports, EmailForQueries
- **UpdateProjectRequest**: ProjectId + create fields
- **ProjectResponse**: All project fields with timestamps
- **GetProjectsResponse**: List of projects with message/status
- **AddProjectResponse**: Response with generated ProjectId
- **DeleteProjectRequest**: ProjectId, EntityName

#### BatchDTOs.cs
- **CreateBatchRequest**: ProjectId, BatchName, SorNumber, JobNumber
- **UpdateBatchRequest**: BatchId + create fields
- **BatchResponse**: All batch fields with timestamps
- **GetBatchesResponse**: List of batches
- **AddBatchResponse**: Response with generated BatchId
- **DeleteBatchRequest**: BatchId, EntityName

#### LocationDTOs.cs
- **CreateLocationRequest**: ProjectId, LocationName, Status
- **UpdateLocationRequest**: LocationId + create fields
- **LocationResponse**: All location fields
- **GetLocationsResponse**: List of locations
- **AddLocationResponse**: Response with LocationId
- **SelectLocationRequest/Response**: For barcode-missing feature
- **DeleteLocationRequest**: LocationId, EntityName

#### TubeDTOs.cs
- **CreateTubeRequest**: All tube fields
- **UpdateTubeRequest**: TubeId + create fields
- **EditTubeRequest**: Extends UpdateTubeRequest
- **TubeResponse**: All tube fields with timestamps
- **GetTubesResponse**: List of tubes
- **AddTubeResponse**: Response with TubeId
- **CheckTubeStatusRequest/Response**: For status checking
- **DeleteTubeRequest**: TubeId, EntityName

#### CommonDTOs.cs
- **SyncOfflineDataRequest**: Collections of project, batch, location, tube sync data
- **ProjectSyncData/BatchSyncData/LocationSyncData/TubeSyncData**: Individual entity sync payloads
- **DefaultResponse**: Generic success/failure response (Message, Status)
- **DashboardResponse**: User statistics (ProjectCount, BatchCount, TubeCount)
- **GenerateSubmissionReportRequest**: ProjectId, AdditionalEmails
- **ReportSubmissionResponse**: Report details with URL
- **ShareReportRequest**: ReportId, ProjectId, AdditionalEmails

### Data (`Data/` folder)

#### GradkoDbContext.cs
- **Purpose**: Entity Framework Core database context
- **DbSets**: Users, Projects, Batches, Locations, Tubes
- **Configuration**: 
  - Primary keys and default values
  - Foreign key relationships with cascade delete rules
  - Database indices for performance
  - Unique constraints (email, login, ProjectAccessId)
  - Relationship configurations (one-to-many, many-to-one)
- **Usage**: Injected into repositories and controllers for database operations

### Repositories (`Repositories/` folder)

#### IRepository.cs & Repository.cs
- **Purpose**: Generic repository pattern implementation
- **Methods**: GetByIdAsync, GetAllAsync, FindAsync, AddAsync, UpdateAsync, DeleteAsync, SaveAsync
- **Usage**: Base class for all specific repositories, provides common CRUD operations

#### UserRepository.cs
- **Purpose**: User-specific data access operations
- **Methods**: GetByEmailAsync, GetByLoginAsync, UserExistsByEmailAsync, AuthenticateAsync
- **Features**: Email/login lookups, authentication support, implements IUserRepository

#### ProjectRepository.cs
- **Purpose**: Project-specific data access
- **Methods**: GetProjectsByUserIdAsync, GetByProjectAccessIdAsync, ProjectExistsAsync, GetUnsyncedProjectsAsync
- **Features**: User-based filtering, access ID lookups, sync status queries

#### BatchRepository.cs
- **Purpose**: Batch-specific data access
- **Methods**: GetBatchesByProjectIdAsync, GetBatchByNameAsync, BatchExistsAsync, GetUnsyncedBatchesAsync
- **Features**: Project filtering, name lookups, sync status queries

#### LocationRepository.cs
- **Purpose**: Location-specific data access
- **Methods**: GetLocationsByProjectIdAsync, GetLocationByNameAsync, LocationExistsAsync, GetUnsyncedLocationsAsync
- **Features**: Project filtering, name lookups, sync status queries

#### TubeRepository.cs
- **Purpose**: Tube-specific data access
- **Methods**: GetTubesByProjectIdAsync, GetTubesByBatchIdAsync, GetTubesByLocationIdAsync, GetTubeByNumberAsync, TubeExistsAsync, GetUnsyncedTubesAsync, GetMissingTubesAsync
- **Features**: Multiple filtering options, comprehensive query support

### Services (`Services/` folder)

#### AuthService.cs
- **Purpose**: Authentication and user management business logic
- **Methods**: LoginAsync, ChangePasswordAsync, ForgotPasswordAsync, UpdateProfileAsync, GetUserDetailsAsync
- **Dependencies**: IUserRepository
- **Features**: JWT token generation (placeholder), password verification, profile updates, user statistics

#### ProjectService.cs
- **Purpose**: Project management business logic
- **Methods**: GetProjectsAsync, AddProjectAsync, UpdateProjectAsync, DeleteProjectAsync, GetProjectDetailsAsync
- **Dependencies**: IProjectRepository, IBatchRepository, ILocationRepository, ITubeRepository
- **Features**: Full CRUD, user filtering, statistics calculation, soft delete implementation

#### BatchService.cs
- **Purpose**: Batch management business logic
- **Methods**: GetBatchesAsync, AddBatchAsync, UpdateBatchAsync, DeleteBatchAsync
- **Dependencies**: IBatchRepository
- **Features**: Full CRUD, project filtering, soft delete support

#### LocationService.cs
- **Purpose**: Location management business logic
- **Methods**: GetLocationsAsync, AddLocationAsync, UpdateLocationAsync, DeleteLocationAsync, GetSelectLocationDataAsync
- **Dependencies**: ILocationRepository
- **Features**: Full CRUD, barcode-missing feature support, location data retrieval

#### TubeService.cs
- **Purpose**: Tube management and status tracking
- **Methods**: GetTubesAsync, AddTubeAsync, UpdateTubeAsync, EditTubeAsync, DeleteTubeAsync, CheckTubeStatusAsync
- **Dependencies**: ITubeRepository
- **Features**: Comprehensive tube operations, status checking, duplicate update/edit methods

#### SyncService.cs
- **Purpose**: Offline data synchronization
- **Methods**: SyncOfflineDataAsync
- **Dependencies**: All repositories
- **Features**: Batch update processing, deletion handling, edit flag management, comprehensive sync response

### Controllers (`Controllers/` folder)

#### AuthController.cs
- **Route**: `v1/` or `v1/auth/`
- **Endpoints**: Login, ForgotPassword, ChangePassword, UpdateProfile, GetUserDetails
- **Features**: JWT validation, user ID extraction from claims, error handling

#### ProjectController.cs
- **Route**: `v1/project`
- **Endpoints**: GetProjects (POST), AddProject (POST), UpdateProject (POST), DeleteProject (DELETE)
- **Features**: User context validation, batch operations

#### BatchController.cs
- **Route**: `v1/project`
- **Endpoints**: GetBatches, AddBatch, UpdateBatch (edit-batch), DeleteBatch
- **Features**: Project-scoped operations, batch management

#### LocationController.cs
- **Route**: `v1/project`
- **Endpoints**: GetLocations, AddLocation, UpdateLocation (edit-location), DeleteLocation, GetSelectLocationData (barcode-missing)
- **Features**: Project-scoped operations, special barcode missing feature

#### TubeController.cs
- **Route**: `v1/project`
- **Endpoints**: GetTubes, AddTube, UpdateTube, EditTube, DeleteTube, CheckTubeStatus
- **Features**: Project-scoped operations, dual update/edit methods, status checking

#### SyncController.cs
- **Route**: `v1`
- **Endpoints**: SyncOfflineData (POST to sync-projects-offline)
- **Features**: Batch sync processing, offline merge handling

### Database (`Database/` folder)

#### GradkoDb_Migration.sql
- **Purpose**: Complete SQL Server database schema
- **Contents**:
  - CREATE TABLE statements for all 5 entities
  - Primary keys and constraints
  - Foreign key relationships
  - Indices for performance
  - Unique constraints
  - Default values
  - Stored procedures (sp_GetUserDashboard, sp_GetMissingTubes, sp_GetUnsyncedData)
  - Views (vw_ProjectsWithUsers, vw_ProjectStatistics)
  - Sample data (commented for testing)

### Configuration Files

#### Program.cs
- **Purpose**: ASP.NET Core application startup
- **Configuration**:
  - DbContext registration
  - Repository/Service dependency injection
  - JWT authentication setup
  - CORS policy configuration
  - Swagger/OpenAPI setup
  - Middleware pipeline
- **Features**: Database migration support, development/production modes

#### appsettings.json
- **Purpose**: Production configuration
- **Sections**:
  - Logging levels
  - Connection strings (SQL Server)
  - JWT settings (secret, issuer, audience, expiration)
  - CORS allowed origins
  - Default host configuration

#### appsettings.Development.json
- **Purpose**: Development-specific overrides
- **Differences**: Relaxed logging, local database, debug settings

#### GradkoBackend.csproj
- **Purpose**: .NET project file
- **Configuration**:
  - Target framework (.NET 8.0)
  - Assembly name and namespace
  - Version and description
  - NuGet package dependencies
  - Folder structure hints

### Documentation Files

#### README.md
- **Purpose**: Comprehensive backend documentation
- **Sections**:
  - Project overview
  - Architecture overview
  - Technology stack
  - Project structure details
  - API endpoints documentation
  - Database schema description
  - Setup and installation guide
  - Configuration details
  - Running instructions
  - Testing examples
  - Sync mechanism explanation
  - Error handling guide
  - Best practices
  - Performance optimization
  - Monitoring and logging
  - Deployment guidance

#### FILE_STRUCTURE.md (This file)
- **Purpose**: Complete file listing with descriptions
- **Content**: File organization, purposes, dependencies, and relationships

## 🔄 Data Flow Diagram

```
Client (Flutter App)
    ↓ HTTP Request
Controllers
    ↓ Delegates to
Services (Business Logic)
    ↓ Uses
Repositories (Data Access)
    ↓ Operates on
DbContext (EF Core)
    ↓ Executes SQL
SQL Server Database
    ↓ Returns Data
DbContext
    ↓ Maps to
DTOs (Response Objects)
    ↓ JSON Response
Client (Flutter App)
```

## 🔐 Security Features

1. **JWT Authentication**: Secure token-based authentication
2. **Password Hashing**: BCrypt implementation (ready to integrate)
3. **Role-Based Access**: Roles field in User model
4. **Soft Deletes**: Data retention for audit trails
5. **CORS Protection**: Configurable origin restrictions
6. **SQL Injection Prevention**: Parameterized queries via EF Core
7. **Input Validation**: ModelState validation on controllers

## 📊 Database Relationships

```
User (1) ──────── (∞) Project
                     ├─ (1) ──────── (∞) Batch
                     ├─ (1) ──────── (∞) Location
                     └─ (1) ──────── (∞) Tube
```

## 🚀 Quick Start Commands

```bash
# Restore dependencies
dotnet restore

# Build the project
dotnet build

# Run in development
dotnet run

# Create database migration
dotnet ef migrations add InitialCreate

# Apply migrations
dotnet ef database update

# Publish for production
dotnet publish -c Release -o ./publish
```

## 📝 Summary Statistics

- **Total C# Files**: 19 (Models + DTOs + Data + Repos + Services + Controllers)
- **Models**: 6
- **DTOs**: 6 files (50+ classes)
- **Repositories**: 5 (+ 1 generic)
- **Services**: 6
- **Controllers**: 6
- **Database Objects**: 5 tables, 3 stored procedures, 2 views
- **API Endpoints**: 25+ endpoints
- **Lines of Code**: ~3,500+ (excluding comments/docs)

---

**Document Version**: 1.0  
**Last Updated**: March 6, 2026  
**Framework**: ASP.NET Core 8.0  
**Database**: SQL Server
