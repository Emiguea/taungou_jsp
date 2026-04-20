package com.taungou.dao;

import com.taungou.entity.Product;
import java.util.List;

public interface ProductDao {
    boolean addProduct(Product product);
    Product findById(int id);
    List<Product> findAll();
    List<Product> findByMerchantId(int merchantId);
    List<Product> findByStatus(int status);
    List<Product> findByCategory(String category);
    List<Product> searchByKeyword(String keyword);
    boolean updateStatus(int id, int status);
    boolean updateStock(int id, int quantity);
    boolean update(Product product);
    boolean delete(int id);
}
