package com.taungou.dao;

import com.taungou.entity.Merchant;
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
        Connection conn = null;
        PreparedStatement pstmt = null;
        boolean result = false;
        try {
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO merchants (user_id, store_name, description, address, contact, status, create_time) VALUES (?, ?, ?, ?, ?, ?, ?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, merchant.getUserId());
            pstmt.setString(2, merchant.getStoreName());
            pstmt.setString(3, merchant.getDescription());
            pstmt.setString(4, merchant.getAddress());
            pstmt.setString(5, merchant.getContact());
            pstmt.setInt(6, merchant.getStatus());
            pstmt.setTimestamp(7, new Timestamp(System.currentTimeMillis()));
            int rows = pstmt.executeUpdate();
            result = rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, null);
        }
        return result;
    }

    @Override
    public Merchant findById(int id) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        Merchant merchant = null;
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM merchants WHERE id=?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, id);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                merchant = mapResultSetToMerchant(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return merchant;
    }

    @Override
    public Merchant findByUserId(int userId) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        Merchant merchant = null;
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM merchants WHERE user_id=?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, userId);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                merchant = mapResultSetToMerchant(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return merchant;
    }

    @Override
    public List<Merchant> findAll() {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<Merchant> merchants = new ArrayList<>();
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM merchants ORDER BY create_time DESC";
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                merchants.add(mapResultSetToMerchant(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return merchants;
    }

    @Override
    public List<Merchant> findByStatus(int status) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<Merchant> merchants = new ArrayList<>();
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM merchants WHERE status=? ORDER BY create_time DESC";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, status);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                merchants.add(mapResultSetToMerchant(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return merchants;
    }

    @Override
    public boolean updateStatus(int id, int status) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        boolean result = false;
        try {
            conn = DBUtil.getConnection();
            String sql = "UPDATE merchants SET status=? WHERE id=?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, status);
            pstmt.setInt(2, id);
            int rows = pstmt.executeUpdate();
            result = rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, null);
        }
        return result;
    }

    @Override
    public boolean update(Merchant merchant) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        boolean result = false;
        try {
            conn = DBUtil.getConnection();
            String sql = "UPDATE merchants SET store_name=?, description=?, address=?, contact=? WHERE id=?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, merchant.getStoreName());
            pstmt.setString(2, merchant.getDescription());
            pstmt.setString(3, merchant.getAddress());
            pstmt.setString(4, merchant.getContact());
            pstmt.setInt(5, merchant.getId());
            int rows = pstmt.executeUpdate();
            result = rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, null);
        }
        return result;
    }

    @Override
    public boolean delete(int id) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        boolean result = false;
        try {
            conn = DBUtil.getConnection();
            String sql = "DELETE FROM merchants WHERE id=?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, id);
            int rows = pstmt.executeUpdate();
            result = rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, null);
        }
        return result;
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
