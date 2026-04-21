<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${product.name} - 团购网</title>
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

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 15px;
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
            padding: 15px 0;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }

        .header-main .container {
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .logo {
            font-size: 24px;
            font-weight: bold;
            background: linear-gradient(135deg, #ff5000, #ff6b81);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .user-actions {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .user-actions a {
            color: #666;
            font-size: 13px;
            padding: 6px 12px;
            border-radius: 4px;
            transition: all 0.3s ease;
        }

        .user-actions a:hover {
            background: #fff3e0;
            color: #ff5000;
        }

        .breadcrumb {
            padding: 15px 0;
            color: #999;
            font-size: 13px;
        }

        .breadcrumb a {
            color: #666;
        }

        .breadcrumb a:hover {
            color: #ff5000;
        }

        .product-wrapper {
            background: #fff;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 2px 12px rgba(0, 0, 0, 0.05);
            margin-bottom: 30px;
        }

        .product-layout {
            display: flex;
            gap: 40px;
        }

        .product-gallery {
            width: 460px;
            flex-shrink: 0;
        }

        .product-image-main {
            width: 460px;
            height: 460px;
            background: linear-gradient(135deg, #f8f8f8, #e8e8e8);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            position: relative;
        }

        .product-image-main img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .product-image-placeholder {
            color: #ccc;
            font-size: 80px;
        }

        .product-info {
            flex: 1;
        }

        .product-title {
            font-size: 22px;
            font-weight: 600;
            color: #333;
            line-height: 1.5;
            margin-bottom: 20px;
        }

        .product-subtitle {
            color: #ff5000;
            font-size: 14px;
            margin-bottom: 20px;
        }

        .price-panel {
            background: linear-gradient(135deg, #fff9f5, #fff3e0);
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 25px;
        }

        .price-row {
            display: flex;
            align-items: baseline;
            margin-bottom: 15px;
        }

        .price-label {
            color: #999;
            font-size: 14px;
            width: 60px;
        }

        .current-price {
            color: #ff5000;
            font-size: 36px;
            font-weight: 700;
        }

        .current-price::before {
            content: '¥';
            font-size: 20px;
        }

        .original-price {
            color: #999;
            text-decoration: line-through;
            font-size: 16px;
            margin-left: 15px;
        }

        .discount-badge {
            background: linear-gradient(135deg, #ff5000, #ff6b81);
            color: #fff;
            padding: 4px 12px;
            border-radius: 4px;
            font-size: 13px;
            font-weight: 500;
            margin-left: 15px;
        }

        .sales-stats {
            display: flex;
            gap: 40px;
            padding-top: 15px;
            border-top: 1px solid rgba(255, 80, 0, 0.1);
        }

        .stat-item {
            text-align: center;
        }

        .stat-value {
            display: block;
            font-size: 20px;
            font-weight: 600;
            color: #333;
        }

        .stat-label {
            color: #999;
            font-size: 13px;
        }

        .product-meta {
            margin-bottom: 25px;
        }

        .meta-row {
            display: flex;
            align-items: center;
            padding: 12px 0;
            border-bottom: 1px solid #f5f5f5;
        }

        .meta-label {
            width: 80px;
            color: #999;
        }

        .meta-value {
            color: #333;
        }

        .stock-info {
            display: flex;
            align-items: center;
        }

        .stock-info .in-stock {
            color: #388e3c;
        }

        .stock-info .out-stock {
            color: #d32f2f;
        }

        .action-section {
            display: flex;
            align-items: center;
            gap: 20px;
            margin-top: 30px;
        }

        .quantity-wrapper {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .quantity-label {
            color: #999;
            font-size: 14px;
        }

        .quantity-control {
            display: flex;
            align-items: center;
            border: 2px solid #f0f0f0;
            border-radius: 8px;
            overflow: hidden;
        }

        .quantity-btn {
            width: 40px;
            height: 40px;
            border: none;
            background: #fafafa;
            color: #666;
            font-size: 18px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .quantity-btn:hover {
            background: #fff3e0;
            color: #ff5000;
        }

        .quantity-btn:disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }

        .quantity-input {
            width: 60px;
            height: 40px;
            border: none;
            text-align: center;
            font-size: 16px;
            font-weight: 600;
            color: #333;
        }

        .quantity-input:focus {
            outline: none;
        }

        .btn-group {
            display: flex;
            gap: 15px;
        }

        .btn {
            padding: 14px 40px;
            font-size: 16px;
            font-weight: 600;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-primary {
            background: linear-gradient(135deg, #ff5000, #ff6b81);
            color: #fff;
            box-shadow: 0 4px 12px rgba(255, 80, 0, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(255, 80, 0, 0.4);
        }

        .btn-secondary {
            background: #fff;
            color: #ff5000;
            border: 2px solid #ff5000;
        }

        .btn-secondary:hover {
            background: #fff9f5;
        }

        .btn-disabled {
            background: #ccc;
            color: #fff;
            cursor: not-allowed;
            box-shadow: none;
        }

        .btn-disabled:hover {
            transform: none;
        }

        .description-section {
            background: #fff;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 2px 12px rgba(0, 0, 0, 0.05);
        }

        .section-title {
            font-size: 18px;
            font-weight: 600;
            color: #333;
            padding-bottom: 15px;
            border-bottom: 2px solid #ff5000;
            display: inline-block;
            margin-bottom: 20px;
        }

        .description-content {
            color: #666;
            line-height: 2;
            font-size: 15px;
        }

        .empty-state {
            text-align: center;
            padding: 80px 20px;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 2px 12px rgba(0, 0, 0, 0.05);
        }

        .empty-state p {
            font-size: 16px;
            color: #999;
            margin-bottom: 20px;
        }

        .error-msg {
            background: #fff2f0;
            border: 1px solid #ffccc7;
            color: #ff4d4f;
            padding: 15px 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .success-msg {
            background: #f6ffed;
            border: 1px solid #b7eb8f;
            color: #52c41a;
            padding: 15px 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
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
            min-width: 140px;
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
            padding: 8px 18px !important;
            border-radius: 20px !important;
            font-weight: 500 !important;
        }

        .login-btn:hover {
            background: linear-gradient(135deg, #ff6b81, #ff5000) !important;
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
                                </c:choose>
                                <a href="${pageContext.request.contextPath}/logout">退出登录</a>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/jsp/login.jsp" class="login-btn">登录</a>
                        <a href="${pageContext.request.contextPath}/jsp/register.jsp">免费注册</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <div class="header-main">
        <div class="container">
            <div class="logo">团购网</div>
            <div class="user-actions">
                <a href="${pageContext.request.contextPath}/index.jsp">首页</a>
                <a href="${pageContext.request.contextPath}/forum.jsp">论坛</a>
            </div>
        </div>
    </div>

    <div class="container">
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/index.jsp">首页</a>
            <c:if test="${not empty product}">
                <span> / </span>
                <c:if test="${not empty product.category}">
                    <a href="${pageContext.request.contextPath}/product?category=${product.category}">${product.category}</a>
                    <span> / </span>
                </c:if>
                <span>商品详情</span>
            </c:if>
        </div>

        <c:if test="${not empty product}">
            <c:if test="${not empty error}">
                <div class="error-msg">
                    <span>⚠️</span>
                    ${error}
                </div>
            </c:if>

            <div class="product-wrapper">
                <div class="product-layout">
                    <div class="product-gallery">
                        <div class="product-image-main">
                            <c:choose>
                                <c:when test="${not empty product.image}">
                                    <img src="${product.image}" alt="${product.name}">
                                </c:when>
                                <c:otherwise>
                                    <div class="product-image-placeholder">📷</div>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>

                    <div class="product-info">
                        <h1 class="product-title">${product.name}</h1>
                        <p class="product-subtitle">🔥 超值团购，限时抢购！</p>

                        <div class="price-panel">
                            <div class="price-row">
                                <span class="price-label">团购价</span>
                                <span class="current-price">${product.price}</span>
                                <span class="original-price">¥${product.originalPrice}</span>
                                <c:if test="${product.originalPrice > product.price}">
                                    <c:set var="discount" value="${(1 - product.price.doubleValue()/product.originalPrice.doubleValue()) * 10}" />
                                    <span class="discount-badge">
                                        <fmt:formatNumber value="${discount}" maxFractionDigits="0" />折
                                    </span>
                                </c:if>
                            </div>
                            <div class="sales-stats">
                                <div class="stat-item">
                                    <span class="stat-value">${product.sold}</span>
                                    <span class="stat-label">已售件数</span>
                                </div>
                                <div class="stat-item">
                                    <span class="stat-value">${product.stock}</span>
                                    <span class="stat-label">库存数量</span>
                                </div>
                            </div>
                        </div>

                        <div class="product-meta">
                            <div class="meta-row">
                                <span class="meta-label">商品分类</span>
                                <span class="meta-value">${product.category}</span>
                            </div>
                            <div class="meta-row">
                                <span class="meta-label">库存状态</span>
                                <span class="meta-value stock-info">
                                    <c:choose>
                                        <c:when test="${product.stock > 0}">
                                            <span class="in-stock">✅ 有货</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="out-stock">❌ 已售罄</span>
                                        </c:otherwise>
                                    </c:choose>
                                </span>
                            </div>
                        </div>

                        <c:if test="${product.stock > 0}">
                            <form action="${pageContext.request.contextPath}/order" method="post">
                                <input type="hidden" name="action" value="create">
                                <input type="hidden" name="productId" value="${product.id}">

                                <div class="action-section">
                                    <div class="quantity-wrapper">
                                        <span class="quantity-label">购买数量</span>
                                        <div class="quantity-control">
                                            <button type="button" class="quantity-btn" onclick="changeQuantity(-1)">-</button>
                                            <input type="number" name="quantity" id="quantity" class="quantity-input" value="1" min="1" max="${product.stock}" readonly>
                                            <button type="button" class="quantity-btn" onclick="changeQuantity(1)">+</button>
                                        </div>
                                    </div>

                                    <div class="btn-group">
                                        <button type="submit" class="btn btn-primary">立即抢购</button>
                                        <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-secondary">返回首页</a>
                                    </div>
                                </div>
                            </form>
                        </c:if>

                        <c:if test="${product.stock <= 0}">
                            <div class="error-msg">
                                <span>😔</span>
                                该商品已售罄，下次早点来哦~
                            </div>
                            <div style="margin-top: 20px;">
                                <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-secondary">去逛逛其他商品</a>
                            </div>
                        </c:if>
                    </div>
                </div>
            </div>

            <c:if test="${not empty product.description}">
                <div class="description-section">
                    <h3 class="section-title">商品详情</h3>
                    <div class="description-content">
                        ${product.description}
                    </div>
                </div>
            </c:if>
        </c:if>

        <c:if test="${empty product}">
            <div class="empty-state">
                <p>😔 商品不存在或已下架</p>
                <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-primary">返回首页</a>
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
        function changeQuantity(delta) {
            var input = document.getElementById('quantity');
            var current = parseInt(input.value);
            var max = parseInt(input.getAttribute('max'));
            var min = parseInt(input.getAttribute('min'));
            var newVal = current + delta;
            if (newVal >= min && newVal <= max) {
                input.value = newVal;
            }
        }
    </script>
</body>
</html>
