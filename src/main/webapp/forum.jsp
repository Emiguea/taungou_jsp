<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>论坛 - 团购网</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: "Microsoft YaHei", "Helvetica Neue", Helvetica, Arial, sans-serif; background: #f5f5f5; min-height: 100vh; }
        .top-nav { background: linear-gradient(to right, #ff5000, #ff6600); height: 32px; color: white; line-height: 32px; padding: 0 20px; font-size: 12px; }
        .top-nav-inner { max-width: 1200px; margin: 0 auto; display: flex; justify-content: space-between; }
        .top-nav a { color: white; text-decoration: none; transition: color 0.3s; }
        .top-nav a:hover { color: #ffd; }
        .header { background: white; border-bottom: 2px solid #ff5000; padding: 15px 0; box-shadow: 0 2px 8px rgba(0,0,0,0.08); }
        .header-inner { max-width: 1200px; margin: 0 auto; padding: 0 20px; display: flex; justify-content: space-between; align-items: center; }
        .logo { display: flex; align-items: center; }
        .logo h1 { font-size: 24px; color: #ff5000; font-weight: bold; }
        .logo span { margin-left: 15px; padding-left: 15px; border-left: 2px solid #eee; color: #666; font-size: 16px; }
        .nav { display: flex; align-items: center; gap: 20px; font-size: 14px; }
        .nav a { color: #666; text-decoration: none; transition: color 0.3s; padding: 8px 0; }
        .nav a:hover { color: #ff5000; }
        .nav a.active { color: #ff5000; font-weight: bold; }
        .nav .user-name { color: #333; font-weight: 500; }
        .nav .divider { color: #e8e8e8; }
        .container { max-width: 1200px; margin: 25px auto; padding: 0 20px; }
        .page-title { font-size: 20px; color: #333; margin-bottom: 20px; font-weight: bold; display: flex; align-items: center; }
        .page-title::before { content: ''; display: inline-block; width: 4px; height: 20px; background: linear-gradient(180deg, #ff5000, #ff6600); margin-right: 12px; border-radius: 2px; }
        .main-content { display: grid; grid-template-columns: 1fr 300px; gap: 25px; }
        .post-box { background: white; border-radius: 12px; padding: 25px; box-shadow: 0 2px 12px rgba(0,0,0,0.06); margin-bottom: 20px; }
        .post-box-header { display: flex; align-items: center; margin-bottom: 15px; }
        .post-box-header .avatar { width: 48px; height: 48px; border-radius: 50%; background: linear-gradient(135deg, #ff5000, #ff6600); display: flex; align-items: center; justify-content: center; color: white; font-size: 20px; font-weight: bold; }
        .post-box-header .user-info { margin-left: 12px; }
        .post-box-header .user-info .name { font-size: 14px; font-weight: 600; color: #333; }
        .post-box-header .user-info .hint { font-size: 12px; color: #999; margin-top: 2px; }
        .post-box textarea { width: 100%; min-height: 100px; padding: 15px; border: 1px solid #e8e8e8; border-radius: 8px; font-size: 14px; line-height: 1.6; resize: vertical; transition: all 0.3s; background: #fafafa; }
        .post-box textarea:focus { outline: none; border-color: #ff5000; background: white; box-shadow: 0 0 0 3px rgba(255,80,0,0.1); }
        .post-box textarea::placeholder { color: #bbb; }
        .post-box-footer { display: flex; justify-content: space-between; align-items: center; margin-top: 15px; }
        .post-box-footer .char-count { font-size: 12px; color: #999; }
        .btn { padding: 12px 35px; border: none; border-radius: 8px; font-size: 14px; font-weight: 500; cursor: pointer; transition: all 0.3s ease; text-decoration: none; display: inline-block; }
        .btn-primary { background: linear-gradient(135deg, #ff5000, #ff6600); color: white; box-shadow: 0 4px 12px rgba(255,80,0,0.3); }
        .btn-primary:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(255,80,0,0.4); }
        .btn:disabled { background: #ccc; cursor: not-allowed; box-shadow: none; transform: none; }
        .messages-list { background: white; border-radius: 12px; box-shadow: 0 2px 12px rgba(0,0,0,0.06); overflow: hidden; }
        .messages-header { padding: 20px 25px; border-bottom: 1px solid #f5f5f5; display: flex; justify-content: space-between; align-items: center; }
        .messages-header h3 { font-size: 16px; color: #333; font-weight: bold; }
        .messages-header .count { background: #fff5f0; color: #ff5000; padding: 4px 12px; border-radius: 20px; font-size: 12px; font-weight: 500; }
        .message-item { padding: 20px 25px; border-bottom: 1px solid #f5f5f5; transition: background 0.3s; }
        .message-item:last-child { border-bottom: none; }
        .message-item:hover { background: #fafafa; }
        .message-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; }
        .message-user { display: flex; align-items: center; }
        .message-user .avatar { width: 36px; height: 36px; border-radius: 50%; background: linear-gradient(135deg, #1890ff, #40a9ff); display: flex; align-items: center; justify-content: center; color: white; font-size: 14px; font-weight: bold; }
        .message-user .name { margin-left: 10px; font-size: 14px; font-weight: 600; color: #333; }
        .message-user .badge { margin-left: 8px; background: linear-gradient(135deg, #ff5000, #ff6600); color: white; font-size: 10px; padding: 2px 6px; border-radius: 4px; }
        .message-time { font-size: 12px; color: #999; }
        .message-content { color: #333; line-height: 1.8; font-size: 14px; padding-left: 46px; }
        .empty-state { text-align: center; padding: 60px 20px; color: #999; }
        .empty-state .icon { font-size: 64px; margin-bottom: 20px; opacity: 0.3; }
        .empty-state p { font-size: 16px; }
        .empty-state .hint { font-size: 14px; color: #bbb; margin-top: 10px; }
        .login-prompt-card { background: white; border-radius: 12px; padding: 40px; text-align: center; box-shadow: 0 2px 12px rgba(0,0,0,0.06); }
        .login-prompt-card .icon { font-size: 64px; margin-bottom: 20px; }
        .login-prompt-card h3 { font-size: 18px; color: #333; margin-bottom: 10px; }
        .login-prompt-card p { color: #999; margin-bottom: 25px; line-height: 1.6; }
        .login-prompt-card .btn-row { display: flex; gap: 15px; justify-content: center; }
        .btn-outline { background: white; color: #ff5000; border: 1px solid #ff5000; }
        .btn-outline:hover { background: #fff5f0; }
        .sidebar-card { background: white; border-radius: 12px; padding: 20px; box-shadow: 0 2px 12px rgba(0,0,0,0.06); margin-bottom: 20px; }
        .sidebar-card h4 { font-size: 14px; color: #333; font-weight: bold; margin-bottom: 15px; padding-bottom: 10px; border-bottom: 1px solid #f5f5f5; }
        .hot-topics { list-style: none; }
        .hot-topics li { padding: 10px 0; border-bottom: 1px solid #f5f5f5; }
        .hot-topics li:last-child { border-bottom: none; }
        .hot-topics li a { color: #666; text-decoration: none; font-size: 13px; display: flex; align-items: center; transition: color 0.3s; }
        .hot-topics li a:hover { color: #ff5000; }
        .hot-topics li .rank { width: 18px; height: 18px; border-radius: 4px; background: #ff5000; color: white; font-size: 11px; display: flex; align-items: center; justify-content: center; margin-right: 10px; font-weight: bold; }
        .hot-topics li:nth-child(2) .rank { background: #ff8c00; }
        .hot-topics li:nth-child(3) .rank { background: #faad14; }
        .hot-topics li:nth-child(n+4) .rank { background: #f5f5f5; color: #999; }
        .forum-rules { font-size: 13px; color: #999; line-height: 2; }
        .forum-rules p { margin-bottom: 8px; padding-left: 15px; position: relative; }
        .forum-rules p::before { content: '•'; position: absolute; left: 0; color: #ff5000; }
        .footer { text-align: center; padding: 40px 0; color: #999; font-size: 12px; margin-top: 40px; }
        .pagination-wrapper { background: white; border-radius: 0 0 12px 12px; padding: 20px; border-top: 1px solid #f5f5f5; display: flex; justify-content: space-between; align-items: center; }
        .pagination-info { color: #999; font-size: 14px; }
        .pagination-info strong { color: #ff5000; font-weight: 600; }
        .pagination { display: flex; align-items: center; gap: 6px; }
        .pagination a, .pagination span { display: inline-flex; align-items: center; justify-content: center; min-width: 32px; height: 32px; padding: 0 10px; border-radius: 6px; font-size: 13px; transition: all 0.3s ease; }
        .pagination a { color: #666; background: #f5f5f5; text-decoration: none; }
        .pagination a:hover { background: #fff5f0; color: #ff5000; }
        .pagination .page-active { background: linear-gradient(135deg, #ff5000, #ff6600); color: #fff; font-weight: 500; }
        .pagination .page-disabled { color: #ccc; background: #fafafa; cursor: not-allowed; }
        .pagination .page-ellipsis { color: #999; cursor: default; }
    </style>
</head>
<body>
    <div class="top-nav">
        <div class="top-nav-inner">
            <div>欢迎来到团购网！</div>
            <div>
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <span>您好，<a href="#" style="font-weight:bold;">${sessionScope.user.username}</a></span>
                        <a href="${pageContext.request.contextPath}/logout" style="margin-left:15px;">退出</a>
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
                <span>社区论坛</span>
            </div>
            <div class="nav">
                <a href="${pageContext.request.contextPath}/index.jsp">首页</a>
                <a href="${pageContext.request.contextPath}/forum.jsp" class="active">论坛</a>
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <span class="divider">|</span>
                        <span class="user-name">${sessionScope.user.username}</span>
                        <a href="${pageContext.request.contextPath}/order">我的订单</a>
                        <c:choose>
                            <c:when test="${sessionScope.user.role == 1}">
                                <a href="${pageContext.request.contextPath}/merchant">商家中心</a>
                            </c:when>
                            <c:when test="${sessionScope.user.role == 2}">
                                <a href="${pageContext.request.contextPath}/admin">管理后台</a>
                            </c:when>
                        </c:choose>
                    </c:when>
                    <c:otherwise>
                        <span class="divider">|</span>
                        <a href="${pageContext.request.contextPath}/jsp/login.jsp">登录</a>
                        <a href="${pageContext.request.contextPath}/jsp/register.jsp">注册</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <div class="container">
        <h2 class="page-title">论坛留言</h2>

        <div class="main-content">
            <div class="left-column">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <div class="post-box">
                            <div class="post-box-header">
                                <div class="avatar">${fn:substring(sessionScope.user.username, 0, 1)}</div>
                                <div class="user-info">
                                    <div class="name">${sessionScope.user.username}</div>
                                    <div class="hint">分享你的购物体验</div>
                                </div>
                            </div>
                            <form action="${pageContext.request.contextPath}/message" method="post">
                                <textarea name="content" placeholder="分享你的团购体验、推荐好物、提问求助..." required maxlength="500"></textarea>
                                <div class="post-box-footer">
                                    <span class="char-count">最多500字</span>
                                    <button type="submit" class="btn btn-primary">发表留言</button>
                                </div>
                            </form>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="post-box">
                            <div class="login-prompt-card">
                                <div class="icon">💬</div>
                                <h3>登录后即可发表留言</h3>
                                <p>加入团购网社区，与千万用户分享你的购物体验<br>还没有账号？立即注册一个吧！</p>
                                <div class="btn-row">
                                    <a href="${pageContext.request.contextPath}/jsp/login.jsp" class="btn btn-primary">立即登录</a>
                                    <a href="${pageContext.request.contextPath}/jsp/register.jsp" class="btn btn-outline">免费注册</a>
                                </div>
                            </div>
                        </div>
                    </c:otherwise>
                </c:choose>

                <div class="messages-list">
                    <div class="messages-header">
                        <h3>📝 全部留言</h3>
                        <span class="count">共 <c:choose><c:when test="${not empty pageResult}">${pageResult.totalCount}</c:when><c:otherwise>${fn:length(messages)}</c:otherwise></c:choose> 条</span>
                    </div>
                    <c:if test="${not empty messages}">
                        <c:forEach items="${messages}" var="msg">
                            <div class="message-item">
                                <div class="message-header">
                                    <div class="message-user">
                                        <div class="avatar">${msg.userId}</div>
                                        <span class="name">用户${msg.userId}</span>
                                    </div>
                                    <span class="message-time">
                                        <fmt:formatDate value="${msg.createTime}" pattern="yyyy-MM-dd HH:mm:ss" />
                                    </span>
                                </div>
                                <div class="message-content">${msg.content}</div>
                            </div>
                        </c:forEach>
                    </c:if>
                    <c:if test="${empty messages}">
                        <div class="empty-state">
                            <div class="icon">💬</div>
                            <p>暂无留言</p>
                            <p class="hint">快来发表第一条留言吧！</p>
                        </div>
                    </c:if>
                    
                    <c:if test="${not empty pageResult and pageResult.totalPages > 1}">
                        <div class="pagination-wrapper">
                            <div class="pagination-info">
                                共 <strong>${pageResult.totalCount}</strong> 条留言，第 
                                <strong>${pageResult.pageNum}</strong>/<strong>${pageResult.totalPages}</strong> 页
                                <c:if test="${pageResult.totalCount > 0}">
                                    ，显示第 <strong>${pageResult.startIndex}</strong>-<strong>${pageResult.endIndex}</strong> 条
                                </c:if>
                            </div>
                            <div class="pagination">
                                <c:choose>
                                    <c:when test="${pageResult.hasPrevious}">
                                        <a href="${pageContext.request.contextPath}/message?page=${pageResult.pageNum - 1}">上一页</a>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="page-disabled">上一页</span>
                                    </c:otherwise>
                                </c:choose>

                                <c:forEach items="${pageResult.pageNumbers}" var="pageNum">
                                    <c:choose>
                                        <c:when test="${pageNum == pageResult.pageNum}">
                                            <span class="page-active">${pageNum}</span>
                                        </c:when>
                                        <c:otherwise>
                                            <a href="${pageContext.request.contextPath}/message?page=${pageNum}">${pageNum}</a>
                                        </c:otherwise>
                                    </c:choose>
                                </c:forEach>

                                <c:choose>
                                    <c:when test="${pageResult.hasNext}">
                                        <a href="${pageContext.request.contextPath}/message?page=${pageResult.pageNum + 1}">下一页</a>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="page-disabled">下一页</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </c:if>
                </div>
            </div>

            <div class="sidebar">
                <div class="sidebar-card">
                    <h4>🔥 热门话题</h4>
                    <ul class="hot-topics">
                        <li><a href="#"><span class="rank">1</span><span>今日团购推荐</span></a></li>
                        <li><a href="#"><span class="rank">2</span><span>美食团购分享</span></a></li>
                        <li><a href="#"><span class="rank">3</span><span>新人必看攻略</span></a></li>
                        <li><a href="#"><span class="rank">4</span><span>优惠券使用心得</span></a></li>
                        <li><a href="#"><span class="rank">5</span><span>售后服务咨询</span></a></li>
                    </ul>
                </div>

                <div class="sidebar-card">
                    <h4>📋 社区规则</h4>
                    <div class="forum-rules">
                        <p>请文明发言，尊重他人</p>
                        <p>禁止发布广告、违法信息</p>
                        <p>分享真实的购物体验</p>
                        <p>有问题可联系客服解决</p>
                    </div>
                </div>

                <div class="sidebar-card">
                    <h4>📞 联系我们</h4>
                    <div style="font-size:13px; color:#666; line-height:2;">
                        <p>客服热线：400-888-8888</p>
                        <p>工作时间：9:00 - 21:00</p>
                        <p>官方邮箱：service@taungou.com</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="footer">
        <p>© 2024 团购网 版权所有 | 沪ICP备12345678号</p>
    </div>
</body>
</html>
