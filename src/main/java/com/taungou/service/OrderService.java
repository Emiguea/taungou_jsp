package com.taungou.service;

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
        order.setStatus(0);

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
        if (order == null || order.getStatus() != 0) {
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
        if (order == null || order.getStatus() != 0) {
            return false;
        }
        return orderDao.updateStatus(id, 3);
    }

    public boolean completeOrder(int id) {
        Order order = orderDao.findById(id);
        if (order == null || order.getStatus() != 1) {
            return false;
        }
        return orderDao.updateStatus(id, 2);
    }

    public boolean delete(int id) {
        return orderDao.delete(id);
    }

    private String generateOrderNo() {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMddHHmmssSSS");
        return sdf.format(new Date()) + (int) (Math.random() * 1000);
    }
}
