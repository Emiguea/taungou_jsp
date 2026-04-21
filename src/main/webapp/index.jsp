<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>团购网 - 品质生活，实惠团购</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
            background-color: #f5f5f5;
            color: #333;
            font-size: 14px;
        }

        a {
            text-decoration: none;
            color: #333;
            transition: color 0.3s ease;
        }

        a:hover {
            color: #ff5000;
        }

        .top-bar {
            background: linear-gradient(to right, #ff5000, #ff6b81);
            color: #fff;
            padding: 8px 0;
            font-size: 12px;
        }

        .top-bar .container {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .top-bar a {
            color: #fff;
            margin-left: 20px;
        }

        .top-bar a:hover {
            color: #fff3e0;
        }

        .header-main {
            background: #fff;
            padding: 20px 0;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }

        .header-main .container {
            display: flex;
            align-items: center;
            gap: 60px;
        }

        .logo {
            font-size: 28px;
            font-weight: bold;
            background: linear-gradient(135deg, #ff5000, #ff6b81);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .search-wrapper {
            flex: 1;
            max-width: 600px;
        }

        .search-box {
            display: flex;
            border: 2px solid #ff5000;
            border-radius: 25px;
            overflow: hidden;
            background: #fff;
        }

        .search-box input {
            flex: 1;
            padding: 12px 20px;
            border: none;
            outline: none;
            font-size: 14px;
        }

        .search-box input::placeholder {
            color: #999;
        }

        .search-box button {
            background: linear-gradient(to right, #ff5000, #ff6b81);
            color: #fff;
            border: none;
            padding: 12px 30px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .search-box button:hover {
            background: linear-gradient(to right, #ff6b81, #ff5000);
            transform: translateY(-1px);
        }

        .user-actions {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .user-actions .welcome {
            color: #666;
        }

        .user-actions a {
            display: flex;
            align-items: center;
            gap: 5px;
            color: #666;
            font-size: 13px;
            padding: 8px 12px;
            border-radius: 4px;
            transition: all 0.3s ease;
        }

        .user-actions a:hover {
            background: #fff3e0;
            color: #ff5000;
        }

        .category-nav {
            background: #fff;
            padding: 15px 0;
            margin-bottom: 20px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.03);
        }

        .category-list {
            display: flex;
            justify-content: center;
            gap: 15px;
            flex-wrap: wrap;
        }

        .category-item {
            padding: 10px 25px;
            background: #f8f8f8;
            border-radius: 20px;
            color: #666;
            font-size: 14px;
            transition: all 0.3s ease;
            border: 1px solid transparent;
        }

        .category-item:hover {
            background: linear-gradient(135deg, #ff5000, #ff6b81);
            color: #fff;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(255, 80, 0, 0.3);
        }

        .category-item.active {
            background: linear-gradient(135deg, #ff5000, #ff6b81);
            color: #fff;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 15px;
        }

        .page-title {
            font-size: 22px;
            font-weight: 600;
            margin: 25px 0 20px;
            padding-left: 15px;
            border-left: 4px solid #ff5000;
        }

        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
            gap: 20px;
            margin-bottom: 40px;
        }

        .product-card {
            background: #fff;
            border-radius: 12px;
            overflow: hidden;
            transition: all 0.3s ease;
            box-shadow: 0 2px 12px rgba(0, 0, 0, 0.05);
        }

        .product-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 24px rgba(0, 0, 0, 0.12);
        }

        .product-image {
            height: 220px;
            background: linear-gradient(135deg, #f5f5f5, #e8e8e8);
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            position: relative;
        }

        .product-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }

        .product-card:hover .product-image img {
            transform: scale(1.05);
        }

        .product-discount {
            position: absolute;
            top: 12px;
            left: 12px;
            background: linear-gradient(135deg, #ff5000, #ff6b81);
            color: #fff;
            padding: 4px 10px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 500;
        }

        .product-info {
            padding: 16px;
        }

        .product-name {
            font-size: 14px;
            color: #333;
            line-height: 1.5;
            margin-bottom: 12px;
            height: 42px;
            overflow: hidden;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
        }

        .product-price-row {
            display: flex;
            align-items: baseline;
            gap: 8px;
            margin-bottom: 12px;
        }

        .product-price {
            font-size: 24px;
            font-weight: 700;
            color: #ff5000;
        }

        .product-price::before {
            content: '¥';
            font-size: 14px;
        }

        .product-original {
            font-size: 13px;
            color: #999;
            text-decoration: line-through;
        }

        .product-stats {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 12px;
            border-top: 1px solid #f0f0f0;
            font-size: 12px;
            color: #999;
        }

        .product-sold {
            color: #ff5000;
            font-weight: 500;
        }

        .product-buy-btn {
            margin-top: 12px;
        }

        .btn-buy {
            display: block;
            text-align: center;
            padding: 10px;
            background: linear-gradient(135deg, #ff5000, #ff6b81);
            color: #fff;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .btn-buy:hover {
            background: linear-gradient(135deg, #ff6b81, #ff5000);
            color: #fff;
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(255, 80, 0, 0.4);
        }

        .empty-state {
            text-align: center;
            padding: 80px 20px;
            background: #fff;
            border-radius: 12px;
            margin: 40px 0;
        }

        .empty-state p {
            font-size: 16px;
            color: #999;
            margin-bottom: 20px;
        }

        .empty-state a {
            display: inline-block;
            padding: 12px 30px;
            background: linear-gradient(135deg, #ff5000, #ff6b81);
            color: #fff;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s ease;
        }

        .empty-state a:hover {
            background: linear-gradient(135deg, #ff6b81, #ff5000);
            transform: translateY(-2px);
        }

        .footer {
            background: #fff;
            padding: 40px 0;
            margin-top: 60px;
            border-top: 1px solid #eee;
        }

        .footer-content {
            text-align: center;
            color: #999;
            font-size: 13px;
        }

        .user-dropdown {
            position: relative;
            display: inline-block;
        }

        .dropdown-menu {
            position: absolute;
            top: 100%;
            right: 0;
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
            min-width: 160px;
            z-index: 1000;
            display: none;
            padding: 8px 0;
        }

        .user-dropdown:hover .dropdown-menu {
            display: block;
        }

        .dropdown-menu a {
            display: block;
            padding: 10px 16px;
            color: #333;
            font-size: 13px;
            transition: all 0.2s ease;
        }

        .dropdown-menu a:hover {
            background: #fff3e0;
            color: #ff5000;
        }

        .login-btn {
            background: linear-gradient(135deg, #ff5000, #ff6b81);
            color: #fff !important;
            padding: 8px 20px !important;
            border-radius: 20px !important;
            font-weight: 500 !important;
        }

        .login-btn:hover {
            background: linear-gradient(135deg, #ff6b81, #ff5000) !important;
        }

        .register-btn {
            border: 1px solid #ff5000;
            color: #ff5000 !important;
            padding: 7px 19px !important;
            border-radius: 20px !important;
            font-weight: 500 !important;
        }

        .register-btn:hover {
            background: #fff3e0 !important;
            color: #ff5000 !important;
        }

        .search-dropdown {
            position: relative;
        }

        .search-suggestions {
            position: absolute;
            top: 100%;
            left: 0;
            right: 0;
            background: #fff;
            border: 1px solid #eee;
            border-top: none;
            border-radius: 0 0 12px 12px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            z-index: 1000;
            display: none;
            max-height: 400px;
            overflow-y: auto;
        }

        .search-suggestions.active {
            display: block;
        }

        .suggestion-group {
            padding: 12px 16px;
            border-bottom: 1px solid #f5f5f5;
        }

        .suggestion-group:last-child {
            border-bottom: none;
        }

        .suggestion-title {
            font-size: 12px;
            color: #999;
            margin-bottom: 8px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .clear-history-btn {
            color: #666;
            font-size: 12px;
            cursor: pointer;
            transition: color 0.3s;
        }

        .clear-history-btn:hover {
            color: #ff5000;
        }

        .suggestion-tags {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
        }

        .suggestion-tag {
            display: inline-block;
            padding: 6px 14px;
            background: #f8f8f8;
            border-radius: 20px;
            font-size: 13px;
            color: #666;
            cursor: pointer;
            transition: all 0.3s;
            border: 1px solid transparent;
        }

        .suggestion-tag:hover {
            background: #fff3e0;
            color: #ff5000;
            border-color: #ff5000;
        }

        .suggestion-tag.hot {
            background: linear-gradient(135deg, #fff3e0, #ffe0e0);
            color: #ff5000;
            font-weight: 500;
        }

        .suggestion-tag.history {
            background: #f5f5f5;
            color: #333;
        }

        .suggestion-tag.related {
            background: #e3f2fd;
            color: #1976d2;
        }

        .search-box {
            position: relative;
            display: flex;
            border: 2px solid #ff5000;
            border-radius: 25px;
            overflow: visible;
            background: #fff;
            z-index: 100;
        }

        .hot-search-bar {
            margin-top: 12px;
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }

        .hot-search-label {
            font-size: 12px;
            color: #ff5000;
            font-weight: 500;
        }

        .hot-search-link {
            font-size: 12px;
            color: #666;
            transition: color 0.3s;
        }

        .hot-search-link:hover {
            color: #ff5000;
        }

        .search-results-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }

        .related-searches {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .related-search-item {
            padding: 6px 14px;
            background: #fff;
            border: 1px solid #eee;
            border-radius: 20px;
            font-size: 13px;
            color: #666;
            transition: all 0.3s;
        }

        .related-search-item:hover {
            border-color: #ff5000;
            color: #ff5000;
        }

        .recommended-title {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 15px;
        }

        .recommended-title::before {
            content: '';
            display: inline-block;
            width: 4px;
            height: 18px;
            background: linear-gradient(180deg, #ff5000, #ff6b81);
            border-radius: 2px;
        }
    </style>
</head>
<body>
    <div class="top-bar">
        <div class="container">
            <div class="welcome-msg">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <span>Hi, ${sessionScope.user.username} 欢迎回来！</span>
                    </c:when>
                    <c:otherwise>
                        <span>欢迎来到团购网！品质生活，实惠团购~</span>
                    </c:otherwise>
                </c:choose>
            </div>
            <div class="user-actions">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <div class="user-dropdown">
                            <a href="#">${sessionScope.user.username} ▼</a>
                            <div class="dropdown-menu">
                                <a href="${pageContext.request.contextPath}/order">我的订单</a>
                                <c:choose>
                                    <c:when test="${sessionScope.user.role == 1}">
                                        <a href="${pageContext.request.contextPath}/merchant">商家中心</a>
                                    </c:when>
                                    <c:when test="${sessionScope.user.role == 2}">
                                        <a href="${pageContext.request.contextPath}/admin">管理后台</a>
                                    </c:when>
                                    <c:otherwise>
                                        <a href="${pageContext.request.contextPath}/jsp/merchant_apply.jsp">成为商家</a>
                                    </c:otherwise>
                                </c:choose>
                                <a href="${pageContext.request.contextPath}/logout">退出登录</a>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/jsp/login.jsp" class="login-btn">登录</a>
                        <a href="${pageContext.request.contextPath}/jsp/register.jsp" class="register-btn">免费注册</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <div class="header-main">
        <div class="container">
            <div class="logo">团购网</div>
            <div class="search-wrapper">
                <div class="search-dropdown">
                    <div class="search-box">
                        <form action="${pageContext.request.contextPath}/product" method="get" style="display: flex; width: 100%;" id="searchForm">
                            <input type="text" name="keyword" placeholder="搜索团购商品、商家..." id="searchInput" value="${fn:escapeXml(safeKeyword.original)}" autocomplete="off">
                            <button type="submit">搜索</button>
                        </form>
                    </div>
                    
                    <div class="search-suggestions" id="searchSuggestions">
                        <c:if test="${not empty searchRecommendations}">
                            <c:set var="hotSearches" value="${searchRecommendations.hotSearches}" />
                            <c:set var="searchHistory" value="${searchRecommendations.searchHistory}" />
                            <c:set var="relatedSearches" value="${searchRecommendations.relatedSearches}" />
                            
                            <c:if test="${not empty relatedSearches}">
                                <div class="suggestion-group">
                                    <div class="suggestion-title">
                                        <span>🔍 相关搜索</span>
                                    </div>
                                    <div class="suggestion-tags">
                                        <c:forEach items="${relatedSearches}" var="related" varStatus="status">
                                            <c:if test="${status.index < 6}">
                                                <span class="suggestion-tag related" data-keyword="${fn:escapeXml(related)}">${fn:escapeXml(related)}</span>
                                            </c:if>
                                        </c:forEach>
                                    </div>
                                </div>
                            </c:if>
                            
                            <c:if test="${not empty searchHistory}">
                                <div class="suggestion-group">
                                    <div class="suggestion-title">
                                        <span>📋 搜索历史</span>
                                        <span class="clear-history-btn" id="clearHistoryBtn">清空历史</span>
                                    </div>
                                    <div class="suggestion-tags">
                                        <c:forEach items="${searchHistory}" var="history" varStatus="status">
                                            <c:if test="${status.index < 8}">
                                                <span class="suggestion-tag history" data-keyword="${fn:escapeXml(history)}">${fn:escapeXml(history)}</span>
                                            </c:if>
                                        </c:forEach>
                                    </div>
                                </div>
                            </c:if>
                            
                            <c:if test="${not empty hotSearches}">
                                <div class="suggestion-group">
                                    <div class="suggestion-title">
                                        <span>🔥 热门搜索</span>
                                    </div>
                                    <div class="suggestion-tags">
                                        <c:forEach items="${hotSearches}" var="hot" varStatus="status">
                                            <c:if test="${status.index < 8}">
                                                <span class="suggestion-tag hot" data-keyword="${fn:escapeXml(hot)}">${fn:escapeXml(hot)}</span>
                                            </c:if>
                                        </c:forEach>
                                    </div>
                                </div>
                            </c:if>
                        </c:if>
                    </div>
                </div>
                
                <div class="hot-search-bar">
                    <c:if test="${empty param.keyword and not empty searchRecommendations}">
                        <c:set var="hotSearches" value="${searchRecommendations.hotSearches}" />
                        <c:if test="${not empty hotSearches}">
                            <span class="hot-search-label">🔥 热搜:</span>
                            <c:forEach items="${hotSearches}" var="hot" varStatus="status">
                                <c:if test="${status.index < 5}">
                                    <a href="${pageContext.request.contextPath}/product?keyword=${fn:escapeXml(hot)}" class="hot-search-link">
                                        <c:choose>
                                            <c:when test="${status.index == 0}">${fn:escapeXml(hot)} 🔥</c:when>
                                            <c:otherwise>${fn:escapeXml(hot)}</c:otherwise>
                                        </c:choose>
                                    </a>
                                    <c:if test="${status.index < 4 and status.index < fn:length(hotSearches) - 1}">|</c:if>
                                </c:if>
                            </c:forEach>
                        </c:if>
                    </c:if>
                    
                    <c:if test="${not empty param.keyword}">
                        <c:set var="relatedSearches" value="${searchRecommendations.relatedSearches}" />
                        <c:if test="${not empty relatedSearches}">
                            <span class="hot-search-label">💡 相关搜索:</span>
                            <c:forEach items="${relatedSearches}" var="related" varStatus="status">
                                <c:if test="${status.index < 4}">
                                    <a href="${pageContext.request.contextPath}/product?keyword=${fn:escapeXml(related)}" class="hot-search-link">${fn:escapeXml(related)}</a>
                                    <c:if test="${status.index < 3 and status.index < fn:length(relatedSearches) - 1}">|</c:if>
                                </c:if>
                            </c:forEach>
                        </c:if>
                    </c:if>
                </div>
            </div>
            <div class="user-actions">
                <a href="${pageContext.request.contextPath}/forum.jsp">
                    <span>💬</span>
                    <span>论坛</span>
                </a>
            </div>
        </div>
    </div>

    <div class="category-nav">
        <div class="container">
            <div class="category-list">
                <a href="${pageContext.request.contextPath}/index.jsp" class="category-item ${empty param.category ? 'active' : ''}">全部团购</a>
                <a href="${pageContext.request.contextPath}/product?category=美食" class="category-item ${param.category == '美食' ? 'active' : ''}">🍔 美食餐饮</a>
                <a href="${pageContext.request.contextPath}/product?category=休闲娱乐" class="category-item ${param.category == '休闲娱乐' ? 'active' : ''}">🎮 休闲娱乐</a>
                <a href="${pageContext.request.contextPath}/product?category=生活服务" class="category-item ${param.category == '生活服务' ? 'active' : ''}">🏠 生活服务</a>
                <a href="${pageContext.request.contextPath}/product?category=旅游出行" class="category-item ${param.category == '旅游出行' ? 'active' : ''}">✈️ 旅游出行</a>
                <a href="${pageContext.request.contextPath}/product?category=美容保健" class="category-item ${param.category == '美容保健' ? 'active' : ''}">💄 美容保健</a>
            </div>
        </div>
    </div>

    <div class="container">
        <h2 class="page-title">
            <c:choose>
                <c:when test="${not empty param.keyword}">搜索结果: ${fn:escapeXml(safeKeyword.original)}</c:when>
                <c:when test="${not empty param.category}">${fn:escapeXml(param.category)}</c:when>
                <c:otherwise>🔥 热门团购推荐</c:otherwise>
            </c:choose>
        </h2>

        <c:if test="${not empty products}">
            <div class="products-grid">
                <c:forEach items="${products}" var="product">
                    <div class="product-card">
                        <div class="product-image">
                            <c:if test="${product.showDiscount}">
                                <div class="product-discount">
                                    <fmt:formatNumber value="${product.discount}" maxFractionDigits="0" />折
                                </div>
                            </c:if>
                            <c:choose>
                                <c:when test="${product.hasValidImage and not empty product.image}">
                                    <img src="${fn:escapeXml(product.image)}" alt="${fn:escapeXml(product.name)}">
                                </c:when>
                                <c:otherwise>
                                    <div style="color: #ccc; font-size: 40px;">📷</div>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div class="product-info">
                            <div class="product-name">${fn:escapeXml(product.name)}</div>
                            <div class="product-price-row">
                                <span class="product-price">${product.price}</span>
                                <span class="product-original">¥${product.originalPrice}</span>
                            </div>
                            <div class="product-stats">
                                <span class="product-sold">已售 ${product.sold} 件</span>
                                <span>库存 ${product.stock}</span>
                            </div>
                            <div class="product-buy-btn">
                                <a href="${pageContext.request.contextPath}/product?id=${product.id}" class="btn-buy">立即抢购</a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:if>

        <c:if test="${empty products}">
            <div class="empty-state">
                <p>😔 暂无相关团购商品</p>
                <a href="${pageContext.request.contextPath}/index.jsp">去逛逛其他商品</a>
            </div>
        </c:if>
    </div>

    <div class="footer">
        <div class="container">
            <div class="footer-content">
                <p>© 2026 团购网 - 品质生活，实惠团购</p>
                <p style="margin-top: 10px;">技术支持：Java + JSP + Servlet + MySQL</p>
            </div>
        </div>
    </div>

    <script>
        (function() {
            var searchInput = document.getElementById('searchInput');
            var searchSuggestions = document.getElementById('searchSuggestions');
            var clearHistoryBtn = document.getElementById('clearHistoryBtn');
            var contextPath = '${pageContext.request.contextPath}';
            
            if (!searchInput || !searchSuggestions) {
                return;
            }
            
            var hasSuggestions = searchSuggestions.querySelector('.suggestion-group') !== null;
            
            searchInput.addEventListener('focus', function() {
                if (hasSuggestions) {
                    searchSuggestions.classList.add('active');
                }
            });
            
            searchInput.addEventListener('input', function() {
                if (this.value.trim().length > 0) {
                    if (hasSuggestions) {
                        searchSuggestions.classList.add('active');
                    }
                }
            });
            
            document.addEventListener('click', function(e) {
                if (!searchSuggestions.contains(e.target) && e.target !== searchInput) {
                    searchSuggestions.classList.remove('active');
                }
            });
            
            searchSuggestions.addEventListener('click', function(e) {
                var target = e.target;
                if (target.classList.contains('suggestion-tag')) {
                    var keyword = target.getAttribute('data-keyword');
                    if (keyword && keyword.trim()) {
                        window.location.href = contextPath + '/product?keyword=' + encodeURIComponent(keyword.trim());
                    }
                }
            });
            
            if (clearHistoryBtn) {
                clearHistoryBtn.addEventListener('click', function() {
                    if (confirm('确定要清空搜索历史吗？')) {
                        window.location.href = contextPath + '/product?clearHistory=true';
                    }
                });
            }
        })();
    </script>
</body>
</html>
