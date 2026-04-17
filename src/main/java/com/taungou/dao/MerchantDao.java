package com.taungou.dao;

import com.taungou.entity.Merchant;
import java.util.List;

public interface MerchantDao {
    boolean addMerchant(Merchant merchant);
    Merchant findById(int id);
    Merchant findByUserId(int userId);
    List<Merchant> findAll();
    List<Merchant> findByStatus(int status);
    boolean updateStatus(int id, int status);
    boolean update(Merchant merchant);
    boolean delete(int id);
}
