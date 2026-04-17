<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${product.name} - 团购网</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f5f5f5; }
        .header { background: #ff6700; color: white; padding: 15px 20px; display: flex; justify-content: space-between; align-items: center; }
        .header h1 { font-size: 24px; }
        .nav a { color: white; text-decoration: none; margin-left: 20px; }
        .nav a:hover { text-decoration: underline; }
        .container { max-width: 1200px; margin: 20px auto; padding: 0 20px; }
        .product-detail { background: white; border-radius: 5px; padding: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); display: flex; gap: 30px; }
        .product-image { width: 400px; height: 300px; background: #eee; display: flex; align-items: center; justify-content: center; color: #999; border-radius: 5px; }
        .product-image img { max-width: 100%; max-height: 100%; border-radius: 5px; }
        .product-info { flex: 1; }
        .product-name { font-size: 24px; color: #333; margin-bottom: 20px; }
        .price-section { background: #fff3e0; padding: 20px; border-radius: 5px; margin-bottom: 20px; }
        .current-price { color: #ff6700; font-size: 36px; font-weight: bold; }
        .original-price { color: #999; text-decoration: line-through; font-size: 18px; margin-left: 10px; }
        .discount { background: #ff6700; color: white; padding: 3px 8px; border-radius: 3px; font-size: 14px; margin-left: 10px; }
        .product-stats { display: flex; gap: 30px; margin: 20px 0; color: #666; }
        .product-stats span { display: block; }
        .product-stats strong { color: #333; font-size: 18px; }
        .product-desc { margin: 20px 0; color: #666; line-height: 1.6; }
        .buy-section { display: flex; gap: 20px; align-items: center; }
        .quantity-control { display: flex; align-items: center; gap: 10px; }
        .quantity-control button { width: 30px; height: 30px; border: 1px solid #ddd; background: #f5f5f5; cursor: pointer; }
        .quantity-control input { width: 60px; height: 30px; text-align: center; border: 1px solid #ddd; }
        .btn { padding: 15px 40px; font-size: 18px; border: none; border-radius: 5px; cursor: pointer; text-decoration: none; display: inline-block; }
        .btn-primary { background: #ff6700; color: white; }
        .btn-primary:hover { background: #ff8c33; }
        .btn-secondary { background: #f5f5f5; color: #333; border: 1px solid #ddd; }
        .btn-secondary:hover { background: #e0e0e0; }
        .error { color: red; margin-top: 10px; }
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
        <c:if test="${not empty product}">
            <div class="product-detail">
                <div class="product-image">
                    <c:choose>
                        <c:when test="${not empty product.image}">
                            <img src="${product.image}" alt="${product.name}">
                        </c:when>
                        <c:otherwise>
                            暂无图片
                        </c:otherwise>
                    </c:choose>
                </div>
                <div class="product-info">
                    <h2 class="product-name">${product.name}</h2>
                    <div class="price-section">
                        <span class="current-price">¥${product.price}</span>
                        <span class="original-price">¥${product.originalPrice}</span>
                        <c:if test="${product.originalPrice > product.price}">
                            <span class="discount">
                                <c:out value="${Math.round((1 - product.price.doubleValue()/product.originalPrice.doubleValue())*10)}" />折
                            </span>
                        </c:if>
                    </div>
                    <div class="product-stats">
                        <div><strong>${product.sold}</strong> 已售</div>
                        <div><strong>${product.stock}</strong> 库存</div>
                    </div>
                    <div class="product-desc">
                        <strong>商品描述：</strong><br>
                        ${product.description}
                    </div>
                    <c:if test="${product.stock > 0}">
                        <form action="${pageContext.request.contextPath}/order" method="post">
                            <input type="hidden" name="action" value="create">
                            <input type="hidden" name="productId" value="${product.id}">
                            <div class="buy-section">
                                <div class="quantity-control">
                                    <label>数量：</label>
                                    <button type="button" onclick="changeQuantity(-1)">-</button>
                                    <input type="number" name="quantity" id="quantity" value="1" min="1" max="${product.stock}">
                                    <button type="button" onclick="changeQuantity(1)">+</button>
                                </div>
                                <button type="submit" class="btn btn-primary">立即抢购</button>
                                <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-secondary">返回首页</a>
                            </div>
                        </form>
                    </c:if>
                    <c:if test="${product.stock <= 0}">
                        <div class="error">该商品已售罄！</div>
                        <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-secondary" style="margin-top:20px;">返回首页</a>
                    </c:if>
                    <c:if test="${not empty error}">
                        <div class="error">${error}</div>
                    </c:if>
                </div>
            </div>
        </c:if>
        <c:if test="${empty product}">
            <div style="text-align:center; padding:50px; background:white; border-radius:5px;">
                <p>商品不存在</p>
                <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-secondary" style="margin-top:20px;">返回首页</a>
            </div>
        </c:if>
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
