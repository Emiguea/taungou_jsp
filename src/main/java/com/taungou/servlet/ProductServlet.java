package com.taungou.servlet;

import com.taungou.entity.Product;
import com.taungou.service.ProductService;
import com.taungou.service.SearchService;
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
                    Map<String, Object> productView = createProductView(product);
                    req.setAttribute("product", productView);
                    
                    List<Map<String, Object>> relatedProductViews = new ArrayList<>();
                    List<Product> relatedProducts = searchService.getRecommendedProductsForSearch(product.getCategory(), 4);
                    for (Product relatedProduct : relatedProducts) {
                        relatedProductViews.add(createProductView(relatedProduct));
                    }
                    req.setAttribute("relatedProducts", relatedProductViews);
                    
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
        
        Map<String, Object> safeKeyword = new HashMap<>();
        if (keyword != null && !keyword.trim().isEmpty()) {
            safeKeyword.put("original", SecurityUtil.escapeHtml(keyword));
            safeKeyword.put("sanitized", SecurityUtil.sanitizeKeyword(keyword));
        } else {
            safeKeyword.put("original", "");
            safeKeyword.put("sanitized", "");
        }
        req.setAttribute("safeKeyword", safeKeyword);

        List<Product> products;
        if (keyword != null && !keyword.trim().isEmpty()) {
            String sanitizedKeyword = SecurityUtil.sanitizeKeyword(keyword);
            searchService.recordSearch(keyword, session);
            products = productService.searchByKeyword(sanitizedKeyword);
            
            if (products.isEmpty()) {
                List<Map<String, Object>> recommendedViews = new ArrayList<>();
                List<Product> recommendedProducts = searchService.getRecommendedProductsForSearch(sanitizedKeyword, 8);
                for (Product p : recommendedProducts) {
                    recommendedViews.add(createProductView(p));
                }
                req.setAttribute("recommendedProducts", recommendedViews);
            }
        } else if (category != null && !category.trim().isEmpty()) {
            String sanitizedCategory = SecurityUtil.sanitizeKeyword(category);
            products = productService.findByCategory(sanitizedCategory);
            
            if (products.isEmpty()) {
                List<Map<String, Object>> recommendedViews = new ArrayList<>();
                List<Product> recommendedProducts = searchService.getRecommendedProductsForSearch(sanitizedCategory, 8);
                for (Product p : recommendedProducts) {
                    recommendedViews.add(createProductView(p));
                }
                req.setAttribute("recommendedProducts", recommendedViews);
            }
        } else {
            products = productService.findAll();
        }
        
        List<Map<String, Object>> productViews = new ArrayList<>();
        for (Product product : products) {
            productViews.add(createProductView(product));
        }
        req.setAttribute("products", productViews);
        
        req.getRequestDispatcher("/index.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req, resp);
    }
    
    private Map<String, Object> createProductView(Product product) {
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
