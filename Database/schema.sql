-- Beverages Management System Database Schema
-- Developed by Abbasin Khan Bazai

USE master;
GO

IF EXISTS (SELECT * FROM sys.databases WHERE name = 'BeveragesManagementDB')
BEGIN
    ALTER DATABASE BeveragesManagementDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE BeveragesManagementDB;
END
GO

CREATE DATABASE BeveragesManagementDB;
GO

USE BeveragesManagementDB;
GO

-- =====================================================
-- 1. USERS TABLE (Authentication & Authorization)
-- =====================================================
CREATE TABLE Users (
    UserId INT PRIMARY KEY IDENTITY(1,1),
    Username NVARCHAR(100) UNIQUE NOT NULL,
    Email NVARCHAR(255) UNIQUE,
    PasswordHash NVARCHAR(MAX) NOT NULL,
    Role NVARCHAR(50) NOT NULL, -- 'Admin', 'User'
    FullName NVARCHAR(255) NOT NULL,
    IsActive BIT DEFAULT 1,
    LastLogin DATETIME,
    CreatedDate DATETIME DEFAULT GETDATE(),
    ModifiedDate DATETIME DEFAULT GETDATE()
);

-- =====================================================
-- 2. BRANCH/COUNTER TABLE (Multi-location support)
-- =====================================================
CREATE TABLE Branches (
    BranchId INT PRIMARY KEY IDENTITY(1,1),
    BranchName NVARCHAR(255) NOT NULL,
    Address NVARCHAR(MAX),
    Phone NVARCHAR(20),
    City NVARCHAR(100),
    Manager NVARCHAR(255),
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME DEFAULT GETDATE()
);

-- =====================================================
-- 3. CUSTOMERS TABLE
-- =====================================================
CREATE TABLE Customers (
    CustomerId INT PRIMARY KEY IDENTITY(1,1),
    CustomerName NVARCHAR(255) NOT NULL,
    Phone NVARCHAR(20),
    Email NVARCHAR(255),
    Address NVARCHAR(MAX),
    City NVARCHAR(100),
    CreditLimit DECIMAL(15,2) DEFAULT 0,
    OutstandingBalance DECIMAL(15,2) DEFAULT 0,
    BranchId INT FOREIGN KEY REFERENCES Branches(BranchId),
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME DEFAULT GETDATE(),
    ModifiedDate DATETIME DEFAULT GETDATE()
);

-- =====================================================
-- 4. PRODUCTS TABLE (Beverages)
-- =====================================================
CREATE TABLE Products (
    ProductId INT PRIMARY KEY IDENTITY(1,1),
    ProductName NVARCHAR(255) NOT NULL,
    SKU NVARCHAR(50) UNIQUE,
    Description NVARCHAR(MAX),
    Category NVARCHAR(100), -- 'Soft Drink', 'Juice', 'Water', 'Energy Drink', etc.
    UnitPrice DECIMAL(10,2) NOT NULL,
    QuantityInStock INT DEFAULT 0,
    ReorderLevel INT DEFAULT 50,
    UnitOfMeasure NVARCHAR(20) DEFAULT 'Bottle', -- 'Bottle', 'Can', 'Case', etc.
    ManufacturerCode NVARCHAR(50),
    ExpiryDate DATE,
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME DEFAULT GETDATE(),
    ModifiedDate DATETIME DEFAULT GETDATE()
);

-- =====================================================
-- 5. ORDERS TABLE (Main Order Header)
-- =====================================================
CREATE TABLE Orders (
    OrderId INT PRIMARY KEY IDENTITY(1,1),
    OrderNumber NVARCHAR(50) UNIQUE NOT NULL,
    OrderDate DATETIME NOT NULL,
    CustomerId INT FOREIGN KEY REFERENCES Customers(CustomerId),
    BranchId INT FOREIGN KEY REFERENCES Branches(BranchId),
    UserId INT FOREIGN KEY REFERENCES Users(UserId),
    OrderStatus NVARCHAR(50) DEFAULT 'Draft', -- 'Draft', 'Pending', 'Completed', 'Archived', 'Cancelled'
    TotalAmount DECIMAL(15,2) NOT NULL DEFAULT 0,
    DiscountAmount DECIMAL(15,2) DEFAULT 0,
    NetAmount DECIMAL(15,2) NOT NULL DEFAULT 0,
    PaymentMethod NVARCHAR(50), -- 'Cash', 'Credit', 'Partial'
    PaidAmount DECIMAL(15,2) DEFAULT 0,
    RemainingAmount DECIMAL(15,2) DEFAULT 0,
    Notes NVARCHAR(MAX),
    DeliveryDate DATE,
    CompletedDate DATETIME,
    CreatedDate DATETIME DEFAULT GETDATE(),
    ModifiedDate DATETIME DEFAULT GETDATE()
);

