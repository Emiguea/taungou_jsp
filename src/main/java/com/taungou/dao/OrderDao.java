package com.taungou.dao;

import com.taungou.entity.Order;
import java.util.List;

public interface OrderDao {
    boolean addOrder(Order order);
    Order findById(int id);
    Order findByOrderNo(String orderNo);
    List<Order> findByUserId(int userId);
    List<Order> findByMerchantId(int merchantId);
    List<Order> findByStatus(int status);
    List<Order> findAll();
    boolean updateStatus(int id, int status);
    boolean updatePayTime(int id);
    boolean delete(int id);
    
    int countByUserId(int userId);
    List<Order> findByUserIdWithPage(int userId, int offset, int pageSize);
    
    int countByMerchantId(int merchantId);
    List<Order> findByMerchantIdWithPage(int merchantId, int offset, int pageSize);
    
    int countAll();
    List<Order> findAllWithPage(int offset, int pageSize);
}
