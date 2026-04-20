package com.taungou.servlet;

import com.taungou.entity.Product;
import com.taungou.entity.User;
import com.taungou.service.ProductService;
import com.taungou.service.SearchService;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/product")
public class ProductServlet extends HttpServlet {
    private ProductService productService = new ProductService();
    private SearchService searchService = new SearchService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String idStr = req.getParameter("id");
        String keyword = req.getParameter("keyword");
        String category = req.getParameter("category");
        String clearHistory = req.getParameter("clearHistory");
        
        HttpSession session = req.getSession();
        
        if ("true".equals(clearHistory)) {
            searchService.clearSearchHistory(session);
            resp.sendRedirect(req.getContextPath() + "/index.jsp");
            return;
        }

        if (idStr != null && !idStr.isEmpty()) {
            try {
                int id = Integer.parseInt(idStr);
                Product product = productService.findById(id);
                if (product != null && product.getStatus() == 1) {
                    req.setAttribute("product", product);
                    
                    List<Product> relatedProducts = searchService.getRecommendedProductsForSearch(product.getCategory(), 4);
                    req.setAttribute("relatedProducts", relatedProducts);
                    
                    req.getRequestDispatcher("/jsp/product_detail.jsp").forward(req, resp);
                } else {
                    req.setAttribute("error", "商品不存在或已下架");
                    req.getRequestDispatcher("/index.jsp").forward(req, resp);
                }
            } catch (NumberFormatException e) {
                resp.sendRedirect(req.getContextPath() + "/index.jsp");
            }
            return;
        }

        Map<String, Object> searchRecommendations = searchService.getSearchRecommendations(keyword, session);
        req.setAttribute("searchRecommendations", searchRecommendations);

        List<Product> products;
        if (keyword != null && !keyword.trim().isEmpty()) {
            searchService.recordSearch(keyword, session);
            products = productService.searchByKeyword(keyword);
            
            if (products.isEmpty()) {
                List<Product> recommendedProducts = searchService.getRecommendedProductsForSearch(keyword, 8);
                req.setAttribute("recommendedProducts", recommendedProducts);
            }
        } else if (category != null && !category.trim().isEmpty()) {
            products = productService.findByCategory(category);
            
            if (products.isEmpty()) {
                List<Product> recommendedProducts = searchService.getRecommendedProductsForSearch(category, 8);
                req.setAttribute("recommendedProducts", recommendedProducts);
            }
        } else {
            products = productService.findAll();
        }
        req.setAttribute("products", products);
        req.getRequestDispatcher("/index.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req, resp);
    }
}
