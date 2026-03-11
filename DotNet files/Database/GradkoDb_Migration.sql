-- ============================================================
-- GRADKO APPLICATION DATABASE SCHEMA
-- SQL Server Script for Creating Database Tables
-- ============================================================
-- create database GradkoDb;
-- use GradkoDb;
-- ============================================================
-- Users Table
-- Stores user account information and authentication details
-- ============================================================
CREATE TABLE [dbo].[Users] (
    [Id] INT PRIMARY KEY IDENTITY(1, 1),
    [UserLogin] NVARCHAR(100) NOT NULL UNIQUE,
    [UserEmail] NVARCHAR(255) NOT NULL UNIQUE,
    [PasswordHash] NVARCHAR(500) NOT NULL,
    [FirstName] NVARCHAR(100),
    [LastName] NVARCHAR(100),
    [DisplayName] NVARCHAR(150),
    [UserRegistered] DATETIME NOT NULL DEFAULT GETUTCDATE(),
    [UserAccountStatus] NVARCHAR(50) DEFAULT 'active',
    [UserActivationKey] NVARCHAR(500),
    [Roles] NVARCHAR(500) DEFAULT 'user',
    [UserUrl] NVARCHAR(255),
    [UserNicename] NVARCHAR(100),
    [IsEmailVerified] BIT DEFAULT 0,
    [AuthToken] NVARCHAR(MAX),
    [LastLogin] DATETIME,
    [CreatedAt] DATETIME NOT NULL DEFAULT GETUTCDATE(),
    [UpdatedAt] DATETIME NOT NULL DEFAULT GETUTCDATE(),
    -- Indexes
    INDEX [IX_UserEmail] ([UserEmail]),
    INDEX [IX_UserLogin] ([UserLogin])
);
-- ============================================================
-- Projects Table
-- Stores project information for environmental sampling
-- ============================================================
CREATE TABLE [dbo].[Projects] (
    [ProjectId] NVARCHAR(36) PRIMARY KEY DEFAULT NEWID(),
    [UserId] INT NOT NULL,
    [ProjectName] NVARCHAR(255) NOT NULL,
    [ContactName] NVARCHAR(200),
    [EmailForReports] NVARCHAR(255),
    [EmailForQueries] NVARCHAR(255),
    [ProjectAccessId] NVARCHAR(36) UNIQUE,
    [IsSynced] BIT DEFAULT 0,
    [IsEdited] BIT DEFAULT 0,
    [IsDeleted] BIT DEFAULT 0,
    [CreatedAt] DATETIME NOT NULL DEFAULT GETUTCDATE(),
    [UpdatedAt] DATETIME NOT NULL DEFAULT GETUTCDATE(),
    -- Foreign Key
    CONSTRAINT [FK_Projects_Users] FOREIGN KEY ([UserId]) REFERENCES [dbo].[Users]([Id]) ON DELETE CASCADE,
    -- Indexes
    INDEX [IX_UserId] ([UserId]),
    INDEX [IX_ProjectAccessId] ([ProjectAccessId]),
    INDEX [IX_IsDeleted] ([IsDeleted])
);
-- ============================================================
-- Batches Table
-- Stores batch information within projects
-- ============================================================
CREATE TABLE [dbo].[Batches] (
    [BatchId] NVARCHAR(36) PRIMARY KEY DEFAULT NEWID(),
    [ProjectId] NVARCHAR(36) NOT NULL,
    [BatchName] NVARCHAR(255) NOT NULL,
    [SorNumber] NVARCHAR(100),
    [JobNumber] NVARCHAR(100),
    [IsSynced] BIT DEFAULT 0,
    [IsEdited] BIT DEFAULT 0,
    [IsDeleted] BIT DEFAULT 0,
    [CreatedAt] DATETIME NOT NULL DEFAULT GETUTCDATE(),
    [UpdatedAt] DATETIME NOT NULL DEFAULT GETUTCDATE(),
    -- Foreign Key
    CONSTRAINT [FK_Batches_Projects] FOREIGN KEY ([ProjectId]) REFERENCES [dbo].[Projects]([ProjectId]) ON DELETE CASCADE,
    -- Indexes
    INDEX [IX_ProjectId] ([ProjectId]),
    INDEX [IX_IsDeleted] ([IsDeleted])
);
-- ============================================================
-- Locations Table
-- Stores sampling location information within projects
-- ============================================================
CREATE TABLE [dbo].[Locations] (
    [LocationId] NVARCHAR(36) PRIMARY KEY DEFAULT NEWID(),
    [ProjectId] NVARCHAR(36) NOT NULL,
    [LocationName] NVARCHAR(255) NOT NULL,
    [Status] INT DEFAULT 0,
    -- 0 = not selected, 1 = selected
    [IsSynced] BIT DEFAULT 0,
    [IsEdited] BIT DEFAULT 0,
    [IsDeleted] BIT DEFAULT 0,
    [CreatedAt] DATETIME NOT NULL DEFAULT GETUTCDATE(),
    [UpdatedAt] DATETIME NOT NULL DEFAULT GETUTCDATE(),
    -- Foreign Key
    CONSTRAINT [FK_Locations_Projects] FOREIGN KEY ([ProjectId]) REFERENCES [dbo].[Projects]([ProjectId]) ON DELETE CASCADE,
    -- Indexes
    INDEX [IX_ProjectId] ([ProjectId]),
    INDEX [IX_IsDeleted] ([IsDeleted])
);
-- ============================================================
-- Tubes Table
-- Stores sampling tube records with on/off times and notes
-- ============================================================
CREATE TABLE [dbo].[Tubes] (
    [TubeId] NVARCHAR(36) PRIMARY KEY DEFAULT NEWID(),
    [TubeType] NVARCHAR(100) NOT NULL,
    [TubeNumber] NVARCHAR(100) NOT NULL,
    [DateOn] NVARCHAR(20),
    -- ISO 8601 date format (YYYY-MM-DD)
    [TimeOn] NVARCHAR(20),
    -- Time format (HH:MM)
    [DateOff] NVARCHAR(20),
    [TimeOff] NVARCHAR(20),
    [OnNotes] NVARCHAR(MAX),
    [OffNotes] NVARCHAR(MAX),
    [TubeStatus] NVARCHAR(50),
    -- TimeOn, TimedOff, Completed, Missing, Damaged
    [MissingNotes] NVARCHAR(MAX),
    [ProjectId] NVARCHAR(36) NOT NULL,
    [BatchName] NVARCHAR(255),
    -- Denormalized for easier access
    [LocationName] NVARCHAR(255),
    -- Denormalized for easier access
    [IsSynced] BIT DEFAULT 0,
    [IsEdited] BIT DEFAULT 0,
    [IsDeleted] BIT DEFAULT 0,
    [CreatedAt] DATETIME NOT NULL DEFAULT GETUTCDATE(),
    [UpdatedAt] DATETIME NOT NULL DEFAULT GETUTCDATE(),
    -- Indexes
    INDEX [IX_ProjectId] ([ProjectId]),
    INDEX [IX_TubeNumber_ProjectId] ([TubeNumber], [ProjectId]),
    INDEX [IX_TubeStatus] ([TubeStatus]),
    INDEX [IX_IsDeleted] ([IsDeleted]),
    INDEX [IX_IsSynced] ([IsSynced])
);
-- ============================================================
-- Create Stored Procedures for Common Operations
-- ============================================================
-- Procedure to get user profile with statistics
CREATE PROCEDURE sp_GetUserDashboard @UserId INT AS BEGIN
SELECT @UserId as UserId,
    (
        SELECT COUNT(*)
        FROM [dbo].[Projects]
        WHERE [UserId] = @UserId
            AND [IsDeleted] = 0
    ) as ProjectCount,
    (
        SELECT COUNT(*)
        FROM [dbo].[Batches]
        WHERE [ProjectId] IN (
                SELECT [ProjectId]
                FROM [dbo].[Projects]
                WHERE [UserId] = @UserId
            )
            AND [IsDeleted] = 0
    ) as BatchCount,
    (
        SELECT COUNT(*)
        FROM [dbo].[Tubes]
        WHERE [ProjectId] IN (
                SELECT [ProjectId]
                FROM [dbo].[Projects]
                WHERE [UserId] = @UserId
            )
            AND [IsDeleted] = 0
    ) as TubeCount
