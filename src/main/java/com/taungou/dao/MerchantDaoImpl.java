package com.taungou.dao;

import com.taungou.entity.Merchant;
import com.taungou.exception.DatabaseException;
import com.taungou.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

public class MerchantDaoImpl implements MerchantDao {

    @Override
    public boolean addMerchant(Merchant merchant) {
        String sql = "INSERT INTO merchants (user_id, store_name, description, address, contact, status, create_time) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, merchant.getUserId());
            pstmt.setString(2, merchant.getStoreName());
            pstmt.setString(3, merchant.getDescription());
            pstmt.setString(4, merchant.getAddress());
            pstmt.setString(5, merchant.getContact());
            pstmt.setInt(6, merchant.getStatus());
            pstmt.setTimestamp(7, new Timestamp(System.currentTimeMillis()));
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            throw new DatabaseException("添加商家", "插入商家申请失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public Merchant findById(int id) {
        String sql = "SELECT * FROM merchants WHERE id=?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToMerchant(rs);
                }
            }
            return null;
            
        } catch (SQLException e) {
            throw new DatabaseException("查询商家", "根据ID查询商家失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public Merchant findByUserId(int userId) {
        String sql = "SELECT * FROM merchants WHERE user_id=?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToMerchant(rs);
                }
            }
            return null;
            
        } catch (SQLException e) {
            throw new DatabaseException("查询商家", "根据用户ID查询商家失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public List<Merchant> findAll() {
        List<Merchant> merchants = new ArrayList<>();
        String sql = "SELECT * FROM merchants ORDER BY create_time DESC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                merchants.add(mapResultSetToMerchant(rs));
            }
            return merchants;
            
        } catch (SQLException e) {
            throw new DatabaseException("查询商家列表", "查询所有商家失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public List<Merchant> findByStatus(int status) {
        List<Merchant> merchants = new ArrayList<>();
        String sql = "SELECT * FROM merchants WHERE status=? ORDER BY create_time DESC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, status);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    merchants.add(mapResultSetToMerchant(rs));
                }
            }
            return merchants;
            
        } catch (SQLException e) {
            throw new DatabaseException("按状态查询商家", "根据状态查询商家失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public boolean updateStatus(int id, int status) {
        String sql = "UPDATE merchants SET status=? WHERE id=?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, status);
            pstmt.setInt(2, id);
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            throw new DatabaseException("更新商家状态", "更新商家状态失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public boolean update(Merchant merchant) {
        String sql = "UPDATE merchants SET store_name=?, description=?, address=?, contact=? WHERE id=?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, merchant.getStoreName());
            pstmt.setString(2, merchant.getDescription());
            pstmt.setString(3, merchant.getAddress());
            pstmt.setString(4, merchant.getContact());
            pstmt.setInt(5, merchant.getId());
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            throw new DatabaseException("更新商家", "更新商家信息失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public boolean delete(int id) {
        String sql = "DELETE FROM merchants WHERE id=?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            throw new DatabaseException("删除商家", "删除商家失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    private Merchant mapResultSetToMerchant(ResultSet rs) throws SQLException {
        Merchant merchant = new Merchant();
        merchant.setId(rs.getInt("id"));
        merchant.setUserId(rs.getInt("user_id"));
        merchant.setStoreName(rs.getString("store_name"));
        merchant.setDescription(rs.getString("description"));
        merchant.setAddress(rs.getString("address"));
        merchant.setContact(rs.getString("contact"));
        merchant.setStatus(rs.getInt("status"));
        merchant.setCreateTime(rs.getTimestamp("create_time"));
        return merchant;
    }
}
