package com.taungou.service;

import com.taungou.dao.AnnouncementDao;
import com.taungou.dao.AnnouncementDaoImpl;
import com.taungou.entity.Announcement;
import java.util.List;

public class AnnouncementService {
    private AnnouncementDao announcementDao = new AnnouncementDaoImpl();

    public boolean addAnnouncement(Announcement announcement) {
        if (announcement.getTitle() == null || announcement.getTitle().trim().isEmpty()) {
            return false;
        }
        return announcementDao.addAnnouncement(announcement);
    }

    public List<Announcement> findAll() {
        return announcementDao.findAll();
    }

    public List<Announcement> findByMerchantId(int merchantId) {
        return announcementDao.findByMerchantId(merchantId);
    }

    public boolean delete(int id) {
        return announcementDao.delete(id);
    }
}
