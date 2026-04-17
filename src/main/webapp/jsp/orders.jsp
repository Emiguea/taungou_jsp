<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>我的订单 - 团购网</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f5f5f5; }
        .header { background: #ff6700; color: white; padding: 15px 20px; display: flex; justify-content: space-between; align-items: center; }
        .header h1 { font-size: 24px; }
        .nav a { color: white; text-decoration: none; margin-left: 20px; }
        .nav a:hover { text-decoration: underline; }
        .container { max-width: 1200px; margin: 20px auto; padding: 0 20px; }
        .page-title { font-size: 24px; color: #333; margin-bottom: 20px; }
        .orders-list { background: white; border-radius: 5px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        .order-item { border-bottom: 1px solid #eee; padding: 20px; }
        .order-item:last-child { border-bottom: none; }
        .order-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 15px; padding-bottom: 10px; border-bottom: 1px solid #f5f5f5; }
        .order-info { color: #666; }
        .order-info span { margin-right: 20px; }
        .order-status { padding: 3px 10px; border-radius: 3px; font-size: 14px; }
        .status-0 { background: #fff3e0; color: #ff6700; }
        .status-1 { background: #e3f2fd; color: #1976d2; }
        .status-2 { background: #e8f5e9; color: #388e3c; }
        .status-3 { background: #ffebee; color: #d32f2f; }
        .order-content { display: flex; gap: 20px; }
        .order-image { width: 100px; height: 100px; background: #eee; display: flex; align-items: center; justify-content: center; color: #999; border-radius: 5px; }
        .order-details { flex: 1; }
        .order-product-name { font-size: 16px; color: #333; margin-bottom: 10px; }
        .order-price { color: #ff6700; font-size: 18px; font-weight: bold; }
        .order-quantity { color: #666; margin-left: 20px; }
        .order-actions { display: flex; gap: 10px; align-items: center; }
        .btn { padding: 8px 20px; border: none; border-radius: 3px; cursor: pointer; text-decoration: none; display: inline-block; font-size: 14px; }
        .btn-primary { background: #ff6700; color: white; }
        .btn-primary:hover { background: #ff8c33; }
        .btn-secondary { background: #f5f5f5; color: #333; border: 1px solid #ddd; }
        .btn-secondary:hover { background: #e0e0e0; }
        .btn-success { background: #388e3c; color: white; }
        .btn-success:hover { background: #4caf50; }
        .empty-orders { text-align: center; padding: 50px; color: #999; }
        .success { color: #388e3c; text-align: center; margin-bottom: 20px; padding: 10px; background: #e8f5e9; border-radius: 4px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>团购网</h1>
        <div class="nav">
            <a href="${pageContext.request.contextPath}/index.jsp">首页</a>
            <a href="${pageContext.request.contextPath}/forum.jsp">论坛</a>
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <span>欢迎, ${sessionScope.user.username}</span>
                    <c:choose>
                        <c:when test="${sessionScope.user.role == 1}">
                            <a href="${pageContext.request.contextPath}/merchant">商家中心</a>
                        </c:when>
                        <c:when test="${sessionScope.user.role == 2}">
                            <a href="${pageContext.request.contextPath}/admin">管理后台</a>
                        </c:when>
                    </c:choose>
                    <a href="${pageContext.request.contextPath}/logout">退出</a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/jsp/login.jsp">登录</a>
                    <a href="${pageContext.request.contextPath}/jsp/register.jsp">注册</a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <div class="container">
        <h2 class="page-title">我的订单</h2>
        <c:if test="${not empty success}">
            <div class="success">${success}</div>
        </c:if>
        <c:if test="${not empty orders}">
            <div class="orders-list">
                <c:forEach items="${orders}" var="order">
                    <div class="order-item">
                        <div class="order-header">
                            <div class="order-info">
                                <span>订单号：${order.orderNo}</span>
                                <span><fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm:ss" /></span>
                            </div>
                            <div>
                                <c:choose>
                                    <c:when test="${order.status == 0}">
                                        <span class="order-status status-0">待支付</span>
                                    </c:when>
                                    <c:when test="${order.status == 1}">
                                        <span class="order-status status-1">已支付</span>
                                    </c:when>
                                    <c:when test="${order.status == 2}">
                                        <span class="order-status status-2">已完成</span>
                                    </c:when>
                                    <c:when test="${order.status == 3}">
                                        <span class="order-status status-3">已取消</span>
                                    </c:when>
                                </c:choose>
                            </div>
                        </div>
                        <div class="order-content">
                            <div class="order-image">暂无图片</div>
                            <div class="order-details">
                                <div class="order-product-name">商品ID：${order.productId}</div>
                                <div>
                                    <span class="order-price">¥${order.price}</span>
                                    <span class="order-quantity">x ${order.quantity}</span>
                                    <span style="color:#ff6700; font-weight:bold; margin-left:20px;">合计：¥${order.totalPrice}</span>
                                </div>
                            </div>
                            <div class="order-actions">
                                <c:choose>
                                    <c:when test="${order.status == 0}">
                                        <form action="${pageContext.request.contextPath}/order" method="post">
                                            <input type="hidden" name="action" value="pay">
                                            <input type="hidden" name="orderId" value="${order.id}">
                                            <button type="submit" class="btn btn-primary">立即支付</button>
                                        </form>
                                        <form action="${pageContext.request.contextPath}/order" method="post">
                                            <input type="hidden" name="action" value="cancel">
                                            <input type="hidden" name="orderId" value="${order.id}">
                                            <button type="submit" class="btn btn-secondary">取消订单</button>
                                        </form>
                                    </c:when>
                                    <c:when test="${order.status == 1}">
                                        <form action="${pageContext.request.contextPath}/order" method="post">
                                            <input type="hidden" name="action" value="complete">
                                            <input type="hidden" name="orderId" value="${order.id}">
                                            <button type="submit" class="btn btn-success">确认收货</button>
                                        </form>
                                    </c:when>
                                </c:choose>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:if>
        <c:if test="${empty orders}">
            <div class="orders-list">
                <div class="empty-orders">
                    <p>暂无订单</p>
                    <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-primary" style="margin-top:20px;">去逛逛</a>
                </div>
            </div>
        </c:if>
    </div>
</body>
</html>
