package com.taungou.dao;

import com.taungou.entity.Announcement;
import com.taungou.exception.DatabaseException;
import com.taungou.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

public class AnnouncementDaoImpl implements AnnouncementDao {

    @Override
    public boolean addAnnouncement(Announcement announcement) {
        String sql = "INSERT INTO announcements (merchant_id, title, content, create_time) VALUES (?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, announcement.getMerchantId());
            pstmt.setString(2, announcement.getTitle());
            pstmt.setString(3, announcement.getContent());
            pstmt.setTimestamp(4, new Timestamp(System.currentTimeMillis()));
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            throw new DatabaseException("添加公告", "插入公告失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public List<Announcement> findAll() {
        List<Announcement> announcements = new ArrayList<>();
        String sql = "SELECT * FROM announcements ORDER BY create_time DESC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                announcements.add(mapResultSetToAnnouncement(rs));
            }
            return announcements;
            
        } catch (SQLException e) {
            throw new DatabaseException("查询公告列表", "查询所有公告失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public List<Announcement> findByMerchantId(int merchantId) {
        List<Announcement> announcements = new ArrayList<>();
        String sql = "SELECT * FROM announcements WHERE merchant_id=? ORDER BY create_time DESC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, merchantId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    announcements.add(mapResultSetToAnnouncement(rs));
                }
            }
            return announcements;
            
        } catch (SQLException e) {
            throw new DatabaseException("按商家查询公告", "根据商家ID查询公告失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    @Override
    public boolean delete(int id) {
        String sql = "DELETE FROM announcements WHERE id=?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            throw new DatabaseException("删除公告", "删除公告失败: " + e.getMessage(), 
                    e.getSQLState(), e.getErrorCode(), e);
        }
    }

    private Announcement mapResultSetToAnnouncement(ResultSet rs) throws SQLException {
        Announcement announcement = new Announcement();
        announcement.setId(rs.getInt("id"));
        announcement.setMerchantId(rs.getInt("merchant_id"));
        announcement.setTitle(rs.getString("title"));
        announcement.setContent(rs.getString("content"));
        announcement.setCreateTime(rs.getTimestamp("create_time"));
        return announcement;
    }
}
