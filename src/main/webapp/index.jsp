<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>团购网</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f5f5f5; }
        .header { background: #ff6700; color: white; padding: 15px 20px; display: flex; justify-content: space-between; align-items: center; }
        .header h1 { font-size: 24px; }
        .nav a { color: white; text-decoration: none; margin-left: 20px; }
        .nav a:hover { text-decoration: underline; }
        .container { max-width: 1200px; margin: 20px auto; padding: 0 20px; }
        .search-box { background: white; padding: 20px; border-radius: 5px; margin-bottom: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        .search-box input { padding: 10px; width: 300px; border: 1px solid #ddd; border-radius: 3px; }
        .search-box button { padding: 10px 20px; background: #ff6700; color: white; border: none; border-radius: 3px; cursor: pointer; }
        .category { background: white; padding: 15px; border-radius: 5px; margin-bottom: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        .category a { display: inline-block; padding: 8px 15px; margin: 5px; background: #f5f5f5; color: #333; text-decoration: none; border-radius: 3px; }
        .category a:hover { background: #ff6700; color: white; }
        .products { display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 20px; }
        .product-card { background: white; border-radius: 5px; overflow: hidden; box-shadow: 0 2px 5px rgba(0,0,0,0.1); transition: transform 0.3s; }
        .product-card:hover { transform: translateY(-5px); }
        .product-image { height: 200px; background: #eee; display: flex; align-items: center; justify-content: center; color: #999; }
        .product-info { padding: 15px; }
        .product-name { font-size: 16px; color: #333; margin-bottom: 10px; }
        .product-price { color: #ff6700; font-size: 20px; font-weight: bold; }
        .product-original { color: #999; text-decoration: line-through; font-size: 14px; margin-left: 10px; }
        .product-stock { color: #666; font-size: 14px; margin-top: 10px; }
        .btn { display: inline-block; padding: 10px 20px; background: #ff6700; color: white; text-decoration: none; border-radius: 3px; border: none; cursor: pointer; }
        .btn:hover { background: #ff8c33; }
        .welcome { background: white; padding: 15px; border-radius: 5px; margin-bottom: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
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
        <c:if test="${not empty sessionScope.user}">
            <div class="welcome">
                <h3>欢迎回来，${sessionScope.user.username}！</h3>
            </div>
        </c:if>

        <div class="search-box">
            <form action="${pageContext.request.contextPath}/product" method="get">
                <input type="text" name="keyword" placeholder="搜索团购商品...">
                <button type="submit">搜索</button>
            </form>
        </div>

        <div class="category">
            <strong>分类：</strong>
            <a href="${pageContext.request.contextPath}/index.jsp">全部</a>
            <a href="${pageContext.request.contextPath}/product?category=美食">美食</a>
            <a href="${pageContext.request.contextPath}/product?category=休闲娱乐">休闲娱乐</a>
            <a href="${pageContext.request.contextPath}/product?category=生活服务">生活服务</a>
            <a href="${pageContext.request.contextPath}/product?category=旅游出行">旅游出行</a>
            <a href="${pageContext.request.contextPath}/product?category=美容保健">美容保健</a>
        </div>

        <div class="products">
            <c:forEach items="${products}" var="product">
                <div class="product-card">
                    <div class="product-image">
                        <c:choose>
                            <c:when test="${not empty product.image}">
                                <img src="${product.image}" alt="${product.name}" style="max-width:100%;max-height:100%;">
                            </c:when>
                            <c:otherwise>
                                暂无图片
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <div class="product-info">
                        <div class="product-name">${product.name}</div>
                        <div>
                            <span class="product-price">¥${product.price}</span>
                            <span class="product-original">¥${product.originalPrice}</span>
                        </div>
                        <div class="product-stock">已售${product.sold}件 | 库存${product.stock}件</div>
                        <a href="${pageContext.request.contextPath}/product?id=${product.id}" class="btn" style="margin-top:10px;">立即抢购</a>
                    </div>
                </div>
            </c:forEach>
        </div>
        <c:if test="${empty products}">
            <div style="text-align:center; padding:50px; background:white; border-radius:5px;">
                <p>暂无团购商品</p>
            </div>
        </c:if>
    </div>
</body>
</html>
