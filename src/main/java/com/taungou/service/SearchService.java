package com.taungou.service;

import com.taungou.constant.Constants;
import com.taungou.dao.ProductDao;
import com.taungou.dao.ProductDaoImpl;
import com.taungou.entity.Product;
import com.taungou.util.SecurityUtil;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;
import javax.servlet.http.HttpSession;

public class SearchService {
    
    private ProductDao productDao = new ProductDaoImpl();
    
    private static final Map<String, AtomicInteger> hotSearchCounter = new ConcurrentHashMap<>();
    private static final int MAX_HOT_SEARCHES = 10;
    private static final int MAX_HISTORY_SEARCHES = 8;
    private static final String SEARCH_HISTORY_KEY = "searchHistory";
    
    private static final List<String> DEFAULT_HOT_KEYWORDS = Arrays.asList(
        "美食", "火锅", "烧烤", "自助餐", "奶茶",
        "电影", "KTV", "健身", "游泳", "足浴",
        "美发", "美甲", "美容", "SPA", "体检",
        "旅游", "酒店", "机票", "景点门票",
        "生活服务", "干洗", "家政", "维修"
    );
    
    public void recordSearch(String keyword, HttpSession session) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return;
        }
        
        String cleanKeyword = SecurityUtil.sanitizeKeyword(keyword);
        if (cleanKeyword.length() < 2) {
            return;
        }
        
        AtomicInteger counter = hotSearchCounter.computeIfAbsent(cleanKeyword, k -> new AtomicInteger(0));
        counter.incrementAndGet();
        
        saveSearchHistory(cleanKeyword, session);
    }
    
    public List<String> getHotSearches(int count) {
        List<Map.Entry<String, AtomicInteger>> entries = new ArrayList<>(hotSearchCounter.entrySet());
        
        if (entries.isEmpty()) {
            int resultCount = Math.min(count, DEFAULT_HOT_KEYWORDS.size());
            return new ArrayList<>(DEFAULT_HOT_KEYWORDS.subList(0, resultCount));
        }
        
        Collections.sort(entries, new Comparator<Map.Entry<String, AtomicInteger>>() {
            @Override
            public int compare(Map.Entry<String, AtomicInteger> e1, Map.Entry<String, AtomicInteger> e2) {
                return Integer.compare(e2.getValue().get(), e1.getValue().get());
            }
        });
        
        List<String> result = new ArrayList<>();
        int maxCount = Math.min(count, entries.size());
        for (int i = 0; i < maxCount; i++) {
            result.add(entries.get(i).getKey());
        }
        
        return result;
    }
    
    public List<String> getSearchHistory(HttpSession session) {
        if (session == null) {
            return Collections.emptyList();
        }
        
        @SuppressWarnings("unchecked")
        List<String> history = (List<String>) session.getAttribute(SEARCH_HISTORY_KEY);
        
        if (history == null) {
            return Collections.emptyList();
        }
        
        return new ArrayList<>(history);
    }
    
    private void saveSearchHistory(String keyword, HttpSession session) {
        if (session == null || keyword == null || keyword.trim().isEmpty()) {
            return;
        }
        
        @SuppressWarnings("unchecked")
        List<String> history = (List<String>) session.getAttribute(SEARCH_HISTORY_KEY);
        
        if (history == null) {
            history = new ArrayList<>();
        }
        
        Set<String> uniqueHistory = new LinkedHashSet<>(history);
        uniqueHistory.remove(keyword);
        
        List<String> newHistory = new ArrayList<>();
        newHistory.add(keyword);
        newHistory.addAll(uniqueHistory);
        
        if (newHistory.size() > MAX_HISTORY_SEARCHES) {
            newHistory = newHistory.subList(0, MAX_HISTORY_SEARCHES);
        }
        
        session.setAttribute(SEARCH_HISTORY_KEY, newHistory);
    }
    
    public void clearSearchHistory(HttpSession session) {
        if (session != null) {
            session.removeAttribute(SEARCH_HISTORY_KEY);
        }
    }
    
    public List<String> getRelatedSearches(String keyword, int count) {
        if (keyword == null || keyword.trim().isEmpty() || count <= 0) {
            return Collections.emptyList();
        }
        
        String searchKeyword = keyword.trim().toLowerCase();
        List<String> relatedSearches = new ArrayList<>();
        
        for (String hotKeyword : DEFAULT_HOT_KEYWORDS) {
            if (hotKeyword.contains(searchKeyword) || searchKeyword.contains(hotKeyword)) {
                if (!hotKeyword.equals(searchKeyword)) {
                    relatedSearches.add(hotKeyword);
                }
            }
        }
        
        if (relatedSearches.size() < count) {
            List<Product> activeProducts = productDao.findByStatus(Constants.ProductStatus.ACTIVE);
            for (Product product : activeProducts) {
                if (product.getName() != null) {
                    String productName = product.getName().toLowerCase();
                    if (productName.contains(searchKeyword) || searchKeyword.contains(productName)) {
                        if (!relatedSearches.contains(product.getName())) {
                            relatedSearches.add(product.getName());
                        }
                    }
                }
            }
        }
        
        if (relatedSearches.size() > count) {
            relatedSearches = relatedSearches.subList(0, count);
        }
        
        return relatedSearches;
    }
    
    public List<Product> getRecommendedProductsForSearch(String keyword, int count) {
        if (keyword == null || keyword.trim().isEmpty() || count <= 0) {
            return Collections.emptyList();
        }
        
        String searchKeyword = keyword.trim().toLowerCase();
        List<Product> activeProducts = productDao.findByStatus(Constants.ProductStatus.ACTIVE);
        List<Product> recommendedProducts = new ArrayList<>();
        
        for (Product product : activeProducts) {
            boolean match = false;
            
            if (product.getName() != null && product.getName().toLowerCase().contains(searchKeyword)) {
                match = true;
            } else if (product.getDescription() != null && product.getDescription().toLowerCase().contains(searchKeyword)) {
                match = true;
            } else if (product.getCategory() != null && product.getCategory().toLowerCase().contains(searchKeyword)) {
                match = true;
            }
            
            if (match) {
                recommendedProducts.add(product);
            }
        }
        
        Collections.sort(recommendedProducts, new Comparator<Product>() {
            @Override
            public int compare(Product p1, Product p2) {
                return Integer.compare(p2.getSold(), p1.getSold());
            }
        });
        
        if (recommendedProducts.size() > count) {
            recommendedProducts = recommendedProducts.subList(0, count);
        }
        
        return recommendedProducts;
    }
    
    public Map<String, Object> getSearchRecommendations(String currentKeyword, HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        
        result.put("hotSearches", getHotSearches(8));
        result.put("searchHistory", getSearchHistory(session));
        result.put("relatedSearches", getRelatedSearches(currentKeyword, 6));
        
        return result;
    }
}
