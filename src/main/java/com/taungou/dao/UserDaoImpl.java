package com.taungou.dao;

import com.taungou.entity.User;
import com.taungou.exception.DatabaseException;
import com.taungou.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

public class UserDaoImpl implements UserDao {

    @Override
    public User login(String username, String password) {
        String sql = "SELECT * FROM users WHERE username=? AND password=?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, username);
            pstmt.setString(2, password);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToUser(rs);
                }
            }
            return null;
            
        } catch (SQLException e) {
            throw new DatabaseException("用户登录", "查询用户失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public boolean register(User user) {
        String sql = "INSERT INTO users (username, password, email, phone, role, status, create_time) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, user.getUsername());
            pstmt.setString(2, user.getPassword());
            pstmt.setString(3, user.getEmail());
            pstmt.setString(4, user.getPhone());
            pstmt.setInt(5, user.getRole());
            pstmt.setInt(6, user.getStatus());
            pstmt.setTimestamp(7, new Timestamp(System.currentTimeMillis()));
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            throw new DatabaseException("用户注册", "插入用户失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public boolean checkUsernameExists(String username) {
        String sql = "SELECT COUNT(*) FROM users WHERE username=?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, username);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
            return false;
            
        } catch (SQLException e) {
            throw new DatabaseException("检查用户名", "查询用户名失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public User findById(int id) {
        String sql = "SELECT * FROM users WHERE id=?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToUser(rs);
                }
            }
            return null;
            
        } catch (SQLException e) {
            throw new DatabaseException("查询用户", "根据ID查询用户失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public List<User> findAll() {
        List<User> users = new ArrayList<>();
        String sql = "SELECT * FROM users ORDER BY create_time DESC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                users.add(mapResultSetToUser(rs));
            }
            return users;
            
        } catch (SQLException e) {
            throw new DatabaseException("查询用户列表", "查询所有用户失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public List<User> findByRole(int role) {
        List<User> users = new ArrayList<>();
        String sql = "SELECT * FROM users WHERE role=? ORDER BY create_time DESC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, role);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    users.add(mapResultSetToUser(rs));
                }
            }
            return users;
            
        } catch (SQLException e) {
            throw new DatabaseException("按角色查询用户", "根据角色查询用户失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public boolean updateStatus(int id, int status) {
        String sql = "UPDATE users SET status=? WHERE id=?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, status);
            pstmt.setInt(2, id);
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            throw new DatabaseException("更新用户状态", "更新用户状态失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public boolean update(User user) {
        String sql = "UPDATE users SET email=?, phone=?, role=?, status=? WHERE id=?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, user.getEmail());
            pstmt.setString(2, user.getPhone());
            pstmt.setInt(3, user.getRole());
            pstmt.setInt(4, user.getStatus());
            pstmt.setInt(5, user.getId());
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            throw new DatabaseException("更新用户", "更新用户信息失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public boolean delete(int id) {
        String sql = "DELETE FROM users WHERE id=?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            throw new DatabaseException("删除用户", "删除用户失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    private User mapResultSetToUser(ResultSet rs) throws SQLException {
        User user = new User();
        user.setId(rs.getInt("id"));
        user.setUsername(rs.getString("username"));
        user.setPassword(rs.getString("password"));
        user.setEmail(rs.getString("email"));
        user.setPhone(rs.getString("phone"));
        user.setRole(rs.getInt("role"));
        user.setStatus(rs.getInt("status"));
        user.setCreateTime(rs.getTimestamp("create_time"));
        return user;
    }
}