-- =====================================================
-- 6. ORDER DETAILS TABLE (Line Items)
-- =====================================================
CREATE TABLE OrderDetails (
    OrderDetailId INT PRIMARY KEY IDENTITY(1,1),
    OrderId INT FOREIGN KEY REFERENCES Orders(OrderId) ON DELETE CASCADE,
    ProductId INT FOREIGN KEY REFERENCES Products(ProductId),
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,
    LineTotal DECIMAL(15,2) NOT NULL,
    Notes NVARCHAR(MAX),
    CreatedDate DATETIME DEFAULT GETDATE()
);

-- =====================================================
-- 7. PAYMENTS TABLE (Payment Tracking)
-- =====================================================
CREATE TABLE Payments (
    PaymentId INT PRIMARY KEY IDENTITY(1,1),
    OrderId INT FOREIGN KEY REFERENCES Orders(OrderId),
    CustomerId INT FOREIGN KEY REFERENCES Customers(CustomerId),
    PaymentAmount DECIMAL(15,2) NOT NULL,
    PaymentMethod NVARCHAR(50), -- 'Cash', 'Check', 'Bank Transfer', 'Card'
    PaymentDate DATETIME NOT NULL,
    ReferenceNumber NVARCHAR(100),
    Notes NVARCHAR(MAX),
    ReceivedBy INT FOREIGN KEY REFERENCES Users(UserId),
    CreatedDate DATETIME DEFAULT GETDATE()
);

-- =====================================================
-- 8. INVENTORY ADJUSTMENTS
-- =====================================================
CREATE TABLE InventoryAdjustments (
    AdjustmentId INT PRIMARY KEY IDENTITY(1,1),
    ProductId INT FOREIGN KEY REFERENCES Products(ProductId),
    BranchId INT FOREIGN KEY REFERENCES Branches(BranchId),
    AdjustmentType NVARCHAR(50), -- 'Addition', 'Reduction', 'Damage', 'Expired'
    Quantity INT NOT NULL,
    Reason NVARCHAR(MAX),
    AdjustedBy INT FOREIGN KEY REFERENCES Users(UserId),
    AdjustmentDate DATETIME DEFAULT GETDATE()
);

-- =====================================================
-- 9. INVOICE TABLE (For printing/export)
-- =====================================================
CREATE TABLE Invoices (
    InvoiceId INT PRIMARY KEY IDENTITY(1,1),
    OrderId INT FOREIGN KEY REFERENCES Orders(OrderId),
    InvoiceNumber NVARCHAR(50) UNIQUE NOT NULL,
    InvoiceDate DATETIME NOT NULL,
    DueDate DATE,
    IssuedBy INT FOREIGN KEY REFERENCES Users(UserId),
    InvoiceStatus NVARCHAR(50) DEFAULT 'Generated', -- 'Generated', 'Sent', 'Paid', 'Overdue'
    CreatedDate DATETIME DEFAULT GETDATE()
);

-- =====================================================
-- 10. REPORTS/DAILY SUMMARY
-- =====================================================
CREATE TABLE DailySummary (
    SummaryId INT PRIMARY KEY IDENTITY(1,1),
    SummaryDate DATE NOT NULL,
    BranchId INT FOREIGN KEY REFERENCES Branches(BranchId),
    TotalOrders INT DEFAULT 0,
    TotalRevenue DECIMAL(15,2) DEFAULT 0,
    TotalDiscount DECIMAL(15,2) DEFAULT 0,
    CashSales DECIMAL(15,2) DEFAULT 0,
    CreditSales DECIMAL(15,2) DEFAULT 0,
    TotalPaymentsReceived DECIMAL(15,2) DEFAULT 0,
    CreatedDate DATETIME DEFAULT GETDATE()
);

-- =====================================================
-- 11. AUDIT LOG (For tracking changes)
-- =====================================================
CREATE TABLE AuditLog (
    LogId INT PRIMARY KEY IDENTITY(1,1),
    UserId INT FOREIGN KEY REFERENCES Users(UserId),
    Action NVARCHAR(100),
    TableName NVARCHAR(100),
    RecordId INT,
    OldValue NVARCHAR(MAX),
    NewValue NVARCHAR(MAX),
    LogDate DATETIME DEFAULT GETDATE()
);

