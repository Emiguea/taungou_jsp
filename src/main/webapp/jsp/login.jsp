<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>登录 - 团购网</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
            background: linear-gradient(135deg, #ff5000 0%, #ff6b81 50%, #ff9500 100%);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        .top-bar {
            background: rgba(0, 0, 0, 0.1);
            padding: 12px 0;
            backdrop-filter: blur(10px);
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

        .logo {
            font-size: 20px;
            font-weight: bold;
            color: #fff;
        }

        .back-home {
            color: #fff;
            text-decoration: none;
            font-size: 14px;
            padding: 8px 16px;
            border-radius: 20px;
            background: rgba(255, 255, 255, 0.2);
            transition: all 0.3s ease;
        }

        .back-home:hover {
            background: rgba(255, 255, 255, 0.3);
        }

        .main-content {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
        }

        .login-wrapper {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 80px;
        }

        .login-intro {
            color: #fff;
            max-width: 400px;
        }

        .login-intro h1 {
            font-size: 48px;
            font-weight: 700;
            margin-bottom: 20px;
            text-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
        }

        .login-intro p {
            font-size: 18px;
            opacity: 0.9;
            line-height: 1.8;
        }

        .login-box {
            background: #fff;
            border-radius: 16px;
            padding: 40px;
            width: 400px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.2);
        }

        .login-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .login-header h2 {
            font-size: 24px;
            color: #333;
            margin-bottom: 8px;
        }

        .login-header p {
            color: #999;
            font-size: 14px;
        }

        .form-group {
            margin-bottom: 24px;
        }

        .form-group label {
            display: block;
            font-size: 14px;
            color: #666;
            margin-bottom: 8px;
            font-weight: 500;
        }

        .input-wrapper {
            position: relative;
        }

        .input-wrapper input {
            width: 100%;
            padding: 14px 16px 14px 44px;
            border: 2px solid #f0f0f0;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s ease;
            background: #fafafa;
        }

        .input-wrapper input:focus {
            outline: none;
            border-color: #ff5000;
            background: #fff;
            box-shadow: 0 0 0 4px rgba(255, 80, 0, 0.08);
        }

        .input-wrapper input::placeholder {
            color: #bbb;
        }

        .input-icon {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: #ccc;
            font-size: 18px;
        }

        .error-msg {
            background: #fff2f0;
            border: 1px solid #ffccc7;
            color: #ff4d4f;
            padding: 12px 16px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 13px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .btn-login {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #ff5000, #ff6b81);
            color: #fff;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(255, 80, 0, 0.3);
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(255, 80, 0, 0.4);
        }

        .btn-login:active {
            transform: translateY(0);
        }

        .links-row {
            display: flex;
            justify-content: space-between;
            margin-top: 20px;
            font-size: 14px;
        }

        .links-row a {
            color: #666;
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .links-row a:hover {
            color: #ff5000;
        }

        .register-link {
            text-align: center;
            margin-top: 30px;
            padding-top: 24px;
            border-top: 1px solid #f0f0f0;
        }

        .register-link span {
            color: #999;
            font-size: 14px;
        }

        .register-link a {
            color: #ff5000;
            text-decoration: none;
            font-weight: 500;
            margin-left: 4px;
        }

        .register-link a:hover {
            text-decoration: underline;
        }

        .test-accounts {
            background: #fafafa;
            border-radius: 8px;
            padding: 16px;
            margin-top: 20px;
        }

        .test-accounts h4 {
            color: #666;
            font-size: 13px;
            margin-bottom: 12px;
            font-weight: 500;
        }

        .account-item {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            font-size: 13px;
            color: #999;
        }

        .account-item strong {
            color: #ff5000;
            font-weight: 500;
        }

        .footer {
            padding: 20px 0;
            text-align: center;
            color: rgba(255, 255, 255, 0.7);
            font-size: 13px;
        }

        @media (max-width: 992px) {
            .login-wrapper {
                flex-direction: column;
                gap: 40px;
            }

            .login-intro {
                text-align: center;
            }

            .login-intro h1 {
                font-size: 32px;
            }
        }
    </style>
</head>
<body>
    <div class="top-bar">
        <div class="container">
            <div class="logo">团购网</div>
            <a href="${pageContext.request.contextPath}/index.jsp" class="back-home">← 返回首页</a>
        </div>
    </div>

    <div class="main-content">
        <div class="login-wrapper">
            <div class="login-intro">
                <h1>欢迎回来</h1>
                <p>品质生活，实惠团购<br>登录后享受更多专属优惠</p>
            </div>

            <div class="login-box">
                <div class="login-header">
                    <h2>用户登录</h2>
                    <p>登录您的团购网账户</p>
                </div>

                <c:if test="${not empty error}">
                    <div class="error-msg">
                        <span>⚠️</span>
                        ${error}
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/login" method="post">
                    <div class="form-group">
                        <label>用户名</label>
                        <div class="input-wrapper">
                            <span class="input-icon">👤</span>
                            <input type="text" name="username" required placeholder="请输入用户名">
                        </div>
                    </div>

                    <div class="form-group">
                        <label>密码</label>
                        <div class="input-wrapper">
                            <span class="input-icon">🔒</span>
                            <input type="password" name="password" required placeholder="请输入密码">
                        </div>
                    </div>

                    <button type="submit" class="btn-login">登录</button>

                    <div class="links-row">
                        <a href="#">忘记密码？</a>
                        <a href="${pageContext.request.contextPath}/jsp/register.jsp">免费注册</a>
                    </div>
                </form>

                <div class="register-link">
                    <span>还没有账号？</span>
                    <a href="${pageContext.request.contextPath}/jsp/register.jsp">立即注册</a>
                </div>

                <div class="test-accounts">
                    <h4>测试账号：</h4>
                    <div class="account-item">
                        <span>管理员</span>
                        <span><strong>admin</strong> / 123456</span>
                    </div>
                    <div class="account-item">
                        <span>商家</span>
                        <span><strong>merchant1</strong> / 123456</span>
                    </div>
                    <div class="account-item">
                        <span>普通用户</span>
                        <span><strong>user1</strong> / 123456</span>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="footer">
        © 2026 团购网 - 品质生活，实惠团购
    </div>
</body>
</html>
