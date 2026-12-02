-- ============================================================================
-- Plant Care Management System - Complete SQL Server Database Script
-- Compatible with SQL Server LocalDB (MSSQLLocalDB) & SQL Server 2016+
-- ============================================================================
-- NOTE FOR SSMS / STANDALONE SQL SERVER:
-- If creating a brand-new server database, uncomment the 3 lines below:
-- IF DB_ID('PlantCareDB') IS NULL CREATE DATABASE PlantCareDB;
-- GO
-- USE PlantCareDB;
-- GO

-- ============================================================================
-- 1. TABLES, PRIMARY KEYS, CONSTRAINTS & FOREIGN KEYS
-- ============================================================================

IF OBJECT_ID('dbo.Admins', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Admins (
        AdminId   INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        Username  NVARCHAR(100) NOT NULL UNIQUE,
        Password  NVARCHAR(100) NOT NULL,
        FullName  NVARCHAR(100) NOT NULL,
        Email     NVARCHAR(150) NULL,
        CreatedAt DATETIME NOT NULL CONSTRAINT DF_Admins_CreatedAt DEFAULT (GETDATE())
    );
END
GO

IF OBJECT_ID('dbo.Users', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Users (
        UserId            INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        FullName          NVARCHAR(100) NOT NULL,
        Email             NVARCHAR(150) NOT NULL UNIQUE,
        Mobile            NVARCHAR(30)  NOT NULL,
        Password          NVARCHAR(100) NOT NULL,
        Location          NVARCHAR(150) NULL CONSTRAINT DF_Users_Location DEFAULT ('Rajkot, Gujarat, India'),
        Role              NVARCHAR(50)  NOT NULL CONSTRAINT DF_Users_Role DEFAULT ('User'),
        Organization      NVARCHAR(100) NULL CONSTRAINT DF_Users_Org DEFAULT (''),
        Status            NVARCHAR(30)  NOT NULL CONSTRAINT DF_Users_Status DEFAULT ('Active'),
        NotifyWaterAlerts BIT           NOT NULL CONSTRAINT DF_Users_NotifyWater DEFAULT (1),
        NotifyEmailAlerts BIT           NOT NULL CONSTRAINT DF_Users_NotifyEmail DEFAULT (1),
        NotifyCareTips    BIT           NOT NULL CONSTRAINT DF_Users_NotifyTips DEFAULT (1),
        CreatedAt         DATETIME      NOT NULL CONSTRAINT DF_Users_CreatedAt DEFAULT (GETDATE()),
        CONSTRAINT CK_Users_Status CHECK (Status IN ('Active', 'Pending', 'Suspended', 'Inactive'))
    );
END
GO

IF OBJECT_ID('dbo.Categories', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Categories (
        CategoryId   INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        CategoryName NVARCHAR(100) NOT NULL UNIQUE,
        Description  NVARCHAR(300) NULL,
        ListedBreeds INT NOT NULL CONSTRAINT DF_Categories_ListedBreeds DEFAULT (0)
    );
END
GO

IF OBJECT_ID('dbo.SystemPlants', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.SystemPlants (
        SystemPlantId    INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        CommonName       NVARCHAR(100) NOT NULL,
        BotanicalName    NVARCHAR(150) NULL,
        Category         NVARCHAR(50)  NOT NULL,
        WateringSchedule NVARCHAR(50)  NOT NULL,
        SunlightNeeds    NVARCHAR(50)  NULL CONSTRAINT DF_SystemPlants_Sunlight DEFAULT ('Indirect Light'),
        OptimalTemp      NVARCHAR(100) NULL CONSTRAINT DF_SystemPlants_Temp DEFAULT ('18°C - 27°C'),
        ImagePath        NVARCHAR(250) NULL CONSTRAINT DF_SystemPlants_Image DEFAULT ('image/Money_Plant.png'),
        Description      NVARCHAR(500) NULL,
        IsPetFriendly    BIT           NOT NULL CONSTRAINT DF_SystemPlants_PetFriendly DEFAULT (0),
        IsAirPurifying   BIT           NOT NULL CONSTRAINT DF_SystemPlants_AirPurifying DEFAULT (1),
        CareDifficulty   NVARCHAR(30)  NOT NULL CONSTRAINT DF_SystemPlants_Difficulty DEFAULT ('Easy'),
        CreatedAt        DATETIME      NOT NULL CONSTRAINT DF_SystemPlants_CreatedAt DEFAULT (GETDATE())
    );
END
GO

IF OBJECT_ID('dbo.UserPlants', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.UserPlants (
        PlantId            INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        UserId             INT           NOT NULL,
        PlantName          NVARCHAR(100) NOT NULL,
        BotanicalName      NVARCHAR(150) NULL,
        Category           NVARCHAR(50)  NOT NULL,
        WateringDays       INT           NOT NULL CONSTRAINT DF_UserPlants_Watering DEFAULT (3),
        SunlightNeeds      NVARCHAR(50)  NOT NULL CONSTRAINT DF_UserPlants_Sunlight DEFAULT ('Indirect'),
        ImagePath          NVARCHAR(250) NULL CONSTRAINT DF_UserPlants_Image DEFAULT ('image/Money_Plant.png'),
        Description        NVARCHAR(500) NULL,
        HealthStatus       NVARCHAR(30)  NOT NULL CONSTRAINT DF_UserPlants_Health DEFAULT ('Healthy'),
        FertilizerSchedule NVARCHAR(80)  NOT NULL CONSTRAINT DF_UserPlants_Fertilizer DEFAULT ('Once a Month'),
        OptimalTemp        NVARCHAR(60)  NOT NULL CONSTRAINT DF_UserPlants_Temp DEFAULT ('18°C - 24°C'),
        LastWateredDate    DATE          NULL,
        AddedDate          DATETIME      NOT NULL CONSTRAINT DF_UserPlants_Added DEFAULT (GETDATE()),
        CONSTRAINT FK_UserPlants_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId) ON DELETE CASCADE,
        CONSTRAINT CK_UserPlants_WateringDays CHECK (WateringDays > 0)
    );
END
GO

IF OBJECT_ID('dbo.Reminders', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Reminders (
        ReminderId   INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        UserId       INT           NOT NULL,
        PlantId      INT           NULL,
        Title        NVARCHAR(150) NOT NULL,
        TaskType     NVARCHAR(50)  NOT NULL CONSTRAINT DF_Reminders_TaskType DEFAULT ('Water'),
        ReminderDate DATE          NOT NULL CONSTRAINT DF_Reminders_Date DEFAULT (CAST(GETDATE() AS DATE)),
        ReminderTime NVARCHAR(20)  NOT NULL CONSTRAINT DF_Reminders_Time DEFAULT ('09:00 AM'),
        IsCompleted  BIT           NOT NULL CONSTRAINT DF_Reminders_Completed DEFAULT (0),
        CompletedAt  NVARCHAR(20)  NULL,
        CONSTRAINT FK_Reminders_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId) ON DELETE CASCADE,
        CONSTRAINT FK_Reminders_UserPlants FOREIGN KEY (PlantId) REFERENCES dbo.UserPlants(PlantId) ON DELETE NO ACTION
    );
END
GO

IF OBJECT_ID('dbo.Notifications', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Notifications (
        NotificationId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        UserId         INT           NOT NULL,
        Title          NVARCHAR(150) NOT NULL,
        Description    NVARCHAR(400) NOT NULL,
        NotifType      NVARCHAR(30)  NOT NULL CONSTRAINT DF_Notifications_Type DEFAULT ('Info'),
        IsRead         BIT           NOT NULL CONSTRAINT DF_Notifications_IsRead DEFAULT (0),
        CreatedAt      DATETIME      NOT NULL CONSTRAINT DF_Notifications_CreatedAt DEFAULT (GETDATE()),
        CONSTRAINT FK_Notifications_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId) ON DELETE CASCADE
    );
END
GO

IF OBJECT_ID('dbo.CareTips', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.CareTips (
        TipId         INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        Title         NVARCHAR(120)  NOT NULL,
        Summary       NVARCHAR(400)  NOT NULL,
        DetailedGuide NVARCHAR(1500) NULL,
        Category      NVARCHAR(50)   NOT NULL CONSTRAINT DF_CareTips_Category DEFAULT ('General'),
        IconType      NVARCHAR(40)   NOT NULL CONSTRAINT DF_CareTips_Icon DEFAULT ('Water'),
        CreatedAt     DATETIME       NOT NULL CONSTRAINT DF_CareTips_CreatedAt DEFAULT (GETDATE())
    );
END
GO

IF OBJECT_ID('dbo.ContactMessages', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.ContactMessages (
        MessageId   INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        SenderName  NVARCHAR(100)  NOT NULL,
        SenderEmail NVARCHAR(150)  NOT NULL,
        Subject     NVARCHAR(150)  NULL,
        MessageText NVARCHAR(1000) NOT NULL,
        IsRead      BIT            NOT NULL CONSTRAINT DF_ContactMessages_IsRead DEFAULT (0),
        SentAt      DATETIME       NOT NULL CONSTRAINT DF_ContactMessages_SentAt DEFAULT (GETDATE())
    );
END
GO

IF OBJECT_ID('dbo.SystemSettings', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.SystemSettings (
        SettingKey   NVARCHAR(50)  NOT NULL PRIMARY KEY,
        SettingValue NVARCHAR(250) NOT NULL
    );
END
GO

-- ============================================================================
-- 2. SEED DATA (IDEMPOTENT)
-- ============================================================================

IF NOT EXISTS (SELECT 1 FROM dbo.Admins WHERE Username = 'admin')
BEGIN
    INSERT INTO dbo.Admins (Username, Password, FullName, Email)
    VALUES ('admin', 'admin123', 'Dhruv Sangani', 'admin@plantcare.com');
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Users WHERE Email = 'manav@gmail.com')
BEGIN
    INSERT INTO dbo.Users (FullName, Email, Mobile, Password, Location, Role, Organization, Status)
    VALUES ('Manav', 'manav@gmail.com', '2569396389', '123456', 'Rajkot, Gujarat, India', 'User', 'Greenhouse Club', 'Active');
END
IF NOT EXISTS (SELECT 1 FROM dbo.Users WHERE Email = 'kansagramanav028@gmail.com')
BEGIN
    INSERT INTO dbo.Users (FullName, Email, Mobile, Password, Location, Role, Organization, Status)
    VALUES ('Manav Patel', 'kansagramanav028@gmail.com', '8780332409', '123456789', 'Rajkot, Gujarat, India', 'User', 'Home Garden', 'Active');
END
IF NOT EXISTS (SELECT 1 FROM dbo.Users WHERE Email = 'tejas@gmail.com')
BEGIN
    INSERT INTO dbo.Users (FullName, Email, Mobile, Password, Location, Role, Organization, Status)
    VALUES ('Tejas', 'tejas@gmail.com', '9106777184', '123456', 'Rajkot, Gujarat, India', 'User', 'Urban Planters', 'Active');
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Categories)
BEGIN
    INSERT INTO dbo.Categories (CategoryName, Description, ListedBreeds) VALUES
    ('Indoor Plants', 'Plants grown indoors, requiring moderate or filtered light.', 45),
    ('Succulents & Cacti', 'Fleshy, water-storing plants needing bright light levels.', 32),
    ('Outdoor Shrubbery', 'Flowering or decorative outdoor garden plants.', 18),
    ('Hanging Plants', 'Trailing and hanging plants ideal for baskets and shelves.', 15),
    ('Flowering Species', 'Vibrant indoor and patio plants cultivated for seasonal blooms.', 12);
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.SystemPlants)
BEGIN
    INSERT INTO dbo.SystemPlants (CommonName, BotanicalName, Category, WateringSchedule, SunlightNeeds, OptimalTemp, ImagePath, Description, IsPetFriendly, IsAirPurifying, CareDifficulty) VALUES
    ('Boston Fern', 'Nephrolepis exaltata', 'Indoor', 'TwiceWeek', 'Indirect Light', '18°C - 24°C', 'image/Spider_Plant.jpeg', 'Popular indoor houseplant known for its arching, lacy green fronds and humidity preference.', 1, 1, 'Moderate'),
    ('Snake Plant', 'Sansevieria trifasciata', 'Indoor', 'Biweekly', 'Low Light', '15°C - 29°C', 'image/Snake_Plant.jpeg', 'Hardy air-purifying plant that thrives in low light and needs minimal watering.', 0, 1, 'Easy'),
    ('Aloe Vera', 'Aloe barbadensis', 'Succulents', 'Weekly', 'Direct Sunlight', '18°C - 27°C', 'image/Aloe_Vera.jpeg', 'Medicinal succulent with thick, gel-filled leaves that loves bright sunlight.', 0, 1, 'Easy'),
    ('Money Plant', 'Epipremnum aureum', 'Indoor', 'TwiceWeek', 'Indirect Light', '18°C - 26°C', 'image/Money_Plant.png', 'Easy-to-grow trailing vine believed to bring prosperity and clean indoor air.', 0, 1, 'Easy'),
    ('Bamboo Plant', 'Dracaena sanderiana', 'Indoor', 'TwiceWeek', 'Indirect Light', '18°C - 30°C', 'image/Bamboo_Plant.jpeg', 'Lucky bamboo that grows well in water or moist soil under filtered light.', 0, 1, 'Easy'),
    ('Golden Pothos', 'Epipremnum aureum', 'Hanging', 'Weekly', 'Indirect Light', '17°C - 26°C', 'image/Pothos.png', 'Vibrant heart-shaped green and yellow leaves, ideal for hanging baskets.', 0, 1, 'Easy'),
    ('Zebra Cactus', 'Haworthiopsis fasciata', 'Succulents', 'Biweekly', 'Direct Sunlight', '18°C - 26°C', 'image/Zebra_Cactus.jpeg', 'Compact striped succulent perfect for sunny desks and windowsills.', 1, 0, 'Easy'),
    ('Peace Lily', 'Spathiphyllum wallisii', 'Flowering', 'TwiceWeek', 'Low Light', '18°C - 25°C', 'image/Peace_Lily.jpeg', 'Elegant white blooms and glossy dark leaves; signals thirst by drooping slightly.', 0, 1, 'Easy'),
    ('Areca Palm', 'Dypsis lutescens', 'Indoor', 'TwiceWeek', 'Indirect Light', '18°C - 27°C', 'image/Areca_Palm.jpeg', 'Feathery tropical palm that acts as a natural humidifier for living rooms.', 1, 1, 'Moderate'),
    ('Fiddle Leaf Fig', 'Ficus lyrata', 'Indoor', 'Weekly', 'Bright Light', '18°C - 24°C', 'image/Fiddle_Leaf_Fig.jpeg', 'Statement indoor tree with large violin-shaped leaves.', 0, 1, 'Moderate'),
    ('Rubber Plant', 'Ficus elastica', 'Indoor', 'Weekly', 'Indirect Light', '16°C - 26°C', 'image/Rubber_Plant.jpeg', 'Bold, glossy burgundy-green foliage that is easy to maintain.', 0, 1, 'Easy'),
    ('Spider Plant', 'Chlorophytum comosum', 'Hanging', 'TwiceWeek', 'Indirect Light', '16°C - 25°C', 'image/Spider_Plant.jpeg', 'Fast-growing hanging plant that produces cute baby spiderettes.', 1, 1, 'Easy');
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.CareTips)
BEGIN
    INSERT INTO dbo.CareTips (Title, Summary, DetailedGuide, Category, IconType) VALUES
    ('Watering Guides', 'Learn the water requirements for different varieties of indoor plants. Always test the topsoil moisture before re-watering.', 'Insert your finger 1 to 2 inches into the potting mix before watering. Water thoroughly until excess drains out of the bottom holes, and empty saucers after 15 minutes to prevent root rot.', 'Watering', 'Water'),
    ('Sunlight and Position', 'Optimize light placement (Direct vs. Indirect). Avoid putting ferns in direct afternoon heat to prevent scorch marks.', 'Bright indirect light fits most tropical houseplants near east- or north-facing windows. Rotate pots by a quarter turn every week so stems grow evenly instead of leaning.', 'Light', 'Sun'),
    ('Seasonal Care Guidelines', 'Plants require less hydration in winter months. Boost your indoor humidity levels to combat home heater dryness.', 'During cooler months plant growth slows down, so reduce watering frequency by 30-50% and pause heavy fertilizing until spring. Group tropical plants together or use a pebble tray for humidity.', 'Seasonal', 'Cloud'),
    ('Soil & Repotting Tips', 'Signs that your plant has become rootbound and step-by-step tutorial to repot safely without transplant shock.', 'Look for roots emerging from drainage holes or water running straight through the pot. Choose a pot only 1-2 inches wider in diameter with fresh, well-aerated potting mix.', 'Soil', 'Repot'),
    ('Fertilizer Essentials', 'Uncover the N-P-K balances for leafy growth vs flowering plants. Feed during active growing spring/summer cycles.', 'Use a balanced liquid fertilizer diluted to half strength every 3-4 weeks during spring and summer. Always water the soil lightly before applying liquid nutrients.', 'Nutrition', 'Leaf'),
    ('Pest Control Basics', 'Spotting spider mites and fungus gnats. Treat leaves with natural Neem Oil solutions to prevent widespread infestations.', 'Inspect undersides of leaves weekly for webbing, sticky residue, or tiny specs. Wipe leaves with a damp cloth and mist with diluted cold-pressed neem oil solution if pests appear.', 'Protection', 'Pest');
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.SystemSettings)
BEGIN
    INSERT INTO dbo.SystemSettings (SettingKey, SettingValue) VALUES
    ('AppName', 'Plant Care Portal'),
    ('Language', 'en'),
    ('MaintenanceMode', 'False'),
    ('RegistrationOpen', 'True'),
    ('SupportEmail', 'support@plantcare.org'),
    ('Timezone', 'IST'),
    ('WaterAlerts', 'True'),
    ('WeatherTips', 'True');
END
GO

-- Sample UserPlants, Reminders, Notifications & ContactMessages if empty
DECLARE @u1 INT = (SELECT TOP 1 UserId FROM dbo.Users WHERE Email = 'manav@gmail.com');
DECLARE @u2 INT = (SELECT TOP 1 UserId FROM dbo.Users WHERE Email = 'kansagramanav028@gmail.com');
DECLARE @u3 INT = (SELECT TOP 1 UserId FROM dbo.Users WHERE Email = 'tejas@gmail.com');

IF @u1 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM dbo.UserPlants WHERE UserId = @u1)
BEGIN
    INSERT INTO dbo.UserPlants (UserId, PlantName, BotanicalName, Category, WateringDays, SunlightNeeds, ImagePath, Description, HealthStatus, FertilizerSchedule, OptimalTemp, LastWateredDate)
    VALUES
    (@u1, 'Snake Plant', 'Sansevieria trifasciata', 'Indoor', 14, 'Low', 'image/Snake_Plant.jpeg', 'Hardy bedroom air-purifying plant thriving in low light.', 'Healthy', 'Every 2 Months', '15°C - 29°C', DATEADD(DAY, -4, CAST(GETDATE() AS DATE))),
    (@u1, 'Money Plant', 'Epipremnum aureum', 'Indoor', 3, 'Indirect', 'image/Money_Plant.png', 'Vibrant trailing vine on the living room shelf.', 'Healthy', 'Once a Month', '18°C - 26°C', DATEADD(DAY, -2, CAST(GETDATE() AS DATE))),
    (@u1, 'Aloe Vera', 'Aloe barbadensis', 'Succulent', 7, 'Direct', 'image/Aloe_Vera.jpeg', 'Sunny windowsill medicinal succulent.', 'Needs Water', 'Once in Spring', '18°C - 27°C', DATEADD(DAY, -7, CAST(GETDATE() AS DATE)));
END

IF @u2 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM dbo.UserPlants WHERE UserId = @u2)
BEGIN
    INSERT INTO dbo.UserPlants (UserId, PlantName, BotanicalName, Category, WateringDays, SunlightNeeds, ImagePath, Description, HealthStatus, FertilizerSchedule, OptimalTemp, LastWateredDate)
    VALUES
    (@u2, 'Peace Lily', 'Spathiphyllum wallisii', 'Indoor', 3, 'Low', 'image/Peace_Lily.jpeg', 'Glossy green foliage with elegant white blooms.', 'Healthy', 'Once a Month', '18°C - 25°C', DATEADD(DAY, -1, CAST(GETDATE() AS DATE))),
    (@u2, 'Golden Pothos', 'Epipremnum aureum', 'Hanging', 7, 'Indirect', 'image/Pothos.png', 'Trailing pothos basket near the balcony window.', 'Healthy', 'Once a Month', '17°C - 26°C', DATEADD(DAY, -3, CAST(GETDATE() AS DATE)));
