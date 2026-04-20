package com.taungou.servlet;

import com.taungou.entity.Announcement;
import com.taungou.entity.Merchant;
import com.taungou.entity.Order;
import com.taungou.entity.Product;
import com.taungou.entity.User;
import com.taungou.service.AnnouncementService;
import com.taungou.service.MerchantService;
import com.taungou.service.OrderService;
import com.taungou.service.ProductService;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet({"/merchant", "/merchant/apply"})
public class MerchantServlet extends HttpServlet {
    private MerchantService merchantService = new MerchantService();
    private ProductService productService = new ProductService();
    private OrderService orderService = new OrderService();
    private AnnouncementService announcementService = new AnnouncementService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String path = req.getServletPath();

        if ("/merchant/apply".equals(path)) {
            req.getRequestDispatcher("/jsp/merchant_apply.jsp").forward(req, resp);
            return;
        }

        HttpSession session = req.getSession(false);
        User user = (User) (session != null ? session.getAttribute("user") : null);

        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/jsp/login.jsp");
            return;
        }

        Merchant merchant = merchantService.findByUserId(user.getId());
        req.setAttribute("merchant", merchant);

        if (merchant != null && merchant.getStatus() == 1) {
            String tab = req.getParameter("tab");
            if (tab == null) tab = "products";
            req.setAttribute("tab", tab);

            int merchantId = merchant.getId();
            List<Product> products = productService.findByMerchantId(merchantId);
            req.setAttribute("products", products);
            req.setAttribute("productCount", products.size());

            List<Order> orders = orderService.findByMerchantId(merchantId);
            req.setAttribute("orders", orders);
            req.setAttribute("orderCount", orders.size());

            BigDecimal totalSales = BigDecimal.ZERO;
            for (Order order : orders) {
                if (order.getStatus() == 1 || order.getStatus() == 2) {
                    totalSales = totalSales.add(order.getTotalPrice());
                }
            }
            req.setAttribute("totalSales", totalSales);

            List<Announcement> announcements = announcementService.findByMerchantId(merchantId);
            req.setAttribute("announcements", announcements);
            req.setAttribute("announcementCount", announcements.size());
        }

        req.getRequestDispatcher("/jsp/merchant_index.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String path = req.getServletPath();
        HttpSession session = req.getSession(false);
        User user = (User) (session != null ? session.getAttribute("user") : null);

        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/jsp/login.jsp");
            return;
        }

        if ("/merchant/apply".equals(path)) {
            String storeName = req.getParameter("storeName");
            String description = req.getParameter("description");
            String address = req.getParameter("address");
            String contact = req.getParameter("contact");

            Merchant existing = merchantService.findByUserId(user.getId());
            if (existing != null && existing.getStatus() == 0) {
                req.setAttribute("error", "您的申请正在审核中，请勿重复提交");
                req.getRequestDispatcher("/jsp/merchant_apply.jsp").forward(req, resp);
                return;
            }

            Merchant merchant = new Merchant();
            merchant.setUserId(user.getId());
            merchant.setStoreName(storeName);
            merchant.setDescription(description);
            merchant.setAddress(address);
            merchant.setContact(contact);
            merchant.setStatus(0);

            if (existing != null) {
                merchant.setId(existing.getId());
                merchantService.update(merchant);
            } else {
                merchantService.addMerchant(merchant);
            }

            req.setAttribute("success", "申请已提交，请等待审核");
            resp.sendRedirect(req.getContextPath() + "/merchant");
            return;
        }

        Merchant merchant = merchantService.findByUserId(user.getId());
        if (merchant == null || merchant.getStatus() != 1) {
            req.setAttribute("error", "您还不是商家或商家资格未审核通过");
            doGet(req, resp);
            return;
        }

        String action = req.getParameter("action");
        int merchantId = merchant.getId();

        if ("addProduct".equals(action)) {
            String name = req.getParameter("name");
            String category = req.getParameter("category");
            String description = req.getParameter("description");
            String originalPriceStr = req.getParameter("originalPrice");
            String priceStr = req.getParameter("price");
            String stockStr = req.getParameter("stock");

            try {
                BigDecimal originalPrice = new BigDecimal(originalPriceStr);
                BigDecimal price = new BigDecimal(priceStr);
                int stock = Integer.parseInt(stockStr);

                Product product = new Product();
                product.setMerchantId(merchantId);
                product.setName(name);
                product.setCategory(category);
                product.setDescription(description);
                product.setOriginalPrice(originalPrice);
                product.setPrice(price);
                product.setStock(stock);
                product.setSold(0);
                product.setStatus(0);

                boolean success = productService.addProduct(product);
                if (success) {
                    req.setAttribute("success", "商品发布成功，等待审核");
                } else {
                    req.setAttribute("error", "商品发布失败");
                }
            } catch (NumberFormatException e) {
                req.setAttribute("error", "价格或库存格式错误");
            }
        } else if ("addAnnouncement".equals(action)) {
            String title = req.getParameter("title");
            String content = req.getParameter("content");

            Announcement announcement = new Announcement();
            announcement.setMerchantId(merchantId);
            announcement.setTitle(title);
            announcement.setContent(content);

            boolean success = announcementService.addAnnouncement(announcement);
            if (success) {
                req.setAttribute("success", "公告发布成功");
            } else {
                req.setAttribute("error", "公告发布失败");
            }
        } else if ("deleteAnnouncement".equals(action)) {
            String idStr = req.getParameter("id");
            try {
                int id = Integer.parseInt(idStr);
                boolean success = announcementService.delete(id);
                if (success) {
                    req.setAttribute("success", "公告删除成功");
                } else {
                    req.setAttribute("error", "公告删除失败");
                }
            } catch (NumberFormatException e) {
                req.setAttribute("error", "公告ID无效");
            }
        }

        doGet(req, resp);
    }
}
