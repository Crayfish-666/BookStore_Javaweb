<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%
    model.bean.User user = (model.bean.User) session.getAttribute("user");
    if (user != null) {
        model.dao.CartDao cartDao = new model.dao.CartDao();
        java.util.List<model.bean.OrderItem> ois = cartDao.getCartByUserId(user.getId());
        session.setAttribute("ois", ois);
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>我的购物车 - 网上书城</title>
    <link href="${pageContext.request.contextPath}/client/css/bootstrap.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --glass-bg: rgba(255, 255, 255, 0.8);
        }

        body {
            background: #f8f9fa;
            min-height: 100vh;
            display: flex;
            flex-column;
            margin: 0;
        }

        /* 动态背景 canvas 样式 */
        #bg-canvas {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: -1;
            filter: blur(60px);
            opacity: 0.5;
        }

        .main-wrapper {
            flex: 1 0 auto; /* 确保内容撑开，footer始终在底部 */
            padding-bottom: 50px;
        }

        /* 玻璃拟态容器 */
        .cart-glass-card {
            background: var(--glass-bg);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            box-shadow: 0 15px 35px rgba(0,0,0,0.05);
            padding: 2rem;
            margin-top: 30px;
        }

        .cart-title {
            font-weight: 800;
            background: var(--primary-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 2rem;
        }

        /* 表格美化 */
        .table {
            --bs-table-bg: transparent;
            vertical-align: middle;
        }

        /* 新的商品图片样式 */

        .product-img-styled {
            width: 60px;
            height: 80px;
            object-fit: cover; /* 确保图片比例不失真 */
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            background: #eee;
        }

        .quantity-input {
            max-width: 80px;
            border-radius: 50px;
            border: 2px solid #eee;
            text-align: center;
            font-weight: bold;
        }

        .btn-update {
            background: #667eea;
            color: white;
            border-radius: 50px;
            font-size: 0.8rem;
            padding: 5px 15px;
            border: none;
            transition: 0.3s;
        }

        .btn-update:hover { background: #764ba2; transform: scale(1.05); }

        .btn-delete {
            color: #ff4d4d;
            background: none;
            border: none;
            font-weight: 600;
            transition: 0.3s;
        }

        .btn-delete:hover { color: #cc0000; text-decoration: underline; }

        .total-section {
            background: rgba(102, 126, 234, 0.1);
            border-radius: 15px;
            padding: 1.5rem;
            margin-top: 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .total-amount {
            font-size: 1.8rem;
            font-weight: 800;
            color: #764ba2;
        }

        .checkout-btn {
            background: var(--primary-gradient);
            border: none;
            border-radius: 50px;
            padding: 12px 40px;
            color: white;
            font-weight: bold;
            box-shadow: 0 10px 20px rgba(118, 75, 162, 0.3);
            transition: 0.3s;
        }

        .checkout-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 25px rgba(118, 75, 162, 0.4);
        }
    </style>
</head>
<body class="d-flex flex-column">

<canvas id="bg-canvas"></canvas>

<div class="main-wrapper">
    <jsp:include page="header.jsp"></jsp:include>

<%--    <jsp:include page="caidan.jsp"></jsp:include>--%>

    <div class="container">
        <div class="cart-glass-card">
            <h2 class="cart-title">🛒 确认您的书单</h2>

            <c:if test="${!empty sessionScope.error}">
                <div class="alert alert-danger rounded-pill px-4" role="alert">
                    <strong>提示：</strong> ${sessionScope.error}
                </div>
                <c:remove var="error" scope="session"/>
            </c:if>

            <c:choose>
                <c:when test="${empty sessionScope.ois || sessionScope.ois.size() == 0}">
                    <div class="text-center py-5">
                        <div style="font-size: 5rem; opacity: 0.3;">📚</div>
                        <h4 class="text-muted mt-3">书架空空的，快去填充知识吧</h4>
                        <a href="${pageContext.request.contextPath}/ListServlet" class="btn btn-outline-primary rounded-pill px-4 mt-3">去逛逛</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="table-responsive">
                        <table class="table">
                            <thead>
                            <tr class="text-secondary">
                                <th>商品详情</th>
                                <th class="text-center">单价</th>
                                <th class="text-center">数量</th>
                                <th class="text-center">小计</th>
                                <th class="text-end">操作</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:set var="total" value="0" />
                            <c:forEach items="${sessionScope.ois}" var="oi">
                                <c:set var="subtotal" value="${oi.product.price * oi.num}" />
                                <c:set var="total" value="${total + subtotal}" />
                                <tr>
                                    <td>
                                        <div class="d-flex align-items-center">

                                            <span class="fw-bold text-dark">${oi.product.name}</span>
                                        </div>
                                    </td>
                                    <td class="text-center text-muted">¥<fmt:formatNumber value="${oi.product.price}" pattern="#0.00" /></td>
                                    <td class="text-center">
                                        <form action="${pageContext.request.contextPath}/UpdateCartServlet" method="post" class="d-flex align-items-center justify-content-center">
                                            <input type="number" name="num" value="${oi.num}" min="1" class="form-control form-control-sm quantity-input me-2" required>
                                            <input type="hidden" name="pid" value="${oi.product.id}">
                                            <button type="submit" class="btn-update">更新</button>
                                        </form>
                                    </td>
                                    <td class="text-center text-primary fw-bold">¥<fmt:formatNumber value="${subtotal}" pattern="#0.00" /></td>
                                    <td class="text-end">
                                        <form action="${pageContext.request.contextPath}/DeleteCartServlet" method="post" onsubmit="return confirm('确定从书单移除吗？');">
                                            <input type="hidden" name="pid" value="${oi.product.id}">
                                            <button type="submit" class="btn-delete">移除</button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>

                    <div class="total-section">
                        <div>
                            <span class="text-muted fw-bold">应付总额</span>
                            <div class="total-amount">¥<fmt:formatNumber value="${total}" pattern="#0.00" /></div>
                        </div>
                        <form action="${pageContext.request.contextPath}/OrderCreateServlet" method="post">
                            <button type="submit" class="checkout-btn" onclick="return confirm('立即生成订单？');">
                                去结算 →
                            </button>
                        </form>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp"></jsp:include>

<script>
    const canvas = document.getElementById('bg-canvas');
    const ctx = canvas.getContext('2d');
    let width, height, particles = [];
    function init() {
        width = canvas.width = window.innerWidth;
        height = canvas.height = window.innerHeight;
        particles = [];
        for (let i = 0; i < 4; i++) {
            particles.push({
                x: Math.random() * width,
                y: Math.random() * height,
                vx: (Math.random() - 0.5) * 1.2,
                vy: (Math.random() - 0.5) * 1.2,
                size: Math.random() * 500 + 400,
                color: i % 2 === 0 ? '#667eea' : '#764ba2'
            });
        }
    }
    function animate() {
        ctx.clearRect(0, 0, width, height);
        particles.forEach(p => {
            p.x += p.vx; p.y += p.vy;
            if (p.x < 0 || p.x > width) p.vx *= -1;
            if (p.y < 0 || p.y > height) p.vy *= -1;
            ctx.beginPath();
            ctx.fillStyle = p.color;
            ctx.arc(p.x, p.y, p.size, 0, Math.PI * 2);
            ctx.fill();
        });
        requestAnimationFrame(animate);
    }
    window.addEventListener('resize', init);
    init(); animate();
</script>

<script src="${pageContext.request.contextPath}/client/js/bootstrap.bundle.min.js"></script>
</body>
</html>