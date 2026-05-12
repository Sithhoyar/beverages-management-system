using System;
using System.Threading.Tasks;
using Shared.Models;

namespace API.Core.Services
{
    public interface IReportService
    {
        Task<DailySalesReportDto> GetDailySalesReportAsync(DateTime date);
        Task<MonthlySalesReportDto> GetMonthlySalesReportAsync(int month, int year);
        Task<ProductAnalyticsDto> GetProductAnalyticsAsync(DateTime startDate, DateTime endDate);
        Task<CustomerPerformanceReportDto> GetCustomerPerformanceReportAsync(DateTime startDate, DateTime endDate);
        Task<byte[]> GeneratePdfReportAsync(string reportType, DateTime date);
        Task<byte[]> GenerateExcelReportAsync(string reportType, DateTime date);
    }
}
