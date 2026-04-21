package com.taungou.servlet;

import com.taungou.constant.Constants;
import com.taungou.constant.PageResult;
import com.taungou.entity.Order;
import com.taungou.entity.Product;
import com.taungou.entity.User;
import com.taungou.service.OrderService;
import com.taungou.service.RecommendationService;
import com.taungou.util.SecurityUtil;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {
    private OrderService orderService = new OrderService();
    private RecommendationService recommendationService = new RecommendationService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession(false);
        User user = (User) (session != null ? session.getAttribute("user") : null);

        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/jsp/login.jsp");
            return;
        }

        int pageNum = Constants.DEFAULT_PAGE_NUM;
        int pageSize = Constants.PAGE_SIZE;
        
        String pageNumStr = req.getParameter("page");
        if (pageNumStr != null && !pageNumStr.trim().isEmpty()) {
            try {
                pageNum = Integer.parseInt(pageNumStr);
                if (pageNum < 1) pageNum = Constants.DEFAULT_PAGE_NUM;
            } catch (NumberFormatException e) {
                pageNum = Constants.DEFAULT_PAGE_NUM;
            }
        }

        PageResult<Order> pageResult = orderService.findByUserIdWithPage(user.getId(), pageNum, pageSize);
        req.setAttribute("pageResult", pageResult);
        req.setAttribute("orders", pageResult.getData());
        req.setAttribute("currentPage", pageNum);
        req.setAttribute("pageSize", pageSize);
        
        List<Map<String, Object>> recommendedProductViews = getSafeRecommendedProducts(user.getId());
        req.setAttribute("recommendedProducts", recommendedProductViews);
        
        req.getRequestDispatcher("/jsp/orders.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession(false);
        User user = (User) (session != null ? session.getAttribute("user") : null);

        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/jsp/login.jsp");
            return;
        }

        String action = req.getParameter("action");

        if ("create".equals(action)) {
            String productIdStr = req.getParameter("productId");
            String quantityStr = req.getParameter("quantity");

            try {
                int productId = Integer.parseInt(productIdStr);
                int quantity = Integer.parseInt(quantityStr);

                if (quantity <= 0) {
                    req.setAttribute("error", "购买数量必须大于0");
                    resp.sendRedirect(req.getContextPath() + "/product?id=" + productId);
                    return;
                }

                String orderNo = orderService.createOrder(user.getId(), productId, quantity);
                if (orderNo != null) {
                    resp.sendRedirect(req.getContextPath() + "/order");
                } else {
                    req.setAttribute("error", "库存不足或商品不存在");
                    req.getRequestDispatcher("/product?id=" + productId).forward(req, resp);
                }
            } catch (NumberFormatException e) {
                resp.sendRedirect(req.getContextPath() + "/index.jsp");
            }
        } else if ("pay".equals(action)) {
            String orderIdStr = req.getParameter("orderId");
            try {
                int orderId = Integer.parseInt(orderIdStr);
                boolean success = orderService.payOrder(orderId);
                if (success) {
                    req.setAttribute("success", "支付成功！");
                } else {
                    req.setAttribute("error", "支付失败，库存不足或订单已取消");
                }
            } catch (NumberFormatException e) {
                req.setAttribute("error", "订单号无效");
            }
            int pageNum = Constants.DEFAULT_PAGE_NUM;
            PageResult<Order> pageResult = orderService.findByUserIdWithPage(user.getId(), pageNum, Constants.PAGE_SIZE);
            req.setAttribute("pageResult", pageResult);
            req.setAttribute("orders", pageResult.getData());
            
            List<Map<String, Object>> recommendedProductViews = getSafeRecommendedProducts(user.getId());
            req.setAttribute("recommendedProducts", recommendedProductViews);
            
            req.getRequestDispatcher("/jsp/orders.jsp").forward(req, resp);
        } else if ("cancel".equals(action)) {
            String orderIdStr = req.getParameter("orderId");
            try {
                int orderId = Integer.parseInt(orderIdStr);
                boolean success = orderService.cancelOrder(orderId);
                if (success) {
                    req.setAttribute("success", "订单已取消");
                } else {
                    req.setAttribute("error", "取消订单失败");
                }
            } catch (NumberFormatException e) {
                req.setAttribute("error", "订单号无效");
            }
            int pageNum = Constants.DEFAULT_PAGE_NUM;
            PageResult<Order> pageResult = orderService.findByUserIdWithPage(user.getId(), pageNum, Constants.PAGE_SIZE);
            req.setAttribute("pageResult", pageResult);
            req.setAttribute("orders", pageResult.getData());
            
            List<Map<String, Object>> recommendedProductViews = getSafeRecommendedProducts(user.getId());
            req.setAttribute("recommendedProducts", recommendedProductViews);
            
            req.getRequestDispatcher("/jsp/orders.jsp").forward(req, resp);
        } else if ("complete".equals(action)) {
            String orderIdStr = req.getParameter("orderId");
            try {
                int orderId = Integer.parseInt(orderIdStr);
                boolean success = orderService.completeOrder(orderId);
                if (success) {
                    req.setAttribute("success", "订单已完成");
                } else {
                    req.setAttribute("error", "确认收货失败");
                }
            } catch (NumberFormatException e) {
                req.setAttribute("error", "订单号无效");
            }
            int pageNum = Constants.DEFAULT_PAGE_NUM;
            PageResult<Order> pageResult = orderService.findByUserIdWithPage(user.getId(), pageNum, Constants.PAGE_SIZE);
            req.setAttribute("pageResult", pageResult);
            req.setAttribute("orders", pageResult.getData());
            
            List<Map<String, Object>> recommendedProductViews = getSafeRecommendedProducts(user.getId());
            req.setAttribute("recommendedProducts", recommendedProductViews);
            
            req.getRequestDispatcher("/jsp/orders.jsp").forward(req, resp);
        } else {
            doGet(req, resp);
        }
    }
    
    private List<Map<String, Object>> getSafeRecommendedProducts(int userId) {
        List<Product> recommendedProducts = recommendationService.getRecommendationsForUser(userId);
        if (recommendedProducts.isEmpty()) {
            recommendedProducts = recommendationService.getHotProducts(4);
        }
        
        List<Map<String, Object>> productViews = new ArrayList<>();
        for (Product product : recommendedProducts) {
            productViews.add(createSafeProductView(product));
        }
        return productViews;
    }
    
    private Map<String, Object> createSafeProductView(Product product) {
        Map<String, Object> view = new HashMap<>();
        
        view.put("id", product.getId());
        view.put("merchantId", product.getMerchantId());
        
        view.put("name", SecurityUtil.escapeHtml(product.getName()));
        view.put("description", SecurityUtil.escapeHtml(product.getDescription()));
        
        view.put("price", product.getPrice());
        view.put("originalPrice", product.getOriginalPrice());
        
        view.put("stock", product.getStock());
        view.put("sold", product.getSold());
        
        String safeImageUrl = SecurityUtil.sanitizeImageUrl(product.getImage());
        view.put("image", safeImageUrl);
        view.put("hasValidImage", !safeImageUrl.isEmpty());
        
        view.put("category", SecurityUtil.escapeHtml(product.getCategory()));
        view.put("categoryRaw", product.getCategory());
        
        view.put("status", product.getStatus());
        view.put("createTime", product.getCreateTime());
        view.put("endTime", product.getEndTime());
        
        boolean showDiscount = SecurityUtil.isValidDiscount(product.getPrice(), product.getOriginalPrice());
        view.put("showDiscount", showDiscount);
        
        BigDecimal discount = BigDecimal.ZERO;
        if (showDiscount) {
            discount = SecurityUtil.calculateDiscount(product.getPrice(), product.getOriginalPrice());
        }
        view.put("discount", discount);
        view.put("discountPercent", discount.intValue());
        
        return view;
    }
}
