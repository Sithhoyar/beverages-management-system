using System;
using System.Collections.Generic;

namespace Shared.Models
{
    public class DailySalesReportDto
    {
        public DateTime Date { get; set; }
        public int TotalOrders { get; set; }
        public decimal TotalRevenue { get; set; }
        public decimal TotalDiscount { get; set; }
        public decimal CashSales { get; set; }
        public decimal CreditSales { get; set; }
        public decimal PartialSales { get; set; }
        public int TotalItems { get; set; }
        public List<OrderDto> Orders { get; set; } = new();
    }

    public class MonthlySalesReportDto
    {
        public int Month { get; set; }
        public int Year { get; set; }
        public decimal TotalRevenue { get; set; }
        public int TotalOrders { get; set; }
        public decimal AverageOrderValue { get; set; }
        public Dictionary<string, decimal> DailySales { get; set; } = new();
        public Dictionary<string, int> ProductSales { get; set; } = new();
    }

    public class ProductAnalyticsDto
    {
        public DateTime StartDate { get; set; }
        public DateTime EndDate { get; set; }
        public List<ProductSalesDto> TopProducts { get; set; } = new();
        public List<ProductDto> LowStockProducts { get; set; } = new();
        public Dictionary<string, decimal> SalesByCategory { get; set; } = new();
    }

    public class ProductSalesDto
    {
        public int ProductId { get; set; }
        public string ProductName { get; set; }
        public int TotalQuantitySold { get; set; }
        public decimal TotalRevenue { get; set; }
    }

    public class CustomerPerformanceReportDto
    {
        public DateTime StartDate { get; set; }
        public DateTime EndDate { get; set; }
        public List<CustomerSalesDto> TopCustomers { get; set; } = new();
        public decimal TotalCustomerRevenue { get; set; }
        public int ActiveCustomers { get; set; }
    }

    public class CustomerSalesDto
    {
        public int CustomerId { get; set; }
        public string CustomerName { get; set; }
        public int OrderCount { get; set; }
        public decimal TotalSpent { get; set; }
        public decimal OutstandingBalance { get; set; }
    }
}
