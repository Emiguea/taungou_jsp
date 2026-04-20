package com.taungou.service;

import com.taungou.constant.Constants;
import com.taungou.dao.OrderDao;
import com.taungou.dao.OrderDaoImpl;
import com.taungou.dao.ProductDao;
import com.taungou.dao.ProductDaoImpl;
import com.taungou.entity.Order;
import com.taungou.entity.Product;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

public class RecommendationService {
    private ProductDao productDao = new ProductDaoImpl();
    private OrderDao orderDao = new OrderDaoImpl();

    private static final int RECOMMEND_COUNT = 4;
    private static final int HOT_RECOMMEND_COUNT = 8;

    public List<Product> getRecommendationsForUser(int userId) {
        Set<Integer> excludedProductIds = new HashSet<>();
        Set<String> userCategories = new HashSet<>();

        List<Order> userOrders = orderDao.findByUserId(userId);
        for (Order order : userOrders) {
            excludedProductIds.add(order.getProductId());
            Product product = productDao.findById(order.getProductId());
            if (product != null && product.getCategory() != null) {
                userCategories.add(product.getCategory());
            }
        }

        List<Product> categoryRecommendations = new ArrayList<>();
        for (String category : userCategories) {
            List<Product> categoryProducts = productDao.findByCategory(category);
            for (Product product : categoryProducts) {
                if (!excludedProductIds.contains(product.getId())) {
                    categoryRecommendations.add(product);
                }
            }
        }

        Collections.sort(categoryRecommendations, new Comparator<Product>() {
            @Override
            public int compare(Product p1, Product p2) {
                return p2.getSold() - p1.getSold();
            }
        });

        if (categoryRecommendations.size() >= RECOMMEND_COUNT) {
            return categoryRecommendations.subList(0, RECOMMEND_COUNT);
        }

        List<Product> recommendations = new ArrayList<>(categoryRecommendations);

        List<Product> hotProducts = getHotProducts(HOT_RECOMMEND_COUNT);
        for (Product product : hotProducts) {
            if (!excludedProductIds.contains(product.getId())) {
                boolean alreadyAdded = false;
                for (Product p : recommendations) {
                    if (p.getId() == product.getId()) {
                        alreadyAdded = true;
                        break;
                    }
                }
                if (!alreadyAdded) {
                    recommendations.add(product);
                }
                if (recommendations.size() >= RECOMMEND_COUNT) {
                    break;
                }
            }
        }

        return recommendations;
    }

    public List<Product> getHotProducts(int count) {
        List<Product> activeProducts = productDao.findByStatus(Constants.ProductStatus.ACTIVE);
        
        Collections.sort(activeProducts, new Comparator<Product>() {
            @Override
            public int compare(Product p1, Product p2) {
                int soldCompare = p2.getSold() - p1.getSold();
                if (soldCompare != 0) {
                    return soldCompare;
                }
                if (p1.getCreateTime() != null && p2.getCreateTime() != null) {
                    return p2.getCreateTime().compareTo(p1.getCreateTime());
                }
                return 0;
            }
        });

        if (activeProducts.size() > count) {
            return activeProducts.subList(0, count);
        }
        return activeProducts;
    }

    public List<Product> getSimilarProducts(int productId, int count) {
        Product product = productDao.findById(productId);
        if (product == null || product.getCategory() == null) {
            return getHotProducts(count);
        }

        List<Product> categoryProducts = productDao.findByCategory(product.getCategory());
        List<Product> similarProducts = new ArrayList<>();

        for (Product p : categoryProducts) {
            if (p.getId() != productId) {
                similarProducts.add(p);
            }
        }

        Collections.sort(similarProducts, new Comparator<Product>() {
            @Override
            public int compare(Product p1, Product p2) {
                return p2.getSold() - p1.getSold();
            }
        });

        if (similarProducts.size() >= count) {
            return similarProducts.subList(0, count);
        }

        List<Product> hotProducts = getHotProducts(count * 2);
        for (Product p : hotProducts) {
            if (p.getId() != productId) {
                boolean alreadyAdded = false;
                for (Product sp : similarProducts) {
                    if (sp.getId() == p.getId()) {
                        alreadyAdded = true;
                        break;
                    }
                }
                if (!alreadyAdded) {
                    similarProducts.add(p);
                }
                if (similarProducts.size() >= count) {
                    break;
                }
            }
        }

        return similarProducts.size() > count ? similarProducts.subList(0, count) : similarProducts;
    }

    public List<Product> getNewProducts(int count) {
        List<Product> activeProducts = productDao.findByStatus(Constants.ProductStatus.ACTIVE);
        
        Collections.sort(activeProducts, new Comparator<Product>() {
            @Override
            public int compare(Product p1, Product p2) {
                if (p1.getCreateTime() == null && p2.getCreateTime() == null) {
                    return 0;
                }
                if (p1.getCreateTime() == null) {
                    return 1;
                }
                if (p2.getCreateTime() == null) {
                    return -1;
                }
                return p2.getCreateTime().compareTo(p1.getCreateTime());
            }
        });

        if (activeProducts.size() > count) {
            return activeProducts.subList(0, count);
        }
        return activeProducts;
    }

    public List<Product> getDiscountedProducts(int count) {
        List<Product> activeProducts = productDao.findByStatus(Constants.ProductStatus.ACTIVE);
        List<Product> discountedProducts = new ArrayList<>();

        for (Product product : activeProducts) {
            if (product.getOriginalPrice() != null && product.getPrice() != null) {
                if (product.getOriginalPrice().compareTo(product.getPrice()) > 0) {
                    discountedProducts.add(product);
                }
            }
        }

        Collections.sort(discountedProducts, new Comparator<Product>() {
            @Override
            public int compare(Product p1, Product p2) {
                double discount1 = 0;
                double discount2 = 0;
                
                if (p1.getOriginalPrice() != null && p1.getOriginalPrice().doubleValue() > 0) {
                    discount1 = 1 - (p1.getPrice().doubleValue() / p1.getOriginalPrice().doubleValue());
                }
                if (p2.getOriginalPrice() != null && p2.getOriginalPrice().doubleValue() > 0) {
                    discount2 = 1 - (p2.getPrice().doubleValue() / p2.getOriginalPrice().doubleValue());
                }
                
                return Double.compare(discount2, discount1);
            }
        });

        if (discountedProducts.size() > count) {
            return discountedProducts.subList(0, count);
        }
        return discountedProducts;
    }
}