END

IF @u3 IS NOT NULL AND NOT EXISTS (SELECT 1 FROM dbo.UserPlants WHERE UserId = @u3)
BEGIN
    INSERT INTO dbo.UserPlants (UserId, PlantName, BotanicalName, Category, WateringDays, SunlightNeeds, ImagePath, Description, HealthStatus, FertilizerSchedule, OptimalTemp, LastWateredDate)
    VALUES
    (@u3, 'Areca Palm', 'Dypsis lutescens', 'Outdoor', 3, 'Indirect', 'image/Areca_Palm.jpeg', 'Bright patio palm kept misted every few days.', 'Healthy', 'Once a Month', '18°C - 27°C', DATEADD(DAY, -2, CAST(GETDATE() AS DATE)));
END
GO

DECLARE @manavId INT = (SELECT TOP 1 UserId FROM dbo.Users WHERE Email = 'manav@gmail.com');
DECLARE @manavPlant1 INT = (SELECT TOP 1 PlantId FROM dbo.UserPlants WHERE UserId = @manavId AND PlantName = 'Snake Plant');
DECLARE @manavPlant2 INT = (SELECT TOP 1 PlantId FROM dbo.UserPlants WHERE UserId = @manavId AND PlantName = 'Money Plant');

IF @manavId IS NOT NULL AND NOT EXISTS (SELECT 1 FROM dbo.Reminders WHERE UserId = @manavId)
BEGIN
    INSERT INTO dbo.Reminders (UserId, PlantId, Title, TaskType, ReminderDate, ReminderTime, IsCompleted, CompletedAt) VALUES
    (@manavId, @manavPlant2, 'Water Money Plant', 'Water', CAST(GETDATE() AS DATE), '09:00 AM', 0, NULL),
    (@manavId, @manavPlant1, 'Mist & Check Snake Plant', 'Prune', DATEADD(DAY, 1, CAST(GETDATE() AS DATE)), '05:30 PM', 0, NULL),
    (@manavId, @manavPlant2, 'Fertilize Money Plant', 'Fertilize', DATEADD(DAY, -1, CAST(GETDATE() AS DATE)), '08:30 AM', 1, '08:40 AM');
END

IF @manavId IS NOT NULL AND NOT EXISTS (SELECT 1 FROM dbo.Notifications WHERE UserId = @manavId)
BEGIN
    INSERT INTO dbo.Notifications (UserId, Title, Description, NotifType, IsRead) VALUES
    (@manavId, 'Welcome to Plant Care!', 'Your account is active. Keep track of watering schedules and care guides.', 'System', 0),
    (@manavId, 'Watering Reminder: Money Plant', 'Scheduled watering is due today at 09:00 AM.', 'Water', 0);
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.ContactMessages)
BEGIN
    INSERT INTO dbo.ContactMessages (SenderName, SenderEmail, Subject, MessageText, IsRead) VALUES
    ('Priya Shah', 'priya.shah@example.com', 'Indoor plant light suggestion', 'Hi team! Could you recommend low-light air-purifying plants for a study room?', 0);
END
GO
