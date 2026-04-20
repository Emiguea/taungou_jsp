package com.taungou.servlet;

import com.taungou.entity.Merchant;
import com.taungou.entity.Order;
import com.taungou.entity.Product;
import com.taungou.entity.User;
import com.taungou.service.MerchantService;
import com.taungou.service.OrderService;
import com.taungou.service.ProductService;
import com.taungou.service.UserService;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private UserService userService = new UserService();
    private MerchantService merchantService = new MerchantService();
    private ProductService productService = new ProductService();
    private OrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession(false);
        User user = (User) (session != null ? session.getAttribute("user") : null);

        if (user == null || user.getRole() != 2) {
            resp.sendRedirect(req.getContextPath() + "/jsp/login.jsp");
            return;
        }

        String tab = req.getParameter("tab");
        if (tab == null) tab = "users";
        req.setAttribute("tab", tab);

        List<User> users = userService.findAll();
        req.setAttribute("users", users);
        req.setAttribute("userCount", users.size());

        List<Merchant> merchants = merchantService.findAll();
        req.setAttribute("merchantCount", merchants.size());

        List<Merchant> pendingMerchants = merchantService.findByStatus(0);
        req.setAttribute("pendingMerchants", pendingMerchants);

        List<Merchant> approvedMerchants = merchantService.findByStatus(1);
        approvedMerchants.addAll(merchantService.findByStatus(2));
        req.setAttribute("approvedMerchants", approvedMerchants);

        List<Product> products = productService.findAll();
        req.setAttribute("productCount", products.size());

        List<Product> pendingProducts = productService.findByStatus(0);
        req.setAttribute("pendingProducts", pendingProducts);

        List<Order> orders = orderService.findAll();
        req.setAttribute("orders", orders);
        req.setAttribute("orderCount", orders.size());

        req.getRequestDispatcher("/jsp/admin_index.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession(false);
        User user = (User) (session != null ? session.getAttribute("user") : null);

        if (user == null || user.getRole() != 2) {
            resp.sendRedirect(req.getContextPath() + "/jsp/login.jsp");
            return;
        }

        String action = req.getParameter("action");
        String idStr = req.getParameter("id");

        try {
            int id = Integer.parseInt(idStr);

            if ("disableUser".equals(action)) {
                boolean success = userService.updateStatus(id, 1);
                if (success) {
                    req.setAttribute("success", "用户已禁用");
                } else {
                    req.setAttribute("error", "禁用失败");
                }
            } else if ("enableUser".equals(action)) {
                boolean success = userService.updateStatus(id, 0);
                if (success) {
                    req.setAttribute("success", "用户已启用");
                } else {
                    req.setAttribute("error", "启用失败");
                }
            } else if ("approveMerchant".equals(action)) {
                String userIdStr = req.getParameter("userId");
                int userId = Integer.parseInt(userIdStr);
                boolean success = merchantService.approveMerchant(id);
                if (success) {
                    User u = userService.findById(userId);
                    if (u != null) {
                        u.setRole(1);
                        userService.update(u);
                    }
                    req.setAttribute("success", "商家审核通过");
                } else {
                    req.setAttribute("error", "审核失败");
                }
            } else if ("rejectMerchant".equals(action)) {
                boolean success = merchantService.rejectMerchant(id);
                if (success) {
                    req.setAttribute("success", "商家申请已拒绝");
                } else {
                    req.setAttribute("error", "拒绝失败");
                }
            } else if ("approveProduct".equals(action)) {
                boolean success = productService.approveProduct(id);
                if (success) {
                    req.setAttribute("success", "商品审核通过");
                } else {
                    req.setAttribute("error", "审核失败");
                }
            } else if ("rejectProduct".equals(action)) {
                boolean success = productService.rejectProduct(id);
                if (success) {
                    req.setAttribute("success", "商品审核拒绝");
                } else {
                    req.setAttribute("error", "拒绝失败");
                }
            }
        } catch (NumberFormatException e) {
            req.setAttribute("error", "ID格式错误");
        }

        doGet(req, resp);
    }
}
