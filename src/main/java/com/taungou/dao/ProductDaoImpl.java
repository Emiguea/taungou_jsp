package com.taungou.dao;

import com.taungou.entity.Product;
import com.taungou.exception.DatabaseException;
import com.taungou.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

public class ProductDaoImpl implements ProductDao {

    @Override
    public boolean addProduct(Product product) {
        String sql = "INSERT INTO products (merchant_id, name, description, price, original_price, stock, sold, image, category, status, create_time, end_time) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, product.getMerchantId());
            pstmt.setString(2, product.getName());
            pstmt.setString(3, product.getDescription());
            pstmt.setBigDecimal(4, product.getPrice());
            pstmt.setBigDecimal(5, product.getOriginalPrice());
            pstmt.setInt(6, product.getStock());
            pstmt.setInt(7, product.getSold());
            pstmt.setString(8, product.getImage());
            pstmt.setString(9, product.getCategory());
            pstmt.setInt(10, product.getStatus());
            pstmt.setTimestamp(11, new Timestamp(System.currentTimeMillis()));
            pstmt.setTimestamp(12, product.getEndTime() != null ? new Timestamp(product.getEndTime().getTime()) : null);
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            throw new DatabaseException("添加商品", "插入商品失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public Product findById(int id) {
        String sql = "SELECT * FROM products WHERE id=?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToProduct(rs);
                }
            }
            return null;
            
        } catch (SQLException e) {
            throw new DatabaseException("查询商品", "根据ID查询商品失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public List<Product> findAll() {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE status=1 ORDER BY create_time DESC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                products.add(mapResultSetToProduct(rs));
            }
            return products;
            
        } catch (SQLException e) {
            throw new DatabaseException("查询商品列表", "查询所有商品失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public List<Product> findByMerchantId(int merchantId) {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE merchant_id=? ORDER BY create_time DESC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, merchantId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    products.add(mapResultSetToProduct(rs));
                }
            }
            return products;
            
        } catch (SQLException e) {
            throw new DatabaseException("按商家查询商品", "根据商家ID查询商品失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public List<Product> findByStatus(int status) {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE status=? ORDER BY create_time DESC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, status);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    products.add(mapResultSetToProduct(rs));
                }
            }
            return products;
            
        } catch (SQLException e) {
            throw new DatabaseException("按状态查询商品", "根据状态查询商品失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public List<Product> findByCategory(String category) {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE category=? AND status=1 ORDER BY create_time DESC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, category);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    products.add(mapResultSetToProduct(rs));
                }
            }
            return products;
            
        } catch (SQLException e) {
            throw new DatabaseException("按分类查询商品", "根据分类查询商品失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public List<Product> searchByKeyword(String keyword) {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE (name LIKE ? OR description LIKE ?) AND status=1 ORDER BY create_time DESC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, "%" + keyword + "%");
            pstmt.setString(2, "%" + keyword + "%");
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    products.add(mapResultSetToProduct(rs));
                }
            }
            return products;
            
        } catch (SQLException e) {
            throw new DatabaseException("搜索商品", "根据关键词搜索商品失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public boolean updateStatus(int id, int status) {
        String sql = "UPDATE products SET status=? WHERE id=?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, status);
            pstmt.setInt(2, id);
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            throw new DatabaseException("更新商品状态", "更新商品状态失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public boolean updateStock(int id, int quantity) {
        String sql = "UPDATE products SET stock=stock-?, sold=sold+? WHERE id=? AND stock>=?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, quantity);
            pstmt.setInt(2, quantity);
            pstmt.setInt(3, id);
            pstmt.setInt(4, quantity);
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            throw new DatabaseException("更新库存", "更新商品库存失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public boolean update(Product product) {
        String sql = "UPDATE products SET name=?, description=?, price=?, original_price=?, stock=?, image=?, category=?, end_time=? WHERE id=?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, product.getName());
            pstmt.setString(2, product.getDescription());
            pstmt.setBigDecimal(3, product.getPrice());
            pstmt.setBigDecimal(4, product.getOriginalPrice());
            pstmt.setInt(5, product.getStock());
            pstmt.setString(6, product.getImage());
            pstmt.setString(7, product.getCategory());
            pstmt.setTimestamp(8, product.getEndTime() != null ? new Timestamp(product.getEndTime().getTime()) : null);
            pstmt.setInt(9, product.getId());
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            throw new DatabaseException("更新商品", "更新商品信息失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public boolean delete(int id) {
        String sql = "DELETE FROM products WHERE id=?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            throw new DatabaseException("删除商品", "删除商品失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    private Product mapResultSetToProduct(ResultSet rs) throws SQLException {
        Product product = new Product();
        product.setId(rs.getInt("id"));
        product.setMerchantId(rs.getInt("merchant_id"));
        product.setName(rs.getString("name"));
        product.setDescription(rs.getString("description"));
        product.setPrice(rs.getBigDecimal("price"));
        product.setOriginalPrice(rs.getBigDecimal("original_price"));
        product.setStock(rs.getInt("stock"));
        product.setSold(rs.getInt("sold"));
        product.setImage(rs.getString("image"));
        product.setCategory(rs.getString("category"));
        product.setStatus(rs.getInt("status"));
        product.setCreateTime(rs.getTimestamp("create_time"));
        product.setEndTime(rs.getTimestamp("end_time"));
        return product;
    }
}
