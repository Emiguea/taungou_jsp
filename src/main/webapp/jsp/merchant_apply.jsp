<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>商家入驻申请 - 团购网</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: "Microsoft YaHei", "Helvetica Neue", Helvetica, Arial, sans-serif; background: linear-gradient(135deg, #fff5f0 0%, #fff 50%, #f0f7ff 100%); min-height: 100vh; }
        .top-nav { background: linear-gradient(to right, #ff5000, #ff6600); height: 32px; color: white; line-height: 32px; padding: 0 20px; font-size: 12px; }
        .top-nav-inner { max-width: 1200px; margin: 0 auto; display: flex; justify-content: space-between; }
        .top-nav a { color: white; text-decoration: none; transition: color 0.3s; }
        .top-nav a:hover { color: #ffd; }
        .header { background: white; border-bottom: 2px solid #ff5000; padding: 20px 0; box-shadow: 0 2px 8px rgba(0,0,0,0.08); }
        .header-inner { max-width: 1200px; margin: 0 auto; padding: 0 20px; display: flex; justify-content: space-between; align-items: center; }
        .logo { display: flex; align-items: center; }
        .logo h1 { font-size: 24px; color: #ff5000; font-weight: bold; }
        .logo span { margin-left: 15px; padding-left: 15px; border-left: 2px solid #eee; color: #666; font-size: 16px; }
        .back-link { color: #666; text-decoration: none; font-size: 14px; display: flex; align-items: center; gap: 5px; transition: color 0.3s; }
        .back-link:hover { color: #ff5000; }
        .main-content { max-width: 900px; margin: 40px auto; padding: 0 20px; }
        .page-title { text-align: center; margin-bottom: 40px; }
        .page-title h2 { font-size: 28px; color: #333; margin-bottom: 10px; }
        .page-title p { color: #999; font-size: 14px; }
        .steps { display: flex; justify-content: center; gap: 0; margin-bottom: 40px; }
        .step-item { display: flex; align-items: center; }
        .step-number { width: 36px; height: 36px; border-radius: 50%; background: linear-gradient(135deg, #ff5000, #ff6600); color: white; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 14px; }
        .step-label { margin-left: 10px; color: #333; font-size: 14px; font-weight: 500; }
        .step-line { width: 80px; height: 2px; background: linear-gradient(90deg, #ff5000, #ff6600); margin: 0 15px; }
        .apply-card { background: white; border-radius: 16px; padding: 40px 50px; box-shadow: 0 4px 24px rgba(0,0,0,0.08); }
        .section-header { margin-bottom: 30px; }
        .section-header h3 { font-size: 18px; color: #333; font-weight: bold; display: flex; align-items: center; }
        .section-header h3::before { content: ''; display: inline-block; width: 4px; height: 18px; background: linear-gradient(180deg, #ff5000, #ff6600); margin-right: 12px; border-radius: 2px; }
        .form-group { margin-bottom: 25px; }
        .form-group label { display: block; margin-bottom: 10px; color: #333; font-weight: 500; font-size: 14px; }
        .form-group label .required { color: #ff4d4f; margin-left: 4px; }
        .form-group input, .form-group textarea { width: 100%; padding: 14px 18px; border: 1px solid #e8e8e8; border-radius: 8px; font-size: 14px; transition: all 0.3s; background: #fafafa; }
        .form-group input:focus, .form-group textarea:focus { outline: none; border-color: #ff5000; background: white; box-shadow: 0 0 0 3px rgba(255,80,0,0.1); }
        .form-group textarea { resize: vertical; min-height: 120px; line-height: 1.6; }
        .form-hint { font-size: 12px; color: #999; margin-top: 6px; }
        .tips-box { background: #fff9f5; border: 1px solid #ffe4d4; border-radius: 8px; padding: 20px 25px; margin-bottom: 30px; }
        .tips-box h4 { color: #ff5000; font-size: 14px; margin-bottom: 12px; display: flex; align-items: center; gap: 6px; }
        .tips-box ul { list-style: none; }
        .tips-box li { color: #666; font-size: 13px; padding: 5px 0; padding-left: 18px; position: relative; }
        .tips-box li::before { content: '•'; position: absolute; left: 6px; color: #ff5000; }
        .btn-row { display: flex; gap: 20px; margin-top: 40px; }
        .btn { padding: 14px 50px; border: none; border-radius: 8px; font-size: 16px; font-weight: 500; cursor: pointer; transition: all 0.3s ease; text-decoration: none; display: inline-block; text-align: center; }
        .btn-primary { background: linear-gradient(135deg, #ff5000, #ff6600); color: white; box-shadow: 0 4px 12px rgba(255,80,0,0.3); }
        .btn-primary:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(255,80,0,0.4); }
        .btn-secondary { background: #f5f5f5; color: #666; border: 1px solid #e8e8e8; }
        .btn-secondary:hover { background: #eee; }
        .alert { padding: 15px 20px; border-radius: 8px; margin-bottom: 20px; font-size: 14px; }
        .alert-error { background: #fff1f0; border: 1px solid #ffa39e; color: #ff4d4f; }
        .login-card { background: white; border-radius: 16px; padding: 60px 40px; box-shadow: 0 4px 24px rgba(0,0,0,0.08); text-align: center; }
        .login-card .icon { font-size: 64px; margin-bottom: 20px; }
        .login-card h3 { font-size: 20px; color: #333; margin-bottom: 15px; }
        .login-card p { color: #666; margin-bottom: 30px; line-height: 1.6; }
        .login-card .btn { margin: 0 10px; }
        .footer { text-align: center; padding: 40px 0; color: #999; font-size: 12px; }
    </style>
</head>
<body>
    <div class="top-nav">
        <div class="top-nav-inner">
            <div>欢迎来到团购网！</div>
            <div>
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <span>您好，<a href="${pageContext.request.contextPath}/merchant" style="font-weight:bold;">${sessionScope.user.username}</a></span>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/jsp/login.jsp">请登录</a>
                        <a href="${pageContext.request.contextPath}/jsp/register.jsp" style="margin-left:15px;">免费注册</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <div class="header">
        <div class="header-inner">
            <div class="logo">
                <h1>团购网</h1>
                <span>商家入驻</span>
            </div>
            <a href="${pageContext.request.contextPath}/index.jsp" class="back-link">← 返回首页</a>
        </div>
    </div>

    <div class="main-content">
        <c:choose>
            <c:when test="${not empty sessionScope.user}">
                <div class="page-title">
                    <h2>申请成为商家</h2>
                    <p>加入团购网，开启您的线上生意之旅</p>
                </div>

                <div class="steps">
                    <div class="step-item">
                        <div class="step-number">1</div>
                        <div class="step-label">填写信息</div>
                    </div>
                    <div class="step-line"></div>
                    <div class="step-item">
                        <div class="step-number" style="background:#e8e8e8; color:#999;">2</div>
                        <div class="step-label" style="color:#999;">平台审核</div>
                    </div>
                    <div class="step-line" style="background:#e8e8e8;"></div>
                    <div class="step-item">
                        <div class="step-number" style="background:#e8e8e8; color:#999;">3</div>
                        <div class="step-label" style="color:#999;">开店成功</div>
                    </div>
                </div>

                <div class="apply-card">
                    <c:if test="${not empty error}">
                        <div class="alert alert-error">✗ ${error}</div>
                    </c:if>

                    <div class="tips-box">
                        <h4>📋 入驻须知</h4>
                        <ul>
                            <li>请如实填写店铺信息，这将影响您的审核结果</li>
                            <li>审核通常在1-3个工作日内完成，请耐心等待</li>
                            <li>审核通过后，您将可以发布团购商品</li>
                            <li>如有疑问，请联系客服：400-888-8888</li>
                        </ul>
                    </div>

                    <div class="section-header">
                        <h3>店铺基本信息</h3>
                    </div>

                    <form action="${pageContext.request.contextPath}/merchant/apply" method="post">
                        <div class="form-group">
                            <label>店铺名称<span class="required">*</span></label>
                            <input type="text" name="storeName" required placeholder="请输入您的店铺名称">
                            <div class="form-hint">店铺名称将显示在商品详情页和店铺首页</div>
                        </div>

                        <div class="form-group">
                            <label>店铺描述<span class="required">*</span></label>
                            <textarea name="description" required placeholder="请介绍您的店铺特点、主营产品等"></textarea>
                            <div class="form-hint">好的店铺描述能吸引更多用户关注</div>
                        </div>

                        <div class="form-group">
                            <label>店铺地址<span class="required">*</span></label>
                            <input type="text" name="address" required placeholder="请输入店铺详细地址">
                            <div class="form-hint">方便用户到店消费或了解店铺位置</div>
                        </div>

                        <div class="form-group">
                            <label>联系方式<span class="required">*</span></label>
                            <input type="text" name="contact" required placeholder="请输入联系电话">
                            <div class="form-hint">用户有问题时可以通过此方式联系您</div>
                        </div>

                        <div class="btn-row">
                            <button type="submit" class="btn btn-primary">提交入驻申请</button>
                            <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-secondary">取消申请</a>
                        </div>
                    </form>
                </div>
            </c:when>
            <c:otherwise>
                <div class="login-card">
                    <div class="icon">🔐</div>
                    <h3>请先登录</h3>
                    <p>您需要先登录账号才能申请商家入驻<br>还没有账号？立即注册一个吧！</p>
                    <div>
                        <a href="${pageContext.request.contextPath}/jsp/login.jsp" class="btn btn-primary">立即登录</a>
                        <a href="${pageContext.request.contextPath}/jsp/register.jsp" class="btn btn-secondary">免费注册</a>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <div class="footer">
        <p>© 2024 团购网 版权所有 | 客服热线：400-888-8888</p>
    </div>
</body>
</html>
