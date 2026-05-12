# 🍷 Beverages Management System

**Developed by Abbasin Khan Bazai**

A professional, enterprise-grade order booking and beverage company management system with desktop and web applications.

## ✨ Features

### Core Functionality
- ✅ Order Booking System (Draft → Pending → Completed → Archived)
- ✅ Multi-branch/Counter support
- ✅ Customer Management
- ✅ Product Inventory Management
- ✅ Payment Processing (Cash, Credit, Partial)
- ✅ Role-Based Access Control (Admin/User)

### Data Management
- ✅ Excel Import Wizard (10k-100k records)
- ✅ Duplicate Detection
- ✅ Database Backup/Restore
- ✅ Batch Processing

### Reporting & Analytics
- ✅ Daily Sales Reports
- ✅ Monthly Summary
- ✅ Customer History
- ✅ Product Analytics
- ✅ Low Stock Alerts
- ✅ Export: PDF, Excel, Print
- ✅ Charts: Bar, Line Graphs

### Language Support
- ✅ English ↔ Urdu Toggle
- ✅ Full RTL Support
- ✅ Local Date/Number Formatting
- ✅ Zero UI Breaking

### UI/UX
- ✅ Modern Professional Design
- ✅ Material Design 3
- ✅ Card-Based Layout
- ✅ Responsive (Desktop & Web)
- ✅ Segoe UI / Roboto Fonts
- ✅ Blue/Teal Color Scheme

## 📋 Project Structure

```
beverages-management-system/
├── Desktop.WPF/                 # Windows Desktop Application
├── Web.Blazor/                  # Web Application
├── API.Core/                    # Shared Business Logic
├── Database/                    # SQL Server Scripts
├── Shared/                      # Shared Models & DTOs
├── Tools/                       # Import, Backup, Reports
└── Documentation/               # Setup & User Guides
```

## 🚀 Quick Start

### Desktop Application
1. Open `Desktop.WPF/BeveragesApp.sln`
2. Restore NuGet packages
3. Update database connection string
4. Run application

### Web Application
1. Open `Web.Blazor/BeveragesWeb.sln`
2. Restore NuGet packages
3. Configure `appsettings.json`
4. Run: `dotnet run`

### Database Setup
1. Open SQL Server Management Studio
2. Execute: `Database/schema.sql`
3. Execute: `Database/seedAuthData.sql`

## 💻 System Requirements

- Windows 10+ (Desktop)
- .NET 8.0 LTS
- SQL Server 2016+
- Modern Browser (Web)

## 🏗️ Technology Stack

| Layer | Technology |
|-------|------------|
| Desktop UI | WPF + MVVM |
| Web UI | Blazor Server |
| Backend | ASP.NET Core 8 |
| Database | SQL Server |
| Language | C# |
| Architecture | Clean/Layered |

## 🔐 Authentication

- Login/Logout
- Role-Based Access (Admin/User)
- Session Management
- Password Security (PBKDF2)
- JWT Tokens

## 📱 Responsive Design

- Desktop: Full-screen optimized
- Web: Mobile-friendly responsive
- Tablet: Adaptive layout

## 🌐 Localization

- **English**: Default
- **Urdu**: Full translation + RTL
- Date Format: dd-MM-yyyy (Configurable)
- Number Format: Pakistani Standard

## 📦 Deployment

### Desktop Installer
```bash
Run: Desktop.WPF/Installer/Setup.exe
```

### Web Deployment
```bash
dotnet publish -c Release
```

## 📚 Documentation

- [Setup Guide](Documentation/SETUP_GUIDE.md)
- [User Manual](Documentation/USER_MANUAL.md)
- [Developer Guide](Documentation/DEVELOPER_GUIDE.md)
- [API Documentation](Documentation/API_DOCS.md)
- [Authentication Guide](Documentation/AUTHENTICATION.md)
- [Deployment Guide](Documentation/FULL_DEPLOYMENT_GUIDE.md)

## 🔑 Default Credentials

```
Admin Account:
  Username: admin
  Password: Admin@123
  Role: Administrator

User Account:
  Username: user1
  Password: User@123
  Role: User
```

⚠️ **Change in production!**

## 👨‍💼 Developer

**Abbasin Khan Bazai**

---

**Version:** 1.0.0  
**Last Updated:** May 2026  
**License:** Proprietary
