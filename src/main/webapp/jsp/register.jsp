<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>注册 - 团购网</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f5f5f5; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .register-box { background: white; padding: 40px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); width: 400px; }
        .register-box h2 { text-align: center; margin-bottom: 30px; color: #333; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 5px; color: #666; }
        .form-group input { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; font-size: 14px; }
        .form-group input:focus { outline: none; border-color: #ff6700; }
        .btn { width: 100%; padding: 12px; background: #ff6700; color: white; border: none; border-radius: 4px; font-size: 16px; cursor: pointer; }
        .btn:hover { background: #ff8c33; }
        .links { text-align: center; margin-top: 20px; }
        .links a { color: #ff6700; text-decoration: none; }
        .links a:hover { text-decoration: underline; }
        .error { color: red; text-align: center; margin-bottom: 20px; padding: 10px; background: #ffe6e6; border-radius: 4px; }
        .header { position: fixed; top: 0; left: 0; right: 0; background: #ff6700; color: white; padding: 15px 20px; }
        .header a { color: white; text-decoration: none; }
    </style>
</head>
<body>
    <div class="header">
        <a href="${pageContext.request.contextPath}/index.jsp">← 返回首页</a>
    </div>

    <div class="register-box">
        <h2>用户注册</h2>
        <c:if test="${not empty error}">
            <div class="error">${error}</div>
        </c:if>
        <form action="${pageContext.request.contextPath}/register" method="post">
            <div class="form-group">
                <label>用户名</label>
                <input type="text" name="username" required placeholder="请输入用户名">
            </div>
            <div class="form-group">
                <label>密码</label>
                <input type="password" name="password" required placeholder="请输入密码">
            </div>
            <div class="form-group">
                <label>确认密码</label>
                <input type="password" name="repassword" required placeholder="请再次输入密码">
            </div>
            <div class="form-group">
                <label>邮箱</label>
                <input type="email" name="email" required placeholder="请输入邮箱">
            </div>
            <div class="form-group">
                <label>手机号</label>
                <input type="tel" name="phone" required placeholder="请输入手机号">
            </div>
            <button type="submit" class="btn">注册</button>
        </form>
        <div class="links">
            已有账号？<a href="${pageContext.request.contextPath}/jsp/login.jsp">立即登录</a>
        </div>
    </div>
</body>
</html>