-- =====================================================
-- 12. BACKUP/RESTORE HISTORY
-- =====================================================
CREATE TABLE BackupHistory (
    BackupId INT PRIMARY KEY IDENTITY(1,1),
    BackupName NVARCHAR(255) NOT NULL,
    BackupPath NVARCHAR(MAX),
    BackupType NVARCHAR(50), -- 'Full', 'Incremental'
    BackupSize BIGINT,
    BackupDate DATETIME DEFAULT GETDATE(),
    RestoredDate DATETIME,
    CreatedBy INT FOREIGN KEY REFERENCES Users(UserId)
);

-- =====================================================
-- 13. LANGUAGE PREFERENCES
-- =====================================================
CREATE TABLE LanguagePreferences (
    PreferenceId INT PRIMARY KEY IDENTITY(1,1),
    UserId INT FOREIGN KEY REFERENCES Users(UserId),
    PreferredLanguage NVARCHAR(10) DEFAULT 'en', -- 'en' or 'ur'
    DateFormat NVARCHAR(20) DEFAULT 'dd-MM-yyyy',
    NumberFormat NVARCHAR(50) DEFAULT 'en-PK',
    UpdatedDate DATETIME DEFAULT GETDATE()
);

-- =====================================================
-- INDEXES (For Performance)
-- =====================================================
CREATE INDEX idx_Orders_CustomerId ON Orders(CustomerId);
CREATE INDEX idx_Orders_BranchId ON Orders(BranchId);
CREATE INDEX idx_Orders_OrderDate ON Orders(OrderDate);
CREATE INDEX idx_Orders_OrderStatus ON Orders(OrderStatus);
CREATE INDEX idx_OrderDetails_OrderId ON OrderDetails(OrderId);
CREATE INDEX idx_OrderDetails_ProductId ON OrderDetails(ProductId);
CREATE INDEX idx_Customers_BranchId ON Customers(BranchId);
CREATE INDEX idx_Products_Category ON Products(Category);
CREATE INDEX idx_Payments_OrderId ON Payments(OrderId);
CREATE INDEX idx_DailySummary_Date ON DailySummary(SummaryDate);
CREATE INDEX idx_AuditLog_UserId ON AuditLog(UserId);
CREATE INDEX idx_AuditLog_LogDate ON AuditLog(LogDate);

-- =====================================================
-- SAMPLE DATA INITIALIZATION
-- =====================================================

INSERT INTO Branches (BranchName, Address, Phone, City, Manager, IsActive) VALUES
('Main Branch', 'Karachi HQ', '021-XXXXXXX', 'Karachi', 'Ahmed Khan', 1),
('Lahore Branch', 'Mall Road', '042-XXXXXXX', 'Lahore', 'Hassan Ali', 1),
('Islamabad Branch', 'F-7 Sector', '051-XXXXXXX', 'Islamabad', 'Fatima Khan', 1);

INSERT INTO Customers (CustomerName, Phone, Email, Address, City, BranchId, IsActive) VALUES
('ABC Restaurant', '021-XXXXXXX', 'abc@restaurant.pk', 'Defence, Karachi', 'Karachi', 1, 1),
('XYZ Hotel', '021-YYYYYYY', 'xyz@hotel.pk', 'Clifton, Karachi', 'Karachi', 1, 1),
('Local Store', '042-XXXXXXX', 'store@local.pk', 'Mall Road, Lahore', 'Lahore', 2, 1);

INSERT INTO Products (ProductName, SKU, Description, Category, UnitPrice, QuantityInStock, ReorderLevel, UnitOfMeasure) VALUES
('Coca Cola 330ml', 'COCACOLA-330', 'Soft Drink', 'Soft Drink', 80.00, 500, 100, 'Bottle'),
('Pepsi 250ml', 'PEPSI-250', 'Soft Drink', 'Soft Drink', 70.00, 400, 80, 'Bottle'),
('Sprite 300ml', 'SPRITE-300', 'Lemon Lime', 'Soft Drink', 75.00, 350, 80, 'Bottle'),
('Orange Juice 200ml', 'OJ-200', 'Fresh Orange', 'Juice', 120.00, 200, 50, 'Bottle'),
('Mineral Water 1.5L', 'MW-1.5L', 'Pure Water', 'Water', 100.00, 600, 150, 'Bottle'),
('Energy Drink 250ml', 'ENERGY-250', 'Power Boost', 'Energy Drink', 150.00, 150, 30, 'Can');

GO

PRINT 'Database schema created successfully!';
PRINT 'Developed by Abbasin Khan Bazai';
