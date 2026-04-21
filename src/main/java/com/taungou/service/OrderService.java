package com.taungou.service;

import com.taungou.constant.Constants;
import com.taungou.constant.PageResult;
import com.taungou.dao.OrderDao;
import com.taungou.dao.OrderDaoImpl;
import com.taungou.dao.ProductDao;
import com.taungou.dao.ProductDaoImpl;
import com.taungou.entity.Order;
import com.taungou.entity.Product;
import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

public class OrderService {
    private OrderDao orderDao = new OrderDaoImpl();
    private ProductDao productDao = new ProductDaoImpl();
    
    public PageResult<Order> findByUserIdWithPage(int userId, int pageNum, int pageSize) {
        int offset = (pageNum - 1) * pageSize;
        List<Order> orders = orderDao.findByUserIdWithPage(userId, offset, pageSize);
        int totalCount = orderDao.countByUserId(userId);
        return new PageResult<>(orders, pageNum, pageSize, totalCount);
    }
    
    public PageResult<Order> findByMerchantIdWithPage(int merchantId, int pageNum, int pageSize) {
        int offset = (pageNum - 1) * pageSize;
        List<Order> orders = orderDao.findByMerchantIdWithPage(merchantId, offset, pageSize);
        int totalCount = orderDao.countByMerchantId(merchantId);
        return new PageResult<>(orders, pageNum, pageSize, totalCount);
    }
    
    public PageResult<Order> findAllWithPage(int pageNum, int pageSize) {
        int offset = (pageNum - 1) * pageSize;
        List<Order> orders = orderDao.findAllWithPage(offset, pageSize);
        int totalCount = orderDao.countAll();
        return new PageResult<>(orders, pageNum, pageSize, totalCount);
    }

    public String createOrder(int userId, int productId, int quantity) {
        Product product = productDao.findById(productId);
        if (product == null || product.getStock() < quantity) {
            return null;
        }

        Order order = new Order();
        String orderNo = generateOrderNo();
        order.setOrderNo(orderNo);
        order.setUserId(userId);
        order.setMerchantId(product.getMerchantId());
        order.setProductId(productId);
        order.setQuantity(quantity);
        order.setPrice(product.getPrice());
        order.setTotalPrice(product.getPrice().multiply(new BigDecimal(quantity)));
        order.setStatus(Constants.OrderStatus.PENDING);

        boolean orderCreated = orderDao.addOrder(order);
        if (orderCreated) {
            return orderNo;
        }
        return null;
    }

    public Order findById(int id) {
        return orderDao.findById(id);
    }

    public Order findByOrderNo(String orderNo) {
        return orderDao.findByOrderNo(orderNo);
    }

    public List<Order> findByUserId(int userId) {
        return orderDao.findByUserId(userId);
    }

    public List<Order> findByMerchantId(int merchantId) {
        return orderDao.findByMerchantId(merchantId);
    }

    public List<Order> findAll() {
        return orderDao.findAll();
    }

    public boolean payOrder(int id) {
        Order order = orderDao.findById(id);
        if (order == null || order.getStatus() != Constants.OrderStatus.PENDING) {
            return false;
        }

        boolean stockUpdated = productDao.updateStock(order.getProductId(), order.getQuantity());
        if (!stockUpdated) {
            return false;
        }

        return orderDao.updatePayTime(id);
    }

    public boolean cancelOrder(int id) {
        Order order = orderDao.findById(id);
        if (order == null || order.getStatus() != Constants.OrderStatus.PENDING) {
            return false;
        }
        return orderDao.updateStatus(id, Constants.OrderStatus.CANCELLED);
    }

    public boolean completeOrder(int id) {
        Order order = orderDao.findById(id);
        if (order == null || order.getStatus() != Constants.OrderStatus.PAID) {
            return false;
        }
        return orderDao.updateStatus(id, Constants.OrderStatus.COMPLETED);
    }

    public boolean delete(int id) {
        return orderDao.delete(id);
    }

    private String generateOrderNo() {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMddHHmmssSSS");
        return sdf.format(new Date()) + (int) (Math.random() * 1000);
    }
}
