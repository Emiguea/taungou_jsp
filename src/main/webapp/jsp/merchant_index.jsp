<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>商家中心 - 团购网</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: "Microsoft YaHei", "Helvetica Neue", Helvetica, Arial, sans-serif; background: #f4f4f4; min-height: 100vh; }
        .top-nav { background: linear-gradient(to right, #ff5000, #ff6600); height: 32px; color: white; line-height: 32px; padding: 0 20px; font-size: 12px; }
        .top-nav a { color: white; text-decoration: none; margin-left: 15px; transition: color 0.3s; }
        .top-nav a:hover { color: #ffd; }
        .header { background: white; border-bottom: 2px solid #ff5000; padding: 20px 0; box-shadow: 0 2px 8px rgba(0,0,0,0.08); }
        .header-inner { max-width: 1200px; margin: 0 auto; padding: 0 20px; display: flex; justify-content: space-between; align-items: center; }
        .logo { display: flex; align-items: center; }
        .logo h1 { font-size: 24px; color: #ff5000; font-weight: bold; }
        .logo span { margin-left: 15px; padding-left: 15px; border-left: 2px solid #eee; color: #666; font-size: 16px; }
        .user-info { display: flex; align-items: center; gap: 20px; font-size: 14px; }
        .user-info .user-name { color: #333; font-weight: bold; }
        .user-info a { color: #666; text-decoration: none; transition: color 0.3s; }
        .user-info a:hover { color: #ff5000; }
        .container { max-width: 1200px; margin: 20px auto; padding: 0 20px; }
        .tabs-wrapper { background: white; border-radius: 8px; padding: 10px 20px; margin-bottom: 20px; box-shadow: 0 2px 12px rgba(0,0,0,0.06); }
        .tabs { display: flex; gap: 5px; }
        .tabs a { padding: 12px 30px; text-decoration: none; color: #666; border-radius: 6px; font-size: 14px; font-weight: 500; transition: all 0.3s ease; border: 1px solid transparent; }
        .tabs a:hover { background: #fff5f0; color: #ff5000; }
        .tabs a.active { background: linear-gradient(135deg, #ff5000, #ff6600); color: white; box-shadow: 0 4px 12px rgba(255,80,0,0.3); }
        .page-title { font-size: 20px; color: #333; margin-bottom: 20px; font-weight: bold; display: flex; align-items: center; }
        .page-title::before { content: ''; display: inline-block; width: 4px; height: 20px; background: linear-gradient(180deg, #ff5000, #ff6600); margin-right: 12px; border-radius: 2px; }
        .stats { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; margin-bottom: 25px; }
        .stat-item { background: white; padding: 25px 20px; border-radius: 12px; text-align: center; box-shadow: 0 2px 12px rgba(0,0,0,0.06); transition: all 0.3s ease; position: relative; overflow: hidden; }
        .stat-item::before { content: ''; position: absolute; top: 0; left: 0; right: 0; height: 3px; background: linear-gradient(90deg, #ff5000, #ff8c00); }
        .stat-item:hover { transform: translateY(-3px); box-shadow: 0 8px 24px rgba(0,0,0,0.1); }
        .stat-number { font-size: 36px; font-weight: bold; background: linear-gradient(135deg, #ff5000, #ff6600); -webkit-background-clip: text; -webkit-text-fill-color: transparent; background-clip: text; }
        .stat-label { color: #999; margin-top: 10px; font-size: 14px; }
        .card { background: white; border-radius: 12px; padding: 25px; box-shadow: 0 2px 12px rgba(0,0,0,0.06); margin-bottom: 20px; }
        .section-title { font-size: 18px; color: #333; margin-bottom: 20px; font-weight: bold; padding-bottom: 15px; border-bottom: 2px solid #f5f5f5; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; color: #333; font-weight: 500; font-size: 14px; }
        .form-group input, .form-group textarea, .form-group select { width: 100%; padding: 12px 15px; border: 1px solid #e8e8e8; border-radius: 8px; font-size: 14px; transition: all 0.3s; background: #fafafa; }
        .form-group input:focus, .form-group textarea:focus, .form-group select:focus { outline: none; border-color: #ff5000; background: white; box-shadow: 0 0 0 3px rgba(255,80,0,0.1); }
        .form-group textarea { resize: vertical; min-height: 120px; line-height: 1.6; }
        .form-row { display: grid; grid-template-columns: repeat(2, 1fr); gap: 20px; }
        .btn { padding: 12px 35px; background: linear-gradient(135deg, #ff5000, #ff6600); color: white; border: none; border-radius: 8px; cursor: pointer; font-size: 14px; font-weight: 500; transition: all 0.3s ease; box-shadow: 0 4px 12px rgba(255,80,0,0.3); }
        .btn:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(255,80,0,0.4); }
        .btn:active { transform: translateY(0); }
        .btn-small { padding: 8px 20px; font-size: 12px; box-shadow: 0 2px 8px rgba(255,80,0,0.25); }
        .btn-secondary { background: #f5f5f5; color: #666; box-shadow: none; }
        .btn-secondary:hover { background: #eee; color: #333; transform: none; box-shadow: none; }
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
        .alert { padding: 15px 20px; border-radius: 8px; margin-bottom: 20px; font-size: 14px; }
        .alert-success { background: #f6ffed; border: 1px solid #b7eb8f; color: #52c41a; }
        .alert-error { background: #fff1f0; border: 1px solid #ffa39e; color: #ff4d4f; }
        .alert-warning { background: #fffbe6; border: 1px solid #ffe58f; color: #faad14; }
        .empty-state { text-align: center; padding: 60px 20px; color: #999; }
        .empty-state svg { width: 80px; height: 80px; margin-bottom: 20px; opacity: 0.5; }
        .empty-state p { font-size: 16px; }
        .status-card { background: linear-gradient(135deg, #fff9f5, #fff); border: 1px solid #ffe4d4; border-radius: 12px; padding: 30px; text-align: center; }
        .status-card .icon { font-size: 48px; margin-bottom: 15px; }
        .status-card h3 { font-size: 18px; color: #333; margin-bottom: 10px; }
        .status-card p { color: #666; margin-bottom: 20px; line-height: 1.6; }
        .price-box { display: flex; align-items: baseline; gap: 10px; }
        .price-current { font-size: 24px; color: #ff5000; font-weight: bold; }
        .price-original { font-size: 14px; color: #999; text-decoration: line-through; }
        .action-links { display: flex; gap: 15px; }
        .action-links a { color: #ff5000; text-decoration: none; font-size: 13px; }
        .action-links a:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <div class="top-nav">
        <div style="max-width:1200px; margin:0 auto; display:flex; justify-content:space-between;">
            <div>欢迎来到团购网！</div>
            <div>
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <span>您好，<a href="${pageContext.request.contextPath}/merchant" style="font-weight:bold;">${sessionScope.user.username}</a></span>
                        <a href="${pageContext.request.contextPath}/logout">退出</a>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/jsp/login.jsp">请登录</a>
                        <a href="${pageContext.request.contextPath}/jsp/register.jsp">免费注册</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <div class="header">
        <div class="header-inner">
            <div class="logo">
                <h1>团购网</h1>
                <span>商家中心</span>
            </div>
            <div class="user-info">
                <a href="${pageContext.request.contextPath}/index.jsp">← 返回首页</a>
                <span class="user-name">${sessionScope.user.username}</span>
            </div>
        </div>
    </div>

    <div class="container">
        <h2 class="page-title">商家工作台</h2>

        <c:if test="${not empty success}">
            <div class="alert alert-success">✓ ${success}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-error">✗ ${error}</div>
        </c:if>

        <c:choose>
            <c:when test="${merchant == null || merchant.status != 1}">
                <div class="status-card">
                    <c:choose>
                        <c:when test="${merchant == null}">
                            <div class="icon">📝</div>
                            <h3>立即申请入驻</h3>
                            <p>您还没有提交商家入驻申请，提交审核通过后即可发布团购商品</p>
                            <a href="${pageContext.request.contextPath}/jsp/merchant_apply.jsp" class="btn">立即申请入驻</a>
                        </c:when>
                        <c:when test="${merchant.status == 0}">
                            <div class="icon">⏳</div>
                            <h3>申请审核中</h3>
                            <p>您的商家入驻申请正在审核中，请耐心等待，审核结果将通过站内消息通知您</p>
                            <div class="alert alert-warning">温馨提示：审核通常在1-3个工作日内完成</div>
                        </c:when>
                        <c:when test="${merchant.status == 2}">
                            <div class="icon">❌</div>
                            <h3>申请未通过</h3>
                            <p>您的商家入驻申请被拒绝，请检查信息后重新提交申请</p>
                            <c:if test="${not empty merchant.description}">
                                <div class="alert alert-error">拒绝原因：${merchant.description}</div>
                            </c:if>
                            <a href="${pageContext.request.contextPath}/jsp/merchant_apply.jsp" class="btn">重新申请入驻</a>
                        </c:when>
                    </c:choose>
                </div>
            </c:when>
            <c:otherwise>
                <div class="stats">
                    <div class="stat-item">
                        <div class="stat-number">${productCount}</div>
                        <div class="stat-label">在售商品</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-number">${orderCount}</div>
                        <div class="stat-label">订单总数</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-number">${announcementCount}</div>
                        <div class="stat-label">公告数量</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-number">¥${totalSales}</div>
                        <div class="stat-label">总销售额</div>
                    </div>
                </div>

                <div class="tabs-wrapper">
                    <div class="tabs">
                        <a href="${pageContext.request.contextPath}/merchant?tab=products" class="${tab == 'products' || empty tab ? 'active' : ''}">商品管理</a>
                        <a href="${pageContext.request.contextPath}/merchant?tab=orders" class="${tab == 'orders' ? 'active' : ''}">订单管理</a>
                        <a href="${pageContext.request.contextPath}/merchant?tab=add_product" class="${tab == 'add_product' ? 'active' : ''}">发布商品</a>
                        <a href="${pageContext.request.contextPath}/merchant?tab=announcements" class="${tab == 'announcements' ? 'active' : ''}">公告管理</a>
                    </div>
                </div>

                <c:choose>
                    <c:when test="${tab == 'add_product'}">
                        <div class="card">
                            <h3 class="section-title">发布团购商品</h3>
                            <form action="${pageContext.request.contextPath}/merchant" method="post">
                                <input type="hidden" name="action" value="addProduct">
                                <div class="form-row">
                                    <div class="form-group">
                                        <label>商品名称</label>
                                        <input type="text" name="name" required placeholder="请输入商品名称">
                                    </div>
                                    <div class="form-group">
                                        <label>商品分类</label>
                                        <select name="category" required>
                                            <option value="">请选择分类</option>
                                            <option value="美食">🍜 美食</option>
                                            <option value="休闲娱乐">🎮 休闲娱乐</option>
                                            <option value="生活服务">🏠 生活服务</option>
                                            <option value="旅游出行">✈️ 旅游出行</option>
                                            <option value="美容保健">💆 美容保健</option>
                                        </select>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label>商品描述</label>
                                    <textarea name="description" required placeholder="请详细描述商品特点、使用说明等"></textarea>
                                </div>
                                <div class="form-row">
                                    <div class="form-group">
                                        <label>原价（元）</label>
                                        <input type="number" step="0.01" name="originalPrice" required placeholder="例如：199">
                                    </div>
                                    <div class="form-group">
                                        <label>团购价（元）</label>
                                        <input type="number" step="0.01" name="price" required placeholder="团购优惠价">
                                    </div>
                                    <div class="form-group">
                                        <label>库存数量</label>
                                        <input type="number" name="stock" required placeholder="请输入库存数量">
                                    </div>
                                    <div class="form-group">
                                        <label>团购截止时间</label>
                                        <input type="datetime-local" name="endTime" required>
                                    </div>
                                </div>
                                <div style="margin-top: 30px;">
                                    <button type="submit" class="btn">发布商品</button>
                                    <a href="${pageContext.request.contextPath}/merchant?tab=products" class="btn btn-secondary" style="margin-left: 15px; text-decoration:none; display:inline-block;">取消</a>
                                </div>
                            </form>
                        </div>
                    </c:when>

                    <c:when test="${tab == 'orders'}">
                        <div class="card">
                            <h3 class="section-title">订单管理</h3>
                            <c:if test="${not empty orders}">
                                <div class="table-wrapper">
                                    <table class="table">
                                        <thead>
                                            <tr>
                                                <th>订单号</th>
                                                <th>商品ID</th>
                                                <th>数量</th>
                                                <th>订单金额</th>
                                                <th>订单状态</th>
                                                <th>创建时间</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach items="${orders}" var="order">
                                                <tr>
                                                    <td style="font-weight:600; color:#333;">${order.orderNo}</td>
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
                                    <div style="font-size:64px; margin-bottom:20px;">📋</div>
                                    <p>暂无订单记录</p>
                                </div>
                            </c:if>
                        </div>
                    </c:when>

                    <c:when test="${tab == 'announcements'}">
                        <div class="card">
                            <h3 class="section-title">发布公告</h3>
                            <form action="${pageContext.request.contextPath}/merchant" method="post">
                                <input type="hidden" name="action" value="addAnnouncement">
                                <div class="form-group">
                                    <label>公告标题</label>
                                    <input type="text" name="title" required placeholder="请输入公告标题">
                                </div>
                                <div class="form-group">
                                    <label>公告内容</label>
                                    <textarea name="content" required placeholder="请输入公告详细内容"></textarea>
                                </div>
                                <button type="submit" class="btn">发布公告</button>
                            </form>
                        </div>

                        <div class="card">
                            <h3 class="section-title">公告列表</h3>
                            <c:if test="${not empty announcements}">
                                <div class="table-wrapper">
                                    <table class="table">
                                        <thead>
                                            <tr>
                                                <th>公告标题</th>
                                                <th>内容摘要</th>
                                                <th>发布时间</th>
                                                <th>操作</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach items="${announcements}" var="ann">
                                                <tr>
                                                    <td style="font-weight:600; color:#333;">${ann.title}</td>
                                                    <td>${fn:substring(ann.content, 0, 40)}${fn:length(ann.content) > 40 ? '...' : ''}</td>
                                                    <td><fmt:formatDate value="${ann.createTime}" pattern="yyyy-MM-dd HH:mm" /></td>
                                                    <td>
                                                        <form action="${pageContext.request.contextPath}/merchant" method="post" style="display:inline;">
                                                            <input type="hidden" name="action" value="deleteAnnouncement">
                                                            <input type="hidden" name="id" value="${ann.id}">
                                                            <button type="submit" class="btn btn-small btn-secondary" onclick="return confirm('确定删除该公告吗？')">删除</button>
                                                        </form>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </c:if>
                            <c:if test="${empty announcements}">
                                <div class="empty-state">
                                    <div style="font-size:64px; margin-bottom:20px;">📢</div>
                                    <p>暂无公告</p>
                                </div>
                            </c:if>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <div class="card">
                            <h3 class="section-title">商品列表</h3>
                            <c:if test="${not empty products}">
                                <div class="table-wrapper">
                                    <table class="table">
                                        <thead>
                                            <tr>
                                                <th>商品名称</th>
                                                <th>分类</th>
                                                <th>团购价</th>
                                                <th>原价</th>
                                                <th>库存</th>
                                                <th>已售</th>
                                                <th>状态</th>
                                                <th>发布时间</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach items="${products}" var="product">
                                                <tr>
                                                    <td style="font-weight:600; color:#333;">${product.name}</td>
                                                    <td>${product.category}</td>
                                                    <td style="color:#ff5000; font-weight:600;">¥${product.price}</td>
                                                    <td style="color:#999; text-decoration:line-through;">¥${product.originalPrice}</td>
                                                    <td>${product.stock}</td>
                                                    <td>${product.sold}</td>
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${product.status == 0}"><span class="status-badge status-pending">待审核</span></c:when>
                                                            <c:when test="${product.status == 1}"><span class="status-badge status-active">上架中</span></c:when>
                                                            <c:when test="${product.status == 2}"><span class="status-badge status-disabled">已下架</span></c:when>
                                                            <c:when test="${product.status == 3}"><span class="status-badge status-rejected">审核拒绝</span></c:when>
                                                        </c:choose>
                                                    </td>
                                                    <td><fmt:formatDate value="${product.createTime}" pattern="yyyy-MM-dd" /></td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </c:if>
                            <c:if test="${empty products}">
                                <div class="empty-state">
                                    <div style="font-size:64px; margin-bottom:20px;">📦</div>
                                    <p>暂无商品，快去发布吧！</p>
                                    <a href="${pageContext.request.contextPath}/merchant?tab=add_product" class="btn" style="margin-top:20px; display:inline-block;">发布商品</a>
                                </div>
                            </c:if>
                        </div>
                    </c:otherwise>
                </c:choose>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>
