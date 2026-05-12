using System;
using System.Collections.Generic;
using System.Threading.Tasks;
using Shared.Models;

namespace API.Core.Services
{
    public interface IOrderService
    {
        Task<List<OrderDto>> GetAllOrdersAsync();
        Task<OrderDto> GetOrderByIdAsync(int id);
        Task<int> CreateOrderAsync(CreateOrderDto createOrder);
        Task UpdateOrderAsync(int id, UpdateOrderDto updateOrder);
        Task DeleteOrderAsync(int id);
        Task<List<OrderDto>> GetOrdersByCustomerAsync(int customerId);
        Task ChangeOrderStatusAsync(int id, string newStatus);
    }
}