END;
-- Procedure to get missing tubes for a project
CREATE PROCEDURE sp_GetMissingTubes @ProjectId NVARCHAR(36) AS BEGIN
SELECT [TubeId],
    [TubeNumber],
    [DateOn],
    [LocationName],
    [MissingNotes],
    [CreatedAt]
FROM [dbo].[Tubes]
WHERE [ProjectId] = @ProjectId
    AND [TubeStatus] = 'Missing'
    AND [IsDeleted] = 0
ORDER BY [CreatedAt] DESC
END;
-- Procedure to get unsynced data for offline sync
CREATE PROCEDURE sp_GetUnsyncedData @ProjectId NVARCHAR(36) AS BEGIN -- Unsynced Projects
SELECT 'Project' as EntityType,
    [ProjectId] as EntityId,
    [IsDeleted]
FROM [dbo].[Projects]
WHERE [IsSynced] = 0
    AND [ProjectId] = @ProjectId
UNION ALL
-- Unsynced Batches
SELECT 'Batch',
    [BatchId],
    [IsDeleted]
FROM [dbo].[Batches]
WHERE [IsSynced] = 0
    AND [ProjectId] = @ProjectId
UNION ALL
-- Unsynced Locations
SELECT 'Location',
    [LocationId],
    [IsDeleted]
