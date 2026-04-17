<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>商家入驻申请 - 团购网</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f5f5f5; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .apply-box { background: white; padding: 40px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); width: 500px; }
        .apply-box h2 { text-align: center; margin-bottom: 30px; color: #333; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 5px; color: #666; }
        .form-group input, .form-group textarea { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; }
        .form-group input:focus, .form-group textarea:focus { outline: none; border-color: #ff6700; }
        .form-group textarea { resize: vertical; min-height: 100px; }
        .btn { width: 100%; padding: 12px; background: #ff6700; color: white; border: none; border-radius: 4px; font-size: 16px; cursor: pointer; }
        .btn:hover { background: #ff8c33; }
        .links { text-align: center; margin-top: 20px; }
        .links a { color: #ff6700; text-decoration: none; }
        .links a:hover { text-decoration: underline; }
        .error { color: red; text-align: center; margin-bottom: 20px; padding: 10px; background: #ffe6e6; border-radius: 4px; }
        .header { position: fixed; top: 0; left: 0; right: 0; background: #ff6700; color: white; padding: 15px 20px; }
        .header a { color: white; text-decoration: none; }
        .login-prompt { text-align: center; padding: 50px; }
        .login-prompt a { color: #ff6700; text-decoration: none; }
    </style>
</head>
<body>
    <div class="header">
        <a href="${pageContext.request.contextPath}/index.jsp">← 返回首页</a>
    </div>

    <c:choose>
        <c:when test="${not empty sessionScope.user}">
            <div class="apply-box">
                <h2>商家入驻申请</h2>
                <c:if test="${not empty error}">
                    <div class="error">${error}</div>
                </c:if>
                <form action="${pageContext.request.contextPath}/merchant/apply" method="post">
                    <div class="form-group">
                        <label>店铺名称</label>
                        <input type="text" name="storeName" required placeholder="请输入店铺名称">
                    </div>
                    <div class="form-group">
                        <label>店铺描述</label>
                        <textarea name="description" required placeholder="请介绍您的店铺"></textarea>
                    </div>
                    <div class="form-group">
                        <label>店铺地址</label>
                        <input type="text" name="address" required placeholder="请输入店铺地址">
                    </div>
                    <div class="form-group">
                        <label>联系方式</label>
                        <input type="text" name="contact" required placeholder="请输入联系电话">
                    </div>
                    <button type="submit" class="btn">提交申请</button>
                </form>
                <div class="links">
                    <a href="${pageContext.request.contextPath}/index.jsp">取消申请</a>
                </div>
            </div>
        </c:when>
        <c:otherwise>
            <div class="apply-box">
                <div class="login-prompt">
                    <p>请先<a href="${pageContext.request.contextPath}/jsp/login.jsp">登录</a>后再申请商家入驻</p>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</body>
</html>
