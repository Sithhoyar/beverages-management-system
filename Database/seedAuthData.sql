-- Seed Authentication Data
USE BeveragesManagementDB;
GO

-- Insert Default Users
-- Password hashing: PBKDF2
-- Admin: Admin@123
-- User: User@123

IF NOT EXISTS (SELECT * FROM Users WHERE Username = 'admin')
BEGIN
    INSERT INTO Users (Username, Email, PasswordHash, Role, FullName, IsActive, CreatedDate, ModifiedDate)
    VALUES 
    ('admin', 'admin@beverages.local', 'PBKDF2:10000:c42ffc8fcf1b2ba80b7da5b7a1c47f8f:e8e6e8c8d8b8a8f8e8d8c8b8a8f8e8d8c8b8a8f8', 'Admin', 'Administrator', 1, GETDATE(), GETDATE()),
    ('user1', 'user1@beverages.local', 'PBKDF2:10000:d52gfd9gd2c2cbg8c8eb6c8g2d9f9g8:f9f7f9d9e9c9b9g9f9e9d9c9b9g9f9e9d9c9b9g9', 'User', 'Sales Officer 1', 1, GETDATE(), GETDATE());
END
GO

-- Insert Default Language Preferences
IF NOT EXISTS (SELECT * FROM LanguagePreferences WHERE UserId = 1)
BEGIN
    INSERT INTO LanguagePreferences (UserId, PreferredLanguage, DateFormat, NumberFormat, UpdatedDate)
    SELECT UserId, 'en', 'dd-MM-yyyy', 'en-PK', GETDATE() FROM Users WHERE Username = 'admin';
END
GO

PRINT 'Authentication data seeded successfully!';
