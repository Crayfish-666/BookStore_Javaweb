<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>
    /* 玻璃拟态导航栏 */
    .custom-navbar {
        background: rgba(255, 255, 255, 0.7) !important;
        backdrop-filter: blur(15px);
        -webkit-backdrop-filter: blur(15px);
        border-bottom: 1px solid rgba(255, 255, 255, 0.3);
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
        padding: 0.8rem 0;
        transition: all 0.3s ease;
    }

    .navbar-brand {
        font-weight: 800;
        letter-spacing: -0.5px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
    }

    .nav-link {
        color: #444 !important;
        font-weight: 600;
        margin: 0 5px;
        transition: color 0.3s;
        position: relative;
    }

    .nav-link:hover {
        color: #667eea !important;
    }

    /* 下划线动画 */
    .nav-link::after {
        content: '';
        position: absolute;
        width: 0;
        height: 2px;
        bottom: 0;
        left: 50%;
        background: #667eea;
        transition: all 0.3s;
        transform: translateX(-50%);
    }

    .nav-link:hover::after {
        width: 80%;
    }

    .cart-badge {
        background: #667eea;
        color: white;
        font-size: 0.7rem;
        padding: 2px 6px;
        border-radius: 50px;
        margin-left: 4px;
    }
</style>

<nav class="navbar navbar-expand-lg sticky-top custom-navbar">
    <div class="container">
        <a class="navbar-brand d-flex align-items-center" href="${pageContext.request.contextPath}/client/index.jsp">
            <img src="${pageContext.request.contextPath}/client/images/logo.png" alt="Logo" height="35" class="me-2" style="filter: drop-shadow(0 2px 4px rgba(0,0,0,0.1));">
            网上书城
        </a>

        <button class="navbar-toggler border-0 shadow-none" type="button" data-bs-toggle="collapse" data-bs-target="#topNavbar">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="topNavbar">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0 ms-lg-4">
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/ListServlet">全部商品</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/OrderListServlet">我的订单</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/helpcenter.jsp">获取帮助</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/about.jsp">关于我们</a></li>
            </ul>

            <ul class="navbar-nav align-items-center">
                <li class="nav-item me-3">
                    <a class="nav-link d-flex align-items-center" href="${pageContext.request.contextPath}/client/cart.jsp">
                        <span class="me-1">🛒</span> 购物车 <span class="cart-badge">0</span>
                    </a>
                </li>
                <c:if test="${sessionScope.user.name == 'admin'}">
                    <li class="nav-item"><a class="nav-link text-danger fw-bold" href="${pageContext.request.contextPath}/UserListServlet">⚡ 后台管理</a></li>
                </c:if>

                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <li class="nav-item ms-lg-2">
                            <a class="btn btn-outline-primary rounded-pill px-4 btn-sm fw-bold" href="${pageContext.request.contextPath}/client/userInfo.jsp">用户中心</a>
                        </li>
                        <li class="nav-item ms-lg-2">
                            <a class="btn btn-outline-secondary rounded-pill px-4 btn-sm fw-bold" href="${pageContext.request.contextPath}/LogoutServlet">退出账户</a>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/client/login.jsp">登录</a></li>
                        <li class="nav-item ms-lg-2"><a class="btn btn-primary rounded-pill px-4 btn-sm fw-bold text-white border-0" style="background: var(--primary-gradient);" href="${pageContext.request.contextPath}/client/uregister.jsp">开启阅读</a></li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>
