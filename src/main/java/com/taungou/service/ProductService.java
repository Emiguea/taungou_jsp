package com.taungou.service;

import com.taungou.dao.ProductDao;
import com.taungou.dao.ProductDaoImpl;
import com.taungou.entity.Product;
import java.util.List;

public class ProductService {
    private ProductDao productDao = new ProductDaoImpl();

    public boolean addProduct(Product product) {
        product.setStatus(0);
        product.setSold(0);
        return productDao.addProduct(product);
    }

    public Product findById(int id) {
        return productDao.findById(id);
    }

    public List<Product> findAll() {
        return productDao.findAll();
    }

    public List<Product> findByMerchantId(int merchantId) {
        return productDao.findByMerchantId(merchantId);
    }

    public List<Product> findByStatus(int status) {
        return productDao.findByStatus(status);
    }

    public List<Product> findByCategory(String category) {
        return productDao.findByCategory(category);
    }

    public List<Product> searchByKeyword(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return findAll();
        }
        return productDao.searchByKeyword(keyword);
    }

    public boolean approveProduct(int id) {
        return productDao.updateStatus(id, 1);
    }

    public boolean rejectProduct(int id) {
        return productDao.updateStatus(id, 3);
    }

    public boolean updateStock(int id, int quantity) {
        return productDao.updateStock(id, quantity);
    }

    public boolean update(Product product) {
        return productDao.update(product);
    }

    public boolean delete(int id) {
        return productDao.delete(id);
    }
}
