using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using System.Collections.Generic;
using System.Threading.Tasks;
using Shared.Models;
using API.Core.Services;

namespace API.Core.Controllers
{
    [Authorize]
    [ApiController]
    [Route("api/[controller]")]
    public class CustomersController : ControllerBase
    {
        private readonly ICustomerService _customerService;

        public CustomersController(ICustomerService customerService)
        {
            _customerService = customerService;
        }

        /// <summary>
        /// Get all customers
        /// </summary>
        [HttpGet]
        public async Task<ActionResult<List<CustomerDto>>> GetAllCustomers()
        {
            try
            {
                var customers = await _customerService.GetAllCustomersAsync();
                return Ok(customers);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        /// <summary>
        /// Get customer by ID
        /// </summary>
        [HttpGet("{id}")]
        public async Task<ActionResult<CustomerDto>> GetCustomerById(int id)
        {
            try
            {
                var customer = await _customerService.GetCustomerByIdAsync(id);
                if (customer == null)
                    return NotFound(new { message = "Customer not found" });
                return Ok(customer);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        /// <summary>
        /// Create new customer
        /// </summary>
        [HttpPost]
        public async Task<ActionResult<int>> CreateCustomer([FromBody] CreateCustomerDto createCustomer)
        {
            try
            {
                if (!ModelState.IsValid)
                    return BadRequest(ModelState);

                var customerId = await _customerService.CreateCustomerAsync(createCustomer);
                return CreatedAtAction(nameof(GetCustomerById), new { id = customerId }, customerId);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        /// <summary>
        /// Update customer
        /// </summary>
        [HttpPut("{id}")]
        public async Task<ActionResult> UpdateCustomer(int id, [FromBody] UpdateCustomerDto updateCustomer)
        {
            try
            {
                await _customerService.UpdateCustomerAsync(id, updateCustomer);
                return Ok(new { message = "Customer updated successfully" });
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        /// <summary>
        /// Search customers
        /// </summary>
        [HttpGet("search/{keyword}")]
        public async Task<ActionResult<List<CustomerDto>>> SearchCustomers(string keyword)
        {
            try
            {
                var customers = await _customerService.SearchCustomersAsync(keyword);
                return Ok(customers);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        /// <summary>
        /// Get customer balance
        /// </summary>
        [HttpGet("{id}/balance")]
        public async Task<ActionResult> GetCustomerBalance(int id)
        {
            try
            {
                var balance = await _customerService.GetCustomerBalanceAsync(id);
                return Ok(new { customerId = id, balance });
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }
    }
}
