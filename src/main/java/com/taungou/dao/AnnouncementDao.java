package com.taungou.dao;

import com.taungou.entity.Announcement;
import java.util.List;

public interface AnnouncementDao {
    boolean addAnnouncement(Announcement announcement);
    List<Announcement> findAll();
    List<Announcement> findByMerchantId(int merchantId);
    boolean delete(int id);
}
