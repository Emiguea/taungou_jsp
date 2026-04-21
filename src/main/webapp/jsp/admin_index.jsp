<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>管理后台 - 团购网</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: "Microsoft YaHei", "Helvetica Neue", Helvetica, Arial, sans-serif; background: #f5f5f5; min-height: 100vh; }
        .top-nav { background: linear-gradient(to right, #333, #444); height: 32px; color: #ccc; line-height: 32px; padding: 0 20px; font-size: 12px; }
        .top-nav-inner { max-width: 1400px; margin: 0 auto; display: flex; justify-content: space-between; }
        .top-nav a { color: #ccc; text-decoration: none; transition: color 0.3s; margin-left: 15px; }
        .top-nav a:hover { color: white; }
        .header { background: white; border-bottom: 2px solid #ff5000; padding: 15px 0; box-shadow: 0 2px 8px rgba(0,0,0,0.08); }
        .header-inner { max-width: 1400px; margin: 0 auto; padding: 0 20px; display: flex; justify-content: space-between; align-items: center; }
        .logo { display: flex; align-items: center; }
        .logo h1 { font-size: 22px; color: #333; font-weight: bold; }
        .logo span { margin-left: 12px; padding-left: 12px; border-left: 2px solid #eee; color: #999; font-size: 14px; }
        .logo .admin-badge { background: linear-gradient(135deg, #ff5000, #ff6600); color: white; padding: 4px 12px; border-radius: 20px; font-size: 12px; margin-left: 10px; }
        .user-info { display: flex; align-items: center; gap: 15px; font-size: 14px; }
        .user-info .user-name { color: #333; font-weight: 500; }
        .user-info a { color: #666; text-decoration: none; transition: color 0.3s; }
        .user-info a:hover { color: #ff5000; }
        .container { max-width: 1400px; margin: 20px auto; padding: 0 20px; }
        .page-title { font-size: 20px; color: #333; margin-bottom: 20px; font-weight: bold; display: flex; align-items: center; }
        .page-title::before { content: ''; display: inline-block; width: 4px; height: 20px; background: linear-gradient(180deg, #ff5000, #ff6600); margin-right: 12px; border-radius: 2px; }
        .stats { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; margin-bottom: 25px; }
        .stat-item { background: white; padding: 25px 20px; border-radius: 12px; text-align: center; box-shadow: 0 2px 12px rgba(0,0,0,0.06); transition: all 0.3s ease; position: relative; overflow: hidden; }
        .stat-item::before { content: ''; position: absolute; top: 0; left: 0; right: 0; height: 3px; }
        .stat-item:nth-child(1)::before { background: linear-gradient(90deg, #ff5000, #ff8c00); }
        .stat-item:nth-child(2)::before { background: linear-gradient(90deg, #1890ff, #40a9ff); }
        .stat-item:nth-child(3)::before { background: linear-gradient(90deg, #52c41a, #73d13d); }
        .stat-item:nth-child(4)::before { background: linear-gradient(90deg, #722ed1, #9254de); }
        .stat-item:hover { transform: translateY(-3px); box-shadow: 0 8px 24px rgba(0,0,0,0.1); }
        .stat-number { font-size: 36px; font-weight: bold; color: #333; }
        .stat-label { color: #999; margin-top: 10px; font-size: 14px; }
        .tabs-wrapper { background: white; border-radius: 12px; padding: 10px 20px; margin-bottom: 20px; box-shadow: 0 2px 12px rgba(0,0,0,0.06); }
        .tabs { display: flex; gap: 5px; }
        .tabs a { padding: 12px 28px; text-decoration: none; color: #666; border-radius: 8px; font-size: 14px; font-weight: 500; transition: all 0.3s ease; border: 1px solid transparent; }
        .tabs a:hover { background: #fff5f0; color: #ff5000; }
        .tabs a.active { background: linear-gradient(135deg, #ff5000, #ff6600); color: white; box-shadow: 0 4px 12px rgba(255,80,0,0.3); }
        .card { background: white; border-radius: 12px; padding: 25px; box-shadow: 0 2px 12px rgba(0,0,0,0.06); margin-bottom: 20px; }
        .section-title { font-size: 18px; color: #333; margin-bottom: 20px; font-weight: bold; padding-bottom: 15px; border-bottom: 2px solid #f5f5f5; display: flex; align-items: center; }
        .section-title .badge { background: #ff4d4f; color: white; font-size: 12px; padding: 2px 8px; border-radius: 10px; margin-left: 10px; }
        .table-wrapper { overflow-x: auto; }
        .table { width: 100%; border-collapse: collapse; font-size: 14px; }
        .table th { background: #fafafa; padding: 15px 12px; text-align: left; font-weight: 600; color: #333; border-bottom: 2px solid #eee; }
        .table td { padding: 15px 12px; border-bottom: 1px solid #f5f5f5; color: #666; }
        .table tr:hover td { background: #fff9f5; }
        .table tr:last-child td { border-bottom: none; }
        .status-badge { display: inline-block; padding: 4px 12px; border-radius: 20px; font-size: 12px; font-weight: 500; }
        .status-pending { background: #fff7e6; color: #fa8c16; }
        .status-active { background: #f6ffed; color: #52c41a; }
        .status-rejected { background: #fff1f0; color: #ff4d4f; }
        .status-disabled { background: #f5f5f5; color: #999; }
        .role-badge { display: inline-block; padding: 4px 12px; border-radius: 20px; font-size: 12px; font-weight: 500; }
        .role-user { background: #f0f0f0; color: #666; }
        .role-merchant { background: #fff7e6; color: #fa8c16; }
        .role-admin { background: #e6f7ff; color: #1890ff; }
        .btn { padding: 8px 18px; border: none; border-radius: 6px; font-size: 13px; font-weight: 500; cursor: pointer; transition: all 0.3s ease; text-decoration: none; display: inline-block; }
        .btn-success { background: linear-gradient(135deg, #52c41a, #73d13d); color: white; box-shadow: 0 2px 8px rgba(82,196,26,0.3); }
        .btn-success:hover { transform: translateY(-1px); box-shadow: 0 4px 12px rgba(82,196,26,0.4); }
        .btn-danger { background: linear-gradient(135deg, #ff4d4f, #ff7875); color: white; box-shadow: 0 2px 8px rgba(255,77,79,0.3); }
        .btn-danger:hover { transform: translateY(-1px); box-shadow: 0 4px 12px rgba(255,77,79,0.4); }
        .btn-primary { background: linear-gradient(135deg, #1890ff, #40a9ff); color: white; box-shadow: 0 2px 8px rgba(24,144,255,0.3); }
        .btn-primary:hover { transform: translateY(-1px); box-shadow: 0 4px 12px rgba(24,144,255,0.4); }
        .alert { padding: 15px 20px; border-radius: 8px; margin-bottom: 20px; font-size: 14px; }
        .alert-success { background: #f6ffed; border: 1px solid #b7eb8f; color: #52c41a; }
        .alert-error { background: #fff1f0; border: 1px solid #ffa39e; color: #ff4d4f; }
        .empty-state { text-align: center; padding: 60px 20px; color: #999; }
        .empty-state .icon { font-size: 64px; margin-bottom: 20px; opacity: 0.5; }
        .empty-state p { font-size: 16px; }
        .action-cell { display: flex; gap: 8px; }
        .form-actions { display: flex; gap: 10px; }
        .dashboard-card { text-align: center; padding: 40px; }
        .dashboard-card .icon { font-size: 80px; margin-bottom: 20px; opacity: 0.3; }
        .dashboard-card h3 { font-size: 24px; color: #333; margin-bottom: 15px; }
        .dashboard-card p { color: #999; line-height: 1.8; }
        .quick-actions { display: flex; gap: 15px; justify-content: center; margin-top: 30px; }
        .quick-action-item { padding: 15px 30px; background: #fafafa; border-radius: 8px; color: #666; text-decoration: none; transition: all 0.3s; border: 1px solid #e8e8e8; }
        .quick-action-item:hover { background: #fff5f0; color: #ff5000; border-color: #ff5000; }
    </style>
</head>
<body>
    <div class="top-nav">
        <div class="top-nav-inner">
            <div>团购网管理后台</div>
            <div>
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <span>当前管理员：<a href="#" style="color:white; font-weight:bold;">${sessionScope.user.username}</a></span>
                        <a href="${pageContext.request.contextPath}/index.jsp">返回前台</a>
                        <a href="${pageContext.request.contextPath}/logout">退出登录</a>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/jsp/login.jsp">请登录</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <div class="header">
        <div class="header-inner">
            <div class="logo">
                <h1>团购网</h1>
                <span>管理后台</span>
                <span class="admin-badge">管理员</span>
            </div>
        </div>
    </div>

    <div class="container">
        <h2 class="page-title">数据概览</h2>

        <c:if test="${not empty success}">
            <div class="alert alert-success">✓ ${success}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-error">✗ ${error}</div>
        </c:if>

        <div class="stats">
            <div class="stat-item">
                <div class="stat-number">${userCount}</div>
                <div class="stat-label">用户总数</div>
            </div>
            <div class="stat-item">
                <div class="stat-number">${merchantCount}</div>
                <div class="stat-label">商家数量</div>
            </div>
            <div class="stat-item">
                <div class="stat-number">${productCount}</div>
                <div class="stat-label">商品数量</div>
            </div>
            <div class="stat-item">
                <div class="stat-number">${orderCount}</div>
                <div class="stat-label">订单数量</div>
            </div>
        </div>

        <div class="tabs-wrapper">
            <div class="tabs">
                <a href="${pageContext.request.contextPath}/admin?tab=users" class="${tab == 'users' ? 'active' : ''}">用户管理</a>
                <a href="${pageContext.request.contextPath}/admin?tab=merchants" class="${tab == 'merchants' ? 'active' : ''}">
                    商家审核
                    <c:if test="${not empty pendingMerchants}">
                        <span class="badge">${fn:length(pendingMerchants)}</span>
                    </c:if>
                </a>
                <a href="${pageContext.request.contextPath}/admin?tab=products" class="${tab == 'products' ? 'active' : ''}">
                    商品审核
                    <c:if test="${not empty pendingProducts}">
                        <span class="badge">${fn:length(pendingProducts)}</span>
                    </c:if>
                </a>
                <a href="${pageContext.request.contextPath}/admin?tab=orders" class="${tab == 'orders' ? 'active' : ''}">订单管理</a>
            </div>
        </div>

        <c:choose>
            <c:when test="${tab == 'users'}">
                <div class="card">
                    <h3 class="section-title">用户列表</h3>
                    <c:if test="${not empty users}">
                        <div class="table-wrapper">
                            <table class="table">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>用户名</th>
                                        <th>邮箱</th>
                                        <th>手机号</th>
                                        <th>角色</th>
                                        <th>状态</th>
                                        <th>注册时间</th>
                                        <th>操作</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${users}" var="user">
                                        <tr>
                                            <td style="font-weight:600; color:#333;">${user.id}</td>
                                            <td style="font-weight:600; color:#333;">${user.username}</td>
                                            <td>${user.email}</td>
                                            <td>${user.phone}</td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${user.role == 0}"><span class="role-badge role-user">普通用户</span></c:when>
                                                    <c:when test="${user.role == 1}"><span class="role-badge role-merchant">商家</span></c:when>
                                                    <c:when test="${user.role == 2}"><span class="role-badge role-admin">管理员</span></c:when>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${user.status == 0}"><span class="status-badge status-active">正常</span></c:when>
                                                    <c:when test="${user.status == 1}"><span class="status-badge status-disabled">禁用</span></c:when>
                                                </c:choose>
                                            </td>
                                            <td><fmt:formatDate value="${user.createTime}" pattern="yyyy-MM-dd" /></td>
                                            <td>
                                                <c:if test="${user.role != 2}">
                                                    <div class="action-cell">
                                                        <c:choose>
                                                            <c:when test="${user.status == 0}">
                                                                <form action="${pageContext.request.contextPath}/admin" method="post" style="display:inline;">
                                                                    <input type="hidden" name="action" value="disableUser">
                                                                    <input type="hidden" name="id" value="${user.id}">
                                                                    <button type="submit" class="btn btn-danger" onclick="return confirm('确定禁用该用户吗？')">禁用</button>
                                                                </form>
                                                            </c:when>
                                                            <c:when test="${user.status == 1}">
                                                                <form action="${pageContext.request.contextPath}/admin" method="post" style="display:inline;">
                                                                    <input type="hidden" name="action" value="enableUser">
                                                                    <input type="hidden" name="id" value="${user.id}">
                                                                    <button type="submit" class="btn btn-success">启用</button>
                                                                </form>
                                                            </c:when>
                                                        </c:choose>
                                                    </div>
                                                </c:if>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:if>
                    <c:if test="${empty users}">
                        <div class="empty-state">
                            <div class="icon">👥</div>
                            <p>暂无用户数据</p>
                        </div>
                    </c:if>
                </div>
            </c:when>

            <c:when test="${tab == 'merchants'}">
                <div class="card">
                    <h3 class="section-title">待审核商家 <c:if test="${not empty pendingMerchants}"><span class="badge">${fn:length(pendingMerchants)}</span></c:if></h3>
                    <c:if test="${not empty pendingMerchants}">
                        <div class="table-wrapper">
                            <table class="table">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>用户ID</th>
                                        <th>店铺名称</th>
                                        <th>描述</th>
                                        <th>地址</th>
                                        <th>联系方式</th>
                                        <th>申请时间</th>
                                        <th>操作</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${pendingMerchants}" var="merchant">
                                        <tr>
                                            <td style="font-weight:600; color:#333;">${merchant.id}</td>
                                            <td>${merchant.userId}</td>
                                            <td style="font-weight:600; color:#333;">${merchant.storeName}</td>
                                            <td>${fn:substring(merchant.description, 0, 20)}${fn:length(merchant.description) > 20 ? '...' : ''}</td>
                                            <td>${merchant.address}</td>
                                            <td>${merchant.contact}</td>
                                            <td><fmt:formatDate value="${merchant.createTime}" pattern="yyyy-MM-dd" /></td>
                                            <td>
                                                <div class="action-cell">
                                                    <form action="${pageContext.request.contextPath}/admin" method="post" style="display:inline;">
                                                        <input type="hidden" name="action" value="approveMerchant">
                                                        <input type="hidden" name="id" value="${merchant.id}">
                                                        <input type="hidden" name="userId" value="${merchant.userId}">
                                                        <button type="submit" class="btn btn-success" onclick="return confirm('确定通过该商家申请吗？')">通过</button>
                                                    </form>
                                                    <form action="${pageContext.request.contextPath}/admin" method="post" style="display:inline;">
                                                        <input type="hidden" name="action" value="rejectMerchant">
                                                        <input type="hidden" name="id" value="${merchant.id}">
                                                        <button type="submit" class="btn btn-danger" onclick="return confirm('确定拒绝该商家申请吗？')">拒绝</button>
                                                    </form>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:if>
                    <c:if test="${empty pendingMerchants}">
                        <div class="empty-state">
                            <div class="icon">✅</div>
                            <p>暂无待审核商家</p>
                        </div>
                    </c:if>
                </div>

                <div class="card">
                    <h3 class="section-title">已审核商家</h3>
                    <c:if test="${not empty approvedMerchants}">
                        <div class="table-wrapper">
                            <table class="table">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>用户ID</th>
                                        <th>店铺名称</th>
                                        <th>状态</th>
                                        <th>申请时间</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${approvedMerchants}" var="merchant">
                                        <tr>
                                            <td style="font-weight:600; color:#333;">${merchant.id}</td>
                                            <td>${merchant.userId}</td>
                                            <td style="font-weight:600; color:#333;">${merchant.storeName}</td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${merchant.status == 1}"><span class="status-badge status-active">已通过</span></c:when>
                                                    <c:when test="${merchant.status == 2}"><span class="status-badge status-rejected">已拒绝</span></c:when>
                                                </c:choose>
                                            </td>
                                            <td><fmt:formatDate value="${merchant.createTime}" pattern="yyyy-MM-dd" /></td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:if>
                    <c:if test="${empty approvedMerchants}">
                        <div class="empty-state">
                            <div class="icon">📋</div>
                            <p>暂无已审核商家记录</p>
                        </div>
                    </c:if>
                </div>
            </c:when>

            <c:when test="${tab == 'products'}">
                <div class="card">
                    <h3 class="section-title">待审核商品 <c:if test="${not empty pendingProducts}"><span class="badge">${fn:length(pendingProducts)}</span></c:if></h3>
                    <c:if test="${not empty pendingProducts}">
                        <div class="table-wrapper">
                            <table class="table">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>商品名称</th>
                                        <th>分类</th>
                                        <th>团购价</th>
                                        <th>原价</th>
                                        <th>库存</th>
                                        <th>商家ID</th>
                                        <th>发布时间</th>
                                        <th>操作</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${pendingProducts}" var="product">
                                        <tr>
                                            <td style="font-weight:600; color:#333;">${product.id}</td>
                                            <td style="font-weight:600; color:#333;">${product.name}</td>
                                            <td>${product.category}</td>
                                            <td style="color:#ff5000; font-weight:600;">¥${product.price}</td>
                                            <td style="color:#999; text-decoration:line-through;">¥${product.originalPrice}</td>
                                            <td>${product.stock}</td>
                                            <td>${product.merchantId}</td>
                                            <td><fmt:formatDate value="${product.createTime}" pattern="yyyy-MM-dd" /></td>
                                            <td>
                                                <div class="action-cell">
                                                    <form action="${pageContext.request.contextPath}/admin" method="post" style="display:inline;">
                                                        <input type="hidden" name="action" value="approveProduct">
                                                        <input type="hidden" name="id" value="${product.id}">
                                                        <button type="submit" class="btn btn-success" onclick="return confirm('确定通过该商品审核吗？')">通过</button>
                                                    </form>
                                                    <form action="${pageContext.request.contextPath}/admin" method="post" style="display:inline;">
                                                        <input type="hidden" name="action" value="rejectProduct">
                                                        <input type="hidden" name="id" value="${product.id}">
                                                        <button type="submit" class="btn btn-danger" onclick="return confirm('确定拒绝该商品审核吗？')">拒绝</button>
                                                    </form>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:if>
                    <c:if test="${empty pendingProducts}">
                        <div class="empty-state">
                            <div class="icon">✅</div>
                            <p>暂无待审核商品</p>
                        </div>
                    </c:if>
                </div>
            </c:when>

            <c:when test="${tab == 'orders'}">
                <div class="card">
                    <h3 class="section-title">订单列表</h3>
                    <c:if test="${not empty orders}">
                        <div class="table-wrapper">
                            <table class="table">
                                <thead>
                                    <tr>
                                        <th>订单号</th>
                                        <th>用户ID</th>
                                        <th>商家ID</th>
                                        <th>商品ID</th>
                                        <th>数量</th>
                                        <th>金额</th>
                                        <th>状态</th>
                                        <th>创建时间</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${orders}" var="order">
                                        <tr>
                                            <td style="font-weight:600; color:#333;">${order.orderNo}</td>
                                            <td>${order.userId}</td>
                                            <td>${order.merchantId}</td>
                                            <td>${order.productId}</td>
                                            <td>${order.quantity}</td>
                                            <td style="color:#ff5000; font-weight:600;">¥${order.totalPrice}</td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${order.status == 0}"><span class="status-badge status-pending">待支付</span></c:when>
                                                    <c:when test="${order.status == 1}"><span class="status-badge status-active">已支付</span></c:when>
                                                    <c:when test="${order.status == 2}"><span class="status-badge status-active">已完成</span></c:when>
                                                    <c:when test="${order.status == 3}"><span class="status-badge status-disabled">已取消</span></c:when>
                                                </c:choose>
                                            </td>
                                            <td><fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm" /></td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:if>
                    <c:if test="${empty orders}">
                        <div class="empty-state">
                            <div class="icon">📋</div>
                            <p>暂无订单记录</p>
                        </div>
                    </c:if>
                </div>
            </c:when>

            <c:otherwise>
                <div class="card">
                    <div class="dashboard-card">
                        <div class="icon">🎛️</div>
                        <h3>欢迎使用团购网管理后台</h3>
                        <p>作为管理员，您可以管理平台用户、审核商家入驻申请、审核商品发布申请、查看订单记录等。</p>
                        <div class="quick-actions">
                            <a href="${pageContext.request.contextPath}/admin?tab=users" class="quick-action-item">👥 用户管理</a>
                            <a href="${pageContext.request.contextPath}/admin?tab=merchants" class="quick-action-item">🏪 商家审核</a>
                            <a href="${pageContext.request.contextPath}/admin?tab=products" class="quick-action-item">📦 商品审核</a>
                            <a href="${pageContext.request.contextPath}/admin?tab=orders" class="quick-action-item">📋 订单管理</a>
                        </div>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>
