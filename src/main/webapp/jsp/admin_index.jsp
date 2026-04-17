<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>管理后台 - 团购网</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f5f5f5; }
        .header { background: #333; color: white; padding: 15px 20px; display: flex; justify-content: space-between; align-items: center; }
        .header h1 { font-size: 24px; }
        .nav a { color: white; text-decoration: none; margin-left: 20px; }
        .nav a:hover { text-decoration: underline; }
        .container { max-width: 1400px; margin: 20px auto; padding: 0 20px; }
        .tabs { background: white; border-radius: 5px; padding: 10px; margin-bottom: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); display: flex; gap: 10px; }
        .tabs a { padding: 10px 20px; text-decoration: none; color: #666; border-radius: 3px; }
        .tabs a:hover, .tabs a.active { background: #333; color: white; }
        .card { background: white; border-radius: 5px; padding: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); margin-bottom: 20px; }
        .btn { padding: 8px 15px; border: none; border-radius: 3px; cursor: pointer; font-size: 12px; text-decoration: none; display: inline-block; }
        .btn-primary { background: #333; color: white; }
        .btn-primary:hover { background: #555; }
        .btn-success { background: #388e3c; color: white; }
        .btn-success:hover { background: #4caf50; }
        .btn-danger { background: #d32f2f; color: white; }
        .btn-danger:hover { background: #f44336; }
        .table { width: 100%; border-collapse: collapse; }
        .table th, .table td { padding: 12px; text-align: left; border-bottom: 1px solid #eee; }
        .table th { background: #f5f5f5; font-weight: bold; }
        .status-0 { color: #ff6700; }
        .status-1 { color: #388e3c; }
        .status-2 { color: #d32f2f; }
        .page-title { font-size: 24px; color: #333; margin-bottom: 20px; }
        .stats { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; margin-bottom: 20px; }
        .stat-item { background: white; padding: 20px; border-radius: 5px; text-align: center; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        .stat-number { font-size: 32px; font-weight: bold; color: #333; }
        .stat-label { color: #666; margin-top: 10px; }
        .success { color: #388e3c; padding: 10px; background: #e8f5e9; border-radius: 4px; margin-bottom: 20px; }
        .error { color: #d32f2f; padding: 10px; background: #ffebee; border-radius: 4px; margin-bottom: 20px; }
        .section-title { font-size: 18px; color: #333; margin-bottom: 15px; padding-bottom: 10px; border-bottom: 2px solid #333; }
        .role-0 { color: #666; }
        .role-1 { color: #ff6700; }
        .role-2 { color: #1976d2; }
    </style>
</head>
<body>
    <div class="header">
        <h1>团购网 - 管理后台</h1>
        <div class="nav">
            <a href="${pageContext.request.contextPath}/index.jsp">返回首页</a>
            <a href="${pageContext.request.contextPath}/admin">管理后台</a>
            <span>管理员：${sessionScope.user.username}</span>
            <a href="${pageContext.request.contextPath}/logout">退出</a>
        </div>
    </div>

    <div class="container">
        <h2 class="page-title">管理后台</h2>
        
        <c:if test="${not empty success}">
            <div class="success">${success}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="error">${error}</div>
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

        <div class="tabs">
            <a href="${pageContext.request.contextPath}/admin?tab=users" class="${tab == 'users' ? 'active' : ''}">用户管理</a>
            <a href="${pageContext.request.contextPath}/admin?tab=merchants" class="${tab == 'merchants' ? 'active' : ''}">商家审核</a>
            <a href="${pageContext.request.contextPath}/admin?tab=products" class="${tab == 'products' ? 'active' : ''}">商品审核</a>
            <a href="${pageContext.request.contextPath}/admin?tab=orders" class="${tab == 'orders' ? 'active' : ''}">订单管理</a>
        </div>

        <c:choose>
            <c:when test="${tab == 'users'}">
                <div class="card">
                    <h3 class="section-title">用户列表</h3>
                    <c:if test="${not empty users}">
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
                                        <td>${user.id}</td>
                                        <td>${user.username}</td>
                                        <td>${user.email}</td>
                                        <td>${user.phone}</td>
                                        <td class="role-${user.role}">
                                            <c:choose>
                                                <c:when test="${user.role == 0}">普通用户</c:when>
                                                <c:when test="${user.role == 1}">商家</c:when>
                                                <c:when test="${user.role == 2}">管理员</c:when>
                                            </c:choose>
                                        </td>
                                        <td class="status-${user.status}">
                                            <c:choose>
                                                <c:when test="${user.status == 0}">正常</c:when>
                                                <c:when test="${user.status == 1}">禁用</c:when>
                                            </c:choose>
                                        </td>
                                        <td><fmt:formatDate value="${user.createTime}" pattern="yyyy-MM-dd" /></td>
                                        <td>
                                            <c:if test="${user.role != 2}">
                                                <c:choose>
                                                    <c:when test="${user.status == 0}">
                                                        <form action="${pageContext.request.contextPath}/admin" method="post" style="display:inline;">
                                                            <input type="hidden" name="action" value="disableUser">
                                                            <input type="hidden" name="id" value="${user.id}">
                                                            <button type="submit" class="btn btn-danger" onclick="return confirm('确定禁用该用户？')">禁用</button>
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
                                            </c:if>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:if>
                    <c:if test="${empty users}">
                        <p>暂无用户</p>
                    </c:if>
                </div>
            </c:when>

            <c:when test="${tab == 'merchants'}">
                <div class="card">
                    <h3 class="section-title">待审核商家</h3>
                    <c:if test="${not empty pendingMerchants}">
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
                                        <td>${merchant.id}</td>
                                        <td>${merchant.userId}</td>
                                        <td>${merchant.storeName}</td>
                                        <td>${merchant.description}</td>
                                        <td>${merchant.address}</td>
                                        <td>${merchant.contact}</td>
                                        <td><fmt:formatDate value="${merchant.createTime}" pattern="yyyy-MM-dd" /></td>
                                        <td>
                                            <form action="${pageContext.request.contextPath}/admin" method="post" style="display:inline;">
                                                <input type="hidden" name="action" value="approveMerchant">
                                                <input type="hidden" name="id" value="${merchant.id}">
                                                <input type="hidden" name="userId" value="${merchant.userId}">
                                                <button type="submit" class="btn btn-success" onclick="return confirm('确定通过该商家申请？')">通过</button>
                                            </form>
                                            <form action="${pageContext.request.contextPath}/admin" method="post" style="display:inline;">
                                                <input type="hidden" name="action" value="rejectMerchant">
                                                <input type="hidden" name="id" value="${merchant.id}">
                                                <button type="submit" class="btn btn-danger" onclick="return confirm('确定拒绝该商家申请？')">拒绝</button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:if>
                    <c:if test="${empty pendingMerchants}">
                        <p>暂无待审核商家</p>
                    </c:if>
                </div>

                <div class="card">
                    <h3 class="section-title">已审核商家</h3>
                    <c:if test="${not empty approvedMerchants}">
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
                                        <td>${merchant.id}</td>
                                        <td>${merchant.userId}</td>
                                        <td>${merchant.storeName}</td>
                                        <td class="status-${merchant.status}">
                                            <c:choose>
                                                <c:when test="${merchant.status == 1}">已通过</c:when>
                                                <c:when test="${merchant.status == 2}">已拒绝</c:when>
                                            </c:choose>
                                        </td>
                                        <td><fmt:formatDate value="${merchant.createTime}" pattern="yyyy-MM-dd" /></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:if>
                    <c:if test="${empty approvedMerchants}">
                        <p>暂无已审核商家</p>
                    </c:if>
                </div>
            </c:when>

            <c:when test="${tab == 'products'}">
                <div class="card">
                    <h3 class="section-title">待审核商品</h3>
                    <c:if test="${not empty pendingProducts}">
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
                                        <td>${product.id}</td>
                                        <td>${product.name}</td>
                                        <td>${product.category}</td>
                                        <td>¥${product.price}</td>
                                        <td>¥${product.originalPrice}</td>
                                        <td>${product.stock}</td>
                                        <td>${product.merchantId}</td>
                                        <td><fmt:formatDate value="${product.createTime}" pattern="yyyy-MM-dd" /></td>
                                        <td>
                                            <form action="${pageContext.request.contextPath}/admin" method="post" style="display:inline;">
                                                <input type="hidden" name="action" value="approveProduct">
                                                <input type="hidden" name="id" value="${product.id}">
                                                <button type="submit" class="btn btn-success" onclick="return confirm('确定通过该商品审核？')">通过</button>
                                            </form>
                                            <form action="${pageContext.request.contextPath}/admin" method="post" style="display:inline;">
                                                <input type="hidden" name="action" value="rejectProduct">
                                                <input type="hidden" name="id" value="${product.id}">
                                                <button type="submit" class="btn btn-danger" onclick="return confirm('确定拒绝该商品审核？')">拒绝</button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:if>
                    <c:if test="${empty pendingProducts}">
                        <p>暂无待审核商品</p>
                    </c:if>
                </div>
            </c:when>

            <c:when test="${tab == 'orders'}">
                <div class="card">
                    <h3 class="section-title">订单列表</h3>
                    <c:if test="${not empty orders}">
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
                                        <td>${order.orderNo}</td>
                                        <td>${order.userId}</td>
                                        <td>${order.merchantId}</td>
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

            <c:otherwise>
                <div class="card">
                    <h3 class="section-title">欢迎使用管理后台</h3>
                    <p>请选择上方的管理选项进行操作。</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>
