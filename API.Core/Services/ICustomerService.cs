using System.Collections.Generic;
using System.Threading.Tasks;
using Shared.Models;

namespace API.Core.Services
{
    public interface ICustomerService
    {
        Task<List<CustomerDto>> GetAllCustomersAsync();
        Task<CustomerDto> GetCustomerByIdAsync(int id);
        Task<int> CreateCustomerAsync(CreateCustomerDto createCustomer);
        Task UpdateCustomerAsync(int id, UpdateCustomerDto updateCustomer);
        Task<List<CustomerDto>> SearchCustomersAsync(string keyword);
        Task<decimal> GetCustomerBalanceAsync(int id);
    }
}