FROM [dbo].[Locations]
WHERE [IsSynced] = 0
    AND [ProjectId] = @ProjectId
UNION ALL
-- Unsynced Tubes
SELECT 'Tube',
    [TubeId],
    [IsDeleted]
FROM [dbo].[Tubes]
WHERE [IsSynced] = 0
    AND [ProjectId] = @ProjectId
END;
-- ============================================================
-- Create Views for Common Queries
-- ============================================================
-- View to get projects with user details
CREATE VIEW vw_ProjectsWithUsers AS
SELECT p.[ProjectId],
    p.[ProjectName],
    p.[ContactName],
    p.[EmailForReports],
    p.[EmailForQueries],
    p.[CreatedAt],
    p.[UpdatedAt],
    p.[IsSynced],
    u.[UserEmail],
    u.[FirstName],
    u.[LastName],
    u.[DisplayName]
FROM [dbo].[Projects] p
    INNER JOIN [dbo].[Users] u ON p.[UserId] = u.[Id]
WHERE p.[IsDeleted] = 0;
-- View to get project statistics
CREATE VIEW vw_ProjectStatistics AS
SELECT p.[ProjectId],
    p.[ProjectName],
    COUNT(DISTINCT b.[BatchId]) as BatchCount,
    COUNT(DISTINCT l.[LocationId]) as LocationCount,
    COUNT(DISTINCT t.[TubeId]) as TubeCount,
    COUNT(
        DISTINCT CASE
            WHEN t.[TubeStatus] = 'Missing' THEN t.[TubeId]
        END
    ) as MissingTubeCount
FROM [dbo].[Projects] p
    LEFT JOIN [dbo].[Batches] b ON p.[ProjectId] = b.[ProjectId]
    AND b.[IsDeleted] = 0
    LEFT JOIN [dbo].[Locations] l ON p.[ProjectId] = l.[ProjectId]
    AND l.[IsDeleted] = 0
    LEFT JOIN [dbo].[Tubes] t ON p.[ProjectId] = t.[ProjectId]
    AND t.[IsDeleted] = 0
WHERE p.[IsDeleted] = 0
GROUP BY p.[ProjectId],
    p.[ProjectName];
-- ============================================================
-- Sample Data (Optional - for testing)
-- ============================================================
-- Uncomment to insert sample data
/*
 -- Insert sample user
 INSERT INTO [dbo].[Users] ([UserLogin], [UserEmail], [PasswordHash], [FirstName], [LastName], [DisplayName], [UserNicename])
 VALUES ('testuser', 'test@example.com', 'hashed_password', 'Test', 'User', 'Test User', 'testuser');
 
 -- Insert sample project
 INSERT INTO [dbo].[Projects] ([UserId], [ProjectName], [ContactName], [EmailForReports], [EmailForQueries], [ProjectAccessId])
 VALUES (1, 'Site A Monitoring', 'John Doe', 'reports@example.com', 'queries@example.com', NEWID());
 
 -- Insert sample batch
 INSERT INTO [dbo].[Batches] ([ProjectId], [BatchName], [SorNumber], [JobNumber])
 SELECT [ProjectId], 'Batch 1', 'SOR-001', 'JOB-001'
 FROM [dbo].[Projects];
 
 -- Insert sample location
 INSERT INTO [dbo].[Locations] ([ProjectId], [LocationName], [Status])
 SELECT [ProjectId], 'Location A', 1
 FROM [dbo].[Projects];
 
 -- Insert sample tube
 INSERT INTO [dbo].[Tubes] ([TubeId], [TubeType], [TubeNumber], [DateOn], [TimeOn], [TubeStatus], [ProjectId], [BatchName], [LocationName])
 VALUES (NEWID(), 'Type A', '001-A', '2026-03-06', '09:00', 'TimeOn', (SELECT TOP 1 [ProjectId] FROM [dbo].[Projects]), 'Batch 1', 'Location A');
 */
-- ============================================================
-- End of Database Schema Script
-- ============================================================