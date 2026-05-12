using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using System;
using System.Threading.Tasks;
using Shared.Models;
using API.Core.Services;

namespace API.Core.Controllers
{
    [Authorize]
    [ApiController]
    [Route("api/[controller]")]
    public class ReportsController : ControllerBase
    {
        private readonly IReportService _reportService;

        public ReportsController(IReportService reportService)
        {
            _reportService = reportService;
        }

        /// <summary>
        /// Get daily sales report
        /// </summary>
        [HttpGet("daily")]
        public async Task<ActionResult<DailySalesReportDto>> GetDailyReport([FromQuery] DateTime? date = null)
        {
            try
            {
                var reportDate = date ?? DateTime.Now.Date;
                var report = await _reportService.GetDailySalesReportAsync(reportDate);
                return Ok(report);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        /// <summary>
        /// Get monthly sales report
        /// </summary>
        [HttpGet("monthly")]
        public async Task<ActionResult<MonthlySalesReportDto>> GetMonthlyReport([FromQuery] int month, [FromQuery] int year)
        {
            try
            {
                var report = await _reportService.GetMonthlySalesReportAsync(month, year);
                return Ok(report);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        /// <summary>
        /// Get product analytics
        /// </summary>
        [HttpGet("products/analytics")]
        public async Task<ActionResult<ProductAnalyticsDto>> GetProductAnalytics([FromQuery] DateTime? startDate = null, [FromQuery] DateTime? endDate = null)
        {
            try
            {
                var start = startDate ?? DateTime.Now.AddMonths(-1).Date;
                var end = endDate ?? DateTime.Now.Date;
                var analytics = await _reportService.GetProductAnalyticsAsync(start, end);
                return Ok(analytics);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        /// <summary>
        /// Get customer performance report
        /// </summary>
        [HttpGet("customers/performance")]
        public async Task<ActionResult<CustomerPerformanceReportDto>> GetCustomerPerformance([FromQuery] DateTime? startDate = null, [FromQuery] DateTime? endDate = null)
        {
            try
            {
                var start = startDate ?? DateTime.Now.AddMonths(-1).Date;
                var end = endDate ?? DateTime.Now.Date;
                var report = await _reportService.GetCustomerPerformanceReportAsync(start, end);
                return Ok(report);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        /// <summary>
        /// Export report to PDF
        /// </summary>
        [HttpGet("export/pdf")]
        public async Task<ActionResult> ExportPdf([FromQuery] string reportType, [FromQuery] DateTime? date = null)
        {
            try
            {
                var pdf = await _reportService.GeneratePdfReportAsync(reportType, date ?? DateTime.Now.Date);
                return File(pdf, "application/pdf", $"Report_{date:yyyy-MM-dd}.pdf");
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        /// <summary>
        /// Export report to Excel
        /// </summary>
        [HttpGet("export/excel")]
        public async Task<ActionResult> ExportExcel([FromQuery] string reportType, [FromQuery] DateTime? date = null)
        {
            try
            {
                var excel = await _reportService.GenerateExcelReportAsync(reportType, date ?? DateTime.Now.Date);
                return File(excel, "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet", $"Report_{date:yyyy-MM-dd}.xlsx");
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }
    }
}
