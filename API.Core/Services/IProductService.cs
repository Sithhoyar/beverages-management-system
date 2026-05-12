using System;
using System.Collections.Generic;
using System.Threading.Tasks;
using Shared.Models;

namespace API.Core.Services
{
    public interface IProductService
    {
        Task<List<ProductDto>> GetAllProductsAsync();
        Task<ProductDto> GetProductByIdAsync(int id);
        Task<List<ProductDto>> GetProductsByCategoryAsync(string category);
        Task<int> CreateProductAsync(CreateProductDto createProduct);
        Task UpdateProductAsync(int id, UpdateProductDto updateProduct);
        Task UpdateStockAsync(int id, int newQuantity, string reason);
        Task<List<ProductDto>> GetLowStockProductsAsync();
    }
}
