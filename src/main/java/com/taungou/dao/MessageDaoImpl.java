package com.taungou.dao;

import com.taungou.entity.Message;
import com.taungou.exception.DatabaseException;
import com.taungou.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

public class MessageDaoImpl implements MessageDao {

    @Override
    public boolean addMessage(Message message) {
        String sql = "INSERT INTO messages (user_id, content, create_time) VALUES (?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, message.getUserId());
            pstmt.setString(2, message.getContent());
            pstmt.setTimestamp(3, new Timestamp(System.currentTimeMillis()));
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            throw new DatabaseException("添加留言", "插入留言失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public List<Message> findAll() {
        List<Message> messages = new ArrayList<>();
        String sql = "SELECT * FROM messages ORDER BY create_time DESC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                messages.add(mapResultSetToMessage(rs));
            }
            return messages;
            
        } catch (SQLException e) {
            throw new DatabaseException("查询留言列表", "查询所有留言失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public boolean delete(int id) {
        String sql = "DELETE FROM messages WHERE id=?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            throw new DatabaseException("删除留言", "删除留言失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public int countAll() {
        String sql = "SELECT COUNT(*) FROM messages";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
            return 0;
            
        } catch (SQLException e) {
            throw new DatabaseException("统计留言数量", "查询留言总数失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public List<Message> findAllWithPage(int offset, int pageSize) {
        List<Message> messages = new ArrayList<>();
        String sql = "SELECT * FROM messages ORDER BY create_time DESC LIMIT ? OFFSET ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, pageSize);
            pstmt.setInt(2, offset);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    messages.add(mapResultSetToMessage(rs));
                }
            }
            return messages;
            
        } catch (SQLException e) {
            throw new DatabaseException("分页查询留言", "分页查询留言失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    private Message mapResultSetToMessage(ResultSet rs) throws SQLException {
        Message message = new Message();
        message.setId(rs.getInt("id"));
        message.setUserId(rs.getInt("user_id"));
        message.setContent(rs.getString("content"));
        message.setCreateTime(rs.getTimestamp("create_time"));
        return message;
    }
}
