using System;
using System.Collections.Generic;

namespace Shared.Models
{
    public class OrderDto
    {
        public int OrderId { get; set; }
        public string OrderNumber { get; set; }
        public DateTime OrderDate { get; set; }
        public int CustomerId { get; set; }
        public string CustomerName { get; set; }
        public int BranchId { get; set; }
        public decimal TotalAmount { get; set; }
        public decimal DiscountAmount { get; set; }
        public decimal NetAmount { get; set; }
        public string OrderStatus { get; set; }
        public string PaymentMethod { get; set; }
        public decimal PaidAmount { get; set; }
        public decimal RemainingAmount { get; set; }
        public DateTime? DeliveryDate { get; set; }
        public List<OrderDetailDto> OrderDetails { get; set; } = new();
    }

    public class OrderDetailDto
    {
        public int OrderDetailId { get; set; }
        public int ProductId { get; set; }
        public string ProductName { get; set; }
        public int Quantity { get; set; }
        public decimal UnitPrice { get; set; }
        public decimal LineTotal { get; set; }
    }

    public class CreateOrderDto
    {
        public int CustomerId { get; set; }
        public int BranchId { get; set; }
        public DateTime OrderDate { get; set; }
        public List<CreateOrderDetailDto> OrderDetails { get; set; }
        public decimal DiscountAmount { get; set; }
        public string PaymentMethod { get; set; }
        public string Notes { get; set; }
    }

    public class CreateOrderDetailDto
    {
        public int ProductId { get; set; }
        public int Quantity { get; set; }
    }

    public class UpdateOrderDto
    {
        public decimal DiscountAmount { get; set; }
        public string PaymentMethod { get; set; }
        public string Notes { get; set; }
        public List<CreateOrderDetailDto> OrderDetails { get; set; }
    }

    public class ChangeStatusDto
    {
        public string NewStatus { get; set; }
    }
}
