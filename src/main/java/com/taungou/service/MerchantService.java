package com.taungou.service;

import com.taungou.dao.MerchantDao;
import com.taungou.dao.MerchantDaoImpl;
import com.taungou.entity.Merchant;
import java.util.List;

public class MerchantService {
    private MerchantDao merchantDao = new MerchantDaoImpl();

    public boolean addMerchant(Merchant merchant) {
        merchant.setStatus(0);
        return merchantDao.addMerchant(merchant);
    }

    public Merchant findById(int id) {
        return merchantDao.findById(id);
    }

    public Merchant findByUserId(int userId) {
        return merchantDao.findByUserId(userId);
    }

    public List<Merchant> findAll() {
        return merchantDao.findAll();
    }

    public List<Merchant> findByStatus(int status) {
        return merchantDao.findByStatus(status);
    }

    public boolean approveMerchant(int id) {
        return merchantDao.updateStatus(id, 1);
    }

    public boolean rejectMerchant(int id) {
        return merchantDao.updateStatus(id, 2);
    }

    public boolean update(Merchant merchant) {
        return merchantDao.update(merchant);
    }

    public boolean delete(int id) {
        return merchantDao.delete(id);
    }
}
