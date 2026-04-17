<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>商家中心 - 团购网</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f5f5f5; }
        .header { background: #ff6700; color: white; padding: 15px 20px; display: flex; justify-content: space-between; align-items: center; }
        .header h1 { font-size: 24px; }
        .nav a { color: white; text-decoration: none; margin-left: 20px; }
        .nav a:hover { text-decoration: underline; }
        .container { max-width: 1200px; margin: 20px auto; padding: 0 20px; }
        .tabs { background: white; border-radius: 5px; padding: 10px; margin-bottom: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); display: flex; gap: 10px; }
        .tabs a { padding: 10px 20px; text-decoration: none; color: #666; border-radius: 3px; }
        .tabs a:hover, .tabs a.active { background: #ff6700; color: white; }
        .card { background: white; border-radius: 5px; padding: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); margin-bottom: 20px; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 5px; color: #666; }
        .form-group input, .form-group textarea, .form-group select { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; }
        .form-group input:focus, .form-group textarea:focus, .form-group select:focus { outline: none; border-color: #ff6700; }
        .form-group textarea { resize: vertical; min-height: 100px; }
        .btn { padding: 12px 30px; background: #ff6700; color: white; border: none; border-radius: 4px; cursor: pointer; font-size: 14px; }
        .btn:hover { background: #ff8c33; }
        .btn-small { padding: 8px 15px; font-size: 12px; }
        .table { width: 100%; border-collapse: collapse; }
        .table th, .table td { padding: 12px; text-align: left; border-bottom: 1px solid #eee; }
        .table th { background: #f5f5f5; font-weight: bold; }
        .status-0 { color: #ff6700; }
        .status-1 { color: #388e3c; }
        .status-2 { color: #d32f2f; }
        .status-3 { color: #999; }
        .page-title { font-size: 24px; color: #333; margin-bottom: 20px; }
        .stats { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; margin-bottom: 20px; }
        .stat-item { background: white; padding: 20px; border-radius: 5px; text-align: center; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        .stat-number { font-size: 32px; font-weight: bold; color: #ff6700; }
        .stat-label { color: #666; margin-top: 10px; }
        .success { color: #388e3c; padding: 10px; background: #e8f5e9; border-radius: 4px; margin-bottom: 20px; }
        .error { color: #d32f2f; padding: 10px; background: #ffebee; border-radius: 4px; margin-bottom: 20px; }
        .section-title { font-size: 18px; color: #333; margin-bottom: 15px; padding-bottom: 10px; border-bottom: 2px solid #ff6700; }
    </style>
</head>
<body>
    <div class="header">
        <h1>团购网 - 商家中心</h1>
        <div class="nav">
            <a href="${pageContext.request.contextPath}/index.jsp">返回首页</a>
            <a href="${pageContext.request.contextPath}/merchant">商家中心</a>
            <a href="${pageContext.request.contextPath}/logout">退出</a>
        </div>
    </div>

    <div class="container">
        <h2 class="page-title">商家中心</h2>
        
        <c:if test="${not empty success}">
            <div class="success">${success}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="error">${error}</div>
        </c:if>

        <c:choose>
            <c:when test="${merchant == null || merchant.status != 1}">
                <div class="card">
                    <h3 class="section-title">商家状态</h3>
                    <c:choose>
                        <c:when test="${merchant == null}">
                            <p>您还没有提交商家入驻申请，请 <a href="${pageContext.request.contextPath}/jsp/merchant_apply.jsp">点击这里</a> 申请入驻。</p>
                        </c:when>
                        <c:when test="${merchant.status == 0}">
                            <p>您的商家入驻申请正在审核中，请耐心等待...</p>
                        </c:when>
                        <c:when test="${merchant.status == 2}">
                            <p>您的商家入驻申请被拒绝，请重新提交申请。</p>
                            <p>原因：<c:out value="${merchant.description}" /></p>
                            <a href="${pageContext.request.contextPath}/jsp/merchant_apply.jsp" class="btn" style="margin-top:20px;">重新申请</a>
                        </c:when>
                    </c:choose>
                </div>
            </c:when>
            <c:otherwise>
                <div class="stats">
                    <div class="stat-item">
                        <div class="stat-number">${productCount}</div>
                        <div class="stat-label">商品数量</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-number">${orderCount}</div>
                        <div class="stat-label">订单数量</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-number">${announcementCount}</div>
                        <div class="stat-label">公告数量</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-number">¥${totalSales}</div>
                        <div class="stat-label">销售额</div>
                    </div>
                </div>

                <div class="tabs">
                    <a href="${pageContext.request.contextPath}/merchant?tab=products" class="${tab == 'products' ? 'active' : ''}">商品管理</a>
                    <a href="${pageContext.request.contextPath}/merchant?tab=orders" class="${tab == 'orders' ? 'active' : ''}">订单管理</a>
                    <a href="${pageContext.request.contextPath}/merchant?tab=add_product" class="${tab == 'add_product' ? 'active' : ''}">发布商品</a>
                    <a href="${pageContext.request.contextPath}/merchant?tab=announcements" class="${tab == 'announcements' ? 'active' : ''}">公告管理</a>
                </div>

                <c:choose>
                    <c:when test="${tab == 'add_product'}">
                        <div class="card">
                            <h3 class="section-title">发布团购商品</h3>
                            <form action="${pageContext.request.contextPath}/merchant" method="post">
                                <input type="hidden" name="action" value="addProduct">
                                <div class="form-group">
                                    <label>商品名称</label>
                                    <input type="text" name="name" required placeholder="请输入商品名称">
                                </div>
                                <div class="form-group">
                                    <label>商品分类</label>
                                    <select name="category" required>
                                        <option value="美食">美食</option>
                                        <option value="休闲娱乐">休闲娱乐</option>
                                        <option value="生活服务">生活服务</option>
                                        <option value="旅游出行">旅游出行</option>
                                        <option value="美容保健">美容保健</option>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label>商品描述</label>
                                    <textarea name="description" required placeholder="请输入商品描述"></textarea>
                                </div>
                                <div class="form-group">
                                    <label>原价</label>
                                    <input type="number" step="0.01" name="originalPrice" required placeholder="请输入原价">
                                </div>
                                <div class="form-group">
                                    <label>团购价</label>
                                    <input type="number" step="0.01" name="price" required placeholder="请输入团购价">
                                </div>
                                <div class="form-group">
                                    <label>库存数量</label>
                                    <input type="number" name="stock" required placeholder="请输入库存数量">
                                </div>
                                <button type="submit" class="btn">发布商品</button>
                            </form>
                        </div>
                    </c:when>

                    <c:when test="${tab == 'orders'}">
                        <div class="card">
                            <h3 class="section-title">订单管理</h3>
                            <c:if test="${not empty orders}">
                                <table class="table">
                                    <thead>
                                        <tr>
                                            <th>订单号</th>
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
                                                <td>${order.orderNo}</td>
                                                <td>${order.productId}</td>
                                                <td>${order.quantity}</td>
                                                <td>¥${order.totalPrice}</td>
                                                <td class="status-${order.status}">
                                                    <c:choose>
                                                        <c:when test="${order.status == 0}">待支付</c:when>
                                                        <c:when test="${order.status == 1}">已支付</c:when>
                                                        <c:when test="${order.status == 2}">已完成</c:when>
                                                        <c:when test="${order.status == 3}">已取消</c:when>
                                                    </c:choose>
                                                </td>
                                                <td><fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm" /></td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </c:if>
                            <c:if test="${empty orders}">
                                <p>暂无订单</p>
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
                                    <textarea name="content" required placeholder="请输入公告内容"></textarea>
                                </div>
                                <button type="submit" class="btn">发布公告</button>
                            </form>
                        </div>

                        <div class="card">
                            <h3 class="section-title">公告列表</h3>
                            <c:if test="${not empty announcements}">
                                <table class="table">
                                    <thead>
                                        <tr>
                                            <th>标题</th>
                                            <th>内容</th>
                                            <th>发布时间</th>
                                            <th>操作</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${announcements}" var="ann">
                                            <tr>
                                                <td>${ann.title}</td>
                                                <td>${fn:substring(ann.content, 0, 30)}...</td>
                                                <td><fmt:formatDate value="${ann.createTime}" pattern="yyyy-MM-dd HH:mm" /></td>
                                                <td>
                                                    <form action="${pageContext.request.contextPath}/merchant" method="post" style="display:inline;">
                                                        <input type="hidden" name="action" value="deleteAnnouncement">
                                                        <input type="hidden" name="id" value="${ann.id}">
                                                        <button type="submit" class="btn btn-small" onclick="return confirm('确定删除？')">删除</button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </c:if>
                            <c:if test="${empty announcements}">
                                <p>暂无公告</p>
                            </c:if>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <div class="card">
                            <h3 class="section-title">商品列表</h3>
                            <c:if test="${not empty products}">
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
                                                <td>${product.name}</td>
                                                <td>${product.category}</td>
                                                <td>¥${product.price}</td>
                                                <td>¥${product.originalPrice}</td>
                                                <td>${product.stock}</td>
                                                <td>${product.sold}</td>
                                                <td class="status-${product.status}">
                                                    <c:choose>
                                                        <c:when test="${product.status == 0}">待审核</c:when>
                                                        <c:when test="${product.status == 1}">上架中</c:when>
                                                        <c:when test="${product.status == 2}">已下架</c:when>
                                                        <c:when test="${product.status == 3}">审核拒绝</c:when>
                                                    </c:choose>
                                                </td>
                                                <td><fmt:formatDate value="${product.createTime}" pattern="yyyy-MM-dd" /></td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </c:if>
                            <c:if test="${empty products}">
                                <p>暂无商品</p>
                            </c:if>
                        </div>
                    </c:otherwise>
                </c:choose>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>
