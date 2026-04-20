<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>我的订单 - 团购网</title>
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

        .page-header {
            padding: 25px 0;
        }

        .page-title {
            font-size: 22px;
            font-weight: 600;
            color: #333;
        }

        .order-tabs {
            background: #fff;
            border-radius: 12px;
            padding: 0 20px;
            margin-bottom: 20px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.03);
        }

        .tabs-list {
            display: flex;
            gap: 40px;
        }

        .tab-item {
            padding: 20px 0;
            font-size: 15px;
            color: #666;
            cursor: pointer;
            position: relative;
            transition: all 0.3s ease;
        }

        .tab-item:hover {
            color: #ff5000;
        }

        .tab-item.active {
            color: #ff5000;
            font-weight: 600;
        }

        .tab-item.active::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 40px;
            height: 3px;
            background: linear-gradient(135deg, #ff5000, #ff6b81);
            border-radius: 2px;
        }

        .order-card {
            background: #fff;
            border-radius: 12px;
            margin-bottom: 15px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.03);
            overflow: hidden;
        }

        .order-header {
            background: #fafafa;
            padding: 15px 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #f0f0f0;
        }

        .order-info {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .order-no {
            color: #999;
            font-size: 13px;
        }

        .order-no strong {
            color: #333;
            font-weight: 500;
        }

        .order-time {
            color: #999;
            font-size: 13px;
        }

        .order-status {
            padding: 6px 16px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 500;
        }

        .status-pending {
            background: #fff3e0;
            color: #ff5000;
        }

        .status-paid {
            background: #e3f2fd;
            color: #1976d2;
        }

        .status-completed {
            background: #e8f5e9;
            color: #388e3c;
        }

        .status-cancelled {
            background: #f5f5f5;
            color: #999;
        }

        .order-content {
            padding: 25px;
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .product-image {
            width: 100px;
            height: 100px;
            background: linear-gradient(135deg, #f8f8f8, #e8e8e8);
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .product-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            border-radius: 8px;
        }

        .product-image-placeholder {
            color: #ccc;
            font-size: 32px;
        }

        .product-info {
            flex: 1;
        }

        .product-name {
            font-size: 15px;
            color: #333;
            font-weight: 500;
            margin-bottom: 10px;
            line-height: 1.5;
        }

        .product-name:hover {
            color: #ff5000;
        }

        .product-details {
            display: flex;
            align-items: baseline;
            gap: 20px;
        }

        .product-price {
            color: #ff5000;
            font-size: 20px;
            font-weight: 700;
        }

        .product-price::before {
            content: '¥';
            font-size: 14px;
        }

        .product-quantity {
            color: #999;
            font-size: 14px;
        }

        .product-quantity span {
            color: #666;
            font-weight: 500;
        }

        .order-total {
            text-align: right;
            padding: 0 25px 15px;
        }

        .total-label {
            color: #999;
            font-size: 13px;
            margin-right: 10px;
        }

        .total-price {
            color: #ff5000;
            font-size: 22px;
            font-weight: 700;
        }

        .total-price::before {
            content: '¥';
            font-size: 14px;
        }

        .order-actions {
            padding: 15px 25px;
            border-top: 1px solid #f5f5f5;
            display: flex;
            justify-content: flex-end;
            gap: 12px;
        }

        .btn {
            padding: 10px 24px;
            font-size: 14px;
            font-weight: 500;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-primary {
            background: linear-gradient(135deg, #ff5000, #ff6b81);
            color: #fff;
            box-shadow: 0 4px 12px rgba(255, 80, 0, 0.3);
        }

        .btn-primary:hover:not(:disabled) {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(255, 80, 0, 0.4);
        }

        .btn-primary:disabled {
            background: #ccc;
            cursor: not-allowed;
            box-shadow: none;
        }

        .btn-secondary {
            background: #fff;
            color: #666;
            border: 1px solid #ddd;
        }

        .btn-secondary:hover:not(:disabled) {
            border-color: #ff5000;
            color: #ff5000;
        }

        .btn-secondary:disabled {
            background: #f5f5f5;
            cursor: not-allowed;
        }

        .btn-success {
            background: #388e3c;
            color: #fff;
        }

        .btn-success:hover:not(:disabled) {
            background: #4caf50;
        }

        .btn-success:disabled {
            background: #ccc;
            cursor: not-allowed;
        }

        .empty-state {
            background: #fff;
            border-radius: 12px;
            padding: 80px 20px;
            text-align: center;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.03);
        }

        .empty-icon {
            font-size: 80px;
            margin-bottom: 20px;
            color: #ddd;
        }

        .empty-text {
            font-size: 16px;
            color: #999;
            margin-bottom: 30px;
        }

        .btn-large {
            padding: 12px 40px;
            font-size: 15px;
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

        .pagination-wrapper {
            background: #fff;
            border-radius: 12px;
            padding: 20px;
            margin-top: 20px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.03);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .pagination-info {
            color: #999;
            font-size: 14px;
        }

        .pagination-info strong {
            color: #ff5000;
            font-weight: 600;
        }

        .pagination {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .pagination a, .pagination span {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 36px;
            height: 36px;
            padding: 0 12px;
            border-radius: 6px;
            font-size: 14px;
            transition: all 0.3s ease;
        }

        .pagination a {
            color: #666;
            background: #f5f5f5;
            text-decoration: none;
        }

        .pagination a:hover {
            background: #fff5f0;
            color: #ff5000;
        }

        .pagination .page-active {
            background: linear-gradient(135deg, #ff5000, #ff6b81);
            color: #fff;
            font-weight: 500;
        }

        .pagination .page-disabled {
            color: #ccc;
            background: #fafafa;
            cursor: not-allowed;
        }

        .pagination .page-ellipsis {
            color: #999;
            cursor: default;
        }

        .btn-loading {
            position: relative;
            pointer-events: none;
        }

        .btn-loading::before {
            content: '';
            display: inline-block;
            width: 14px;
            height: 14px;
            border: 2px solid #fff;
            border-top-color: transparent;
            border-radius: 50%;
            animation: spin 0.8s linear infinite;
            margin-right: 8px;
            vertical-align: middle;
        }

        @keyframes spin {
            to {
                transform: rotate(360deg);
            }
        }

        .action-form {
            display: inline;
        }

        .recommendation-section {
            margin-top: 30px;
        }

        .recommendation-header {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
        }

        .recommendation-title {
            font-size: 18px;
            font-weight: 600;
            color: #333;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .recommendation-title::before {
            content: '';
            display: inline-block;
            width: 4px;
            height: 18px;
            background: linear-gradient(180deg, #ff5000, #ff6b81);
            border-radius: 2px;
        }

        .recommendation-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
            gap: 20px;
        }

        .recommendation-card {
            background: #fff;
            border-radius: 12px;
            overflow: hidden;
            transition: all 0.3s ease;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }

        .recommendation-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.12);
        }

        .recommendation-image {
            height: 180px;
            background: linear-gradient(135deg, #f5f5f5, #e8e8e8);
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }

        .recommendation-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }

        .recommendation-card:hover .recommendation-image img {
            transform: scale(1.05);
        }

        .recommendation-discount {
            position: absolute;
            top: 10px;
            left: 10px;
            background: linear-gradient(135deg, #ff5000, #ff6b81);
            color: #fff;
            padding: 4px 10px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 500;
        }

        .recommendation-info {
            padding: 14px;
        }

        .recommendation-name {
            font-size: 14px;
            color: #333;
            line-height: 1.5;
            margin-bottom: 10px;
            height: 42px;
            overflow: hidden;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
        }

        .recommendation-price-row {
            display: flex;
            align-items: baseline;
            gap: 8px;
            margin-bottom: 10px;
        }

        .recommendation-price {
            font-size: 20px;
            font-weight: 700;
            color: #ff5000;
        }

        .recommendation-price::before {
            content: '¥';
            font-size: 12px;
        }

        .recommendation-original {
            font-size: 12px;
            color: #999;
            text-decoration: line-through;
        }

        .recommendation-stats {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 10px;
            border-top: 1px solid #f5f5f5;
            font-size: 12px;
            color: #999;
        }

        .recommendation-sold {
            color: #ff5000;
            font-weight: 500;
        }

        .recommendation-btn {
            display: block;
            text-align: center;
            padding: 10px;
            background: linear-gradient(135deg, #ff5000, #ff6b81);
            color: #fff;
            border-radius: 0 0 12px 12px;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s ease;
            text-decoration: none;
        }

        .recommendation-btn:hover {
            background: linear-gradient(135deg, #ff6b81, #ff5000);
            color: #fff;
        }

        .recommendation-empty {
            display: none;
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
        <div class="page-header">
            <h2 class="page-title">我的订单</h2>
        </div>

        <c:if test="${not empty success}">
            <div class="success-msg">
                <span>✅</span>
                ${success}
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="error-msg">
                <span>⚠️</span>
                ${error}
            </div>
        </c:if>

        <div class="order-tabs">
            <div class="tabs-list">
                <div class="tab-item active">全部订单</div>
            </div>
        </div>

        <c:if test="${not empty orders}">
            <c:forEach items="${orders}" var="order">
                <div class="order-card" id="order-${order.id}">
                    <div class="order-header">
                        <div class="order-info">
                            <span class="order-no">订单号：<strong>${order.orderNo}</strong></span>
                            <span class="order-time"><fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm:ss" /></span>
                        </div>
                        <div>
                            <c:choose>
                                <c:when test="${order.status == 0}">
                                    <span class="order-status status-pending">待支付</span>
                                </c:when>
                                <c:when test="${order.status == 1}">
                                    <span class="order-status status-paid">已支付</span>
                                </c:when>
                                <c:when test="${order.status == 2}">
                                    <span class="order-status status-completed">已完成</span>
                                </c:when>
                                <c:when test="${order.status == 3}">
                                    <span class="order-status status-cancelled">已取消</span>
                                </c:when>
                            </c:choose>
                        </div>
                    </div>

                    <div class="order-content">
                        <div class="product-image">
                            <div class="product-image-placeholder">📷</div>
                        </div>
                        <div class="product-info">
                            <div class="product-name">商品ID：${order.productId}（团购商品）</div>
                            <div class="product-details">
                                <span class="product-price">${order.price}</span>
                                <span class="product-quantity">x <span>${order.quantity}</span></span>
                            </div>
                        </div>
                    </div>

                    <div class="order-total">
                        <span class="total-label">订单合计：</span>
                        <span class="total-price">${order.totalPrice}</span>
                    </div>

                    <div class="order-actions">
                        <c:choose>
                            <c:when test="${order.status == 0}">
                                <form action="${pageContext.request.contextPath}/order" method="post" class="action-form" onsubmit="return handleAction(this, 'pay', ${order.id})">
                                    <input type="hidden" name="action" value="pay">
                                    <input type="hidden" name="orderId" value="${order.id}">
                                    <button type="submit" class="btn btn-primary" id="btn-pay-${order.id}">立即支付</button>
                                </form>
                                <form action="${pageContext.request.contextPath}/order" method="post" class="action-form" onsubmit="return handleAction(this, 'cancel', ${order.id})">
                                    <input type="hidden" name="action" value="cancel">
                                    <input type="hidden" name="orderId" value="${order.id}">
                                    <button type="submit" class="btn btn-secondary" id="btn-cancel-${order.id}" onclick="return confirm('确定要取消该订单吗？')">取消订单</button>
                                </form>
                            </c:when>
                            <c:when test="${order.status == 1}">
                                <form action="${pageContext.request.contextPath}/order" method="post" class="action-form" onsubmit="return handleAction(this, 'complete', ${order.id})">
                                    <input type="hidden" name="action" value="complete">
                                    <input type="hidden" name="orderId" value="${order.id}">
                                    <button type="submit" class="btn btn-success" id="btn-complete-${order.id}" onclick="return confirm('确定已收到商品吗？')">确认收货</button>
                                </form>
                            </c:when>
                            <c:when test="${order.status == 2}">
                                <span style="color: #388e3c; padding: 10px 24px;">✓ 订单已完成</span>
                            </c:when>
                            <c:when test="${order.status == 3}">
                                <span style="color: #999; padding: 10px 24px;">订单已取消</span>
                            </c:when>
                        </c:choose>
                    </div>
                </div>
            </c:forEach>

            <c:if test="${not empty pageResult and pageResult.totalPages > 1}">
                <div class="pagination-wrapper">
                    <div class="pagination-info">
                        共 <strong>${pageResult.totalCount}</strong> 条订单，第 
                        <strong>${pageResult.pageNum}</strong>/<strong>${pageResult.totalPages}</strong> 页
                        <c:if test="${pageResult.totalCount > 0}">
                            ，显示第 <strong>${pageResult.startIndex}</strong>-<strong>${pageResult.endIndex}</strong> 条
                        </c:if>
                    </div>
                    <div class="pagination">
                        <c:choose>
                            <c:when test="${pageResult.hasPrevious}">
                                <a href="${pageContext.request.contextPath}/order?page=${pageResult.pageNum - 1}">上一页</a>
                            </c:when>
                            <c:otherwise>
                                <span class="page-disabled">上一页</span>
                            </c:otherwise>
                        </c:choose>

                        <c:forEach items="${pageResult.pageNumbers}" var="pageNum">
                            <c:choose>
                                <c:when test="${pageNum == pageResult.pageNum}">
                                    <span class="page-active">${pageNum}</span>
                                </c:when>
                                <c:otherwise>
                                    <a href="${pageContext.request.contextPath}/order?page=${pageNum}">${pageNum}</a>
                                </c:otherwise>
                            </c:choose>
                        </c:forEach>

                        <c:choose>
                            <c:when test="${pageResult.hasNext}">
                                <a href="${pageContext.request.contextPath}/order?page=${pageResult.pageNum + 1}">下一页</a>
                            </c:when>
                            <c:otherwise>
                                <span class="page-disabled">下一页</span>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </c:if>
        </c:if>

        <c:if test="${empty orders}">
            <div class="empty-state">
                <div class="empty-icon">📋</div>
                <div class="empty-text">您还没有任何订单哦~</div>
                <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-primary btn-large">去逛逛</a>
            </div>
        </c:if>

        <c:if test="${not empty recommendedProducts}">
            <div class="recommendation-section">
                <div class="recommendation-header">
                    <h3 class="recommendation-title">
                        <span>猜你喜欢</span>
                        <span style="font-size:12px; color:#999; font-weight:normal;">根据您的购物偏好推荐</span>
                    </h3>
                </div>
                <div class="recommendation-grid">
                    <c:forEach items="${recommendedProducts}" var="product">
                        <a href="${pageContext.request.contextPath}/product?id=${product.id}" class="recommendation-card">
                            <div class="recommendation-image">
                                <c:set var="discount" value="${(1 - product.price.doubleValue()/product.originalPrice.doubleValue()) * 10}" />
                                <c:if test="${discount >= 3}">
                                    <div class="recommendation-discount">
                                        <fmt:formatNumber value="${discount}" maxFractionDigits="0" />折
                                    </div>
                                </c:if>
                                <c:choose>
                                    <c:when test="${not empty product.image}">
                                        <img src="${product.image}" alt="${product.name}">
                                    </c:when>
                                    <c:otherwise>
                                        <div style="color: #ccc; font-size: 40px;">📷</div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="recommendation-info">
                                <div class="recommendation-name">${product.name}</div>
                                <div class="recommendation-price-row">
                                    <span class="recommendation-price">${product.price}</span>
                                    <span class="recommendation-original">¥${product.originalPrice}</span>
                                </div>
                                <div class="recommendation-stats">
                                    <span class="recommendation-sold">已售 ${product.sold} 件</span>
                                    <span>库存 ${product.stock}</span>
                                </div>
                            </div>
                            <div class="recommendation-btn">立即抢购</div>
                        </a>
                    </c:forEach>
                </div>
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
        var processingOrders = {};

        function handleAction(form, action, orderId) {
            if (processingOrders[orderId]) {
                return false;
            }

            var btnId = 'btn-' + action + '-' + orderId;
            var btn = document.getElementById(btnId);
            
            if (btn) {
                processingOrders[orderId] = true;
                
                var originalText = btn.innerText;
                var loadingText = '';
                
                switch(action) {
                    case 'pay': loadingText = '支付中...'; break;
                    case 'cancel': loadingText = '取消中...'; break;
                    case 'complete': loadingText = '确认中...'; break;
                }
                
                btn.innerText = loadingText;
                btn.disabled = true;
                btn.classList.add('btn-loading');
            }
            
            return true;
        }

        (function() {
            var pageSize = 10;
            var defaultPage = 1;
            
            var Constants = {
                OrderStatus: {
                    PENDING: 0,
                    PAID: 1,
                    COMPLETED: 2,
                    CANCELLED: 3
                },
                UserRole: {
                    USER: 0,
                    MERCHANT: 1,
                    ADMIN: 2
                }
            };
            
            window.OrderConstants = Constants;
        })();
    </script>
</body>
</html>
