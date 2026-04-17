<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>论坛 - 团购网</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f5f5f5; }
        .header { background: #ff6700; color: white; padding: 15px 20px; display: flex; justify-content: space-between; align-items: center; }
        .header h1 { font-size: 24px; }
        .nav a { color: white; text-decoration: none; margin-left: 20px; }
        .nav a:hover { text-decoration: underline; }
        .container { max-width: 1200px; margin: 20px auto; padding: 0 20px; }
        .page-title { font-size: 24px; color: #333; margin-bottom: 20px; }
        .post-box { background: white; padding: 20px; border-radius: 5px; margin-bottom: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        .post-box textarea { width: 100%; height: 100px; padding: 10px; border: 1px solid #ddd; border-radius: 3px; resize: vertical; }
        .post-box textarea:focus { outline: none; border-color: #ff6700; }
        .btn { padding: 10px 25px; background: #ff6700; color: white; border: none; border-radius: 3px; cursor: pointer; }
        .btn:hover { background: #ff8c33; }
        .btn:disabled { background: #ccc; cursor: not-allowed; }
        .messages-list { background: white; border-radius: 5px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        .message-item { border-bottom: 1px solid #eee; padding: 20px; }
        .message-item:last-child { border-bottom: none; }
        .message-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 10px; }
        .message-user { font-weight: bold; color: #333; }
        .message-time { color: #999; font-size: 14px; }
        .message-content { color: #666; line-height: 1.6; }
        .empty-messages { text-align: center; padding: 50px; color: #999; }
        .login-prompt { text-align: center; padding: 30px; color: #666; }
        .login-prompt a { color: #ff6700; text-decoration: none; }
        .login-prompt a:hover { text-decoration: underline; }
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
                    <c:choose>
                        <c:when test="${sessionScope.user.role == 1}">
                            <a href="${pageContext.request.contextPath}/merchant">商家中心</a>
                        </c:when>
                        <c:when test="${sessionScope.user.role == 2}">
                            <a href="${pageContext.request.contextPath}/admin">管理后台</a>
                        </c:when>
                    </c:choose>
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
        <h2 class="page-title">论坛留言</h2>
        
        <c:choose>
            <c:when test="${not empty sessionScope.user}">
                <div class="post-box">
                    <form action="${pageContext.request.contextPath}/message" method="post">
                        <textarea name="content" placeholder="发表你的留言..." required></textarea>
                        <div style="margin-top:10px; text-align:right;">
                            <button type="submit" class="btn">发表留言</button>
                        </div>
                    </form>
                </div>
            </c:when>
            <c:otherwise>
                <div class="post-box">
                    <div class="login-prompt">
                        <p>请先<a href="${pageContext.request.contextPath}/jsp/login.jsp">登录</a>后再发表留言</p>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>

        <c:if test="${not empty messages}">
            <div class="messages-list">
                <c:forEach items="${messages}" var="msg">
                    <div class="message-item">
                        <div class="message-header">
                            <span class="message-user">用户${msg.userId}</span>
                            <span class="message-time"><fmt:formatDate value="${msg.createTime}" pattern="yyyy-MM-dd HH:mm:ss" /></span>
                        </div>
                        <div class="message-content">${msg.content}</div>
                    </div>
                </c:forEach>
            </div>
        </c:if>
        <c:if test="${empty messages}">
            <div class="messages-list">
                <div class="empty-messages">
                    <p>暂无留言</p>
                </div>
            </div>
        </c:if>
    </div>
</body>
</html>
