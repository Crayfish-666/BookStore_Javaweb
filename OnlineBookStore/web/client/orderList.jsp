<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>我的订单 - 网上书城</title>
    <link href="${pageContext.request.contextPath}/client/css/bootstrap.min.css" rel="stylesheet">
    <style>
        :root {
            /* 换一套更柔和、有温度的渐变 */
            --primary-gradient: linear-gradient(135deg, #a18cd1 0%, #fbc2eb 100%);
            --glass-bg: rgba(255, 255, 255, 0.7);
        }

        body {
            /* 基础背景色：浅紫粉色 */
            background-color: #f3e5f5;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            margin: 0;
        }

        /* 强化动态背景 canvas */
        #bg-canvas {
            position: fixed;
            top: 0; left: 0; width: 100%; height: 100%;
            z-index: -1;
            filter: blur(80px);
            opacity: 0.6;
        }

        .main-wrapper { flex: 1 0 auto; padding-bottom: 50px; }

        .page-title {
            font-weight: 800;
            color: #4a148c;
            margin: 40px 0;
            text-align: center;
            letter-spacing: 2px;
        }

        /* 订单卡片 - 玻璃拟态 */
        .order-glass-card {
            background: var(--glass-bg);
            backdrop-filter: blur(15px);
            border-radius: 20px;
            border: 1px solid rgba(255, 255, 255, 0.5);
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            padding: 25px;
            margin-bottom: 25px;
            transition: transform 0.3s ease;
        }
        .order-glass-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(150, 100, 200, 0.1);
        }

        /* 状态标签美化 */
        .status-badge {
            padding: 5px 15px;
            border-radius: 50px;
            font-size: 0.85rem;
            font-weight: bold;
            box-shadow: inset 0 2px 4px rgba(0,0,0,0.05);
        }
        .status-pending { background: #fff3cd; color: #856404; }
        .status-paid { background: #e3f2fd; color: #1976d2; }
        .status-shipped { background: #e8f5e9; color: #2e7d32; }
        .status-completed { background: #f3e5f5; color: #7b1fa2; border: 1px solid #ce93d8; }
        .status-cancelled { background: #ffebee; color: #c62828; }

        .order-id-text {
            font-family: 'Courier New', Courier, monospace;
            font-weight: bold;
            color: #6a1b9a;
        }

        .info-label { font-size: 0.8rem; color: #7b7b7b; text-transform: uppercase; }
        .info-value { font-size: 1.1rem; font-weight: 700; color: #333; }
        .price-value { color: #d81b60; font-size: 1.3rem; }

        /* 商品标签 */
        .item-pill {
            background: rgba(255, 255, 255, 0.5);
            border: 1px solid rgba(106, 27, 154, 0.1);
            padding: 4px 12px;
            border-radius: 8px;
            font-size: 0.85rem;
            margin-right: 8px;
            margin-bottom: 8px;
            display: inline-block;
        }

        .detail-btn {
            background: var(--primary-gradient);
            color: white;
            border: none;
            padding: 8px 25px;
            border-radius: 50px;
            font-weight: bold;
            transition: 0.3s;
            text-decoration: none;
        }
        .detail-btn:hover {
            box-shadow: 0 5px 15px rgba(161, 140, 209, 0.4);
            color: white;
            transform: scale(1.05);
        }
    </style>
</head>
<body class="d-flex flex-column">

<canvas id="bg-canvas"></canvas>

<div class="main-wrapper">
    <jsp:include page="header.jsp"></jsp:include>
<%--    <jsp:include page="caidan.jsp"></jsp:include>--%>

    <div class="container mt-2">
        <h2 class="page-title">✨ ${user.name} 的书单足迹</h2>

        <c:choose>
            <c:when test="${empty orders || orders.size() == 0}">
                <div class="order-glass-card text-center py-5">
                    <div style="font-size: 5rem; opacity: 0.3;">📦</div>
                    <h4 class="text-muted mt-3">还没有订单记录呢</h4>
                    <p class="text-muted">好书不等人，去看看心仪的宝贝吧！</p>
                    <a href="${pageContext.request.contextPath}/ListServlet" class="detail-btn d-inline-block mt-3">去购物</a>
                </div>
            </c:when>
            <c:otherwise>
                <c:forEach items="${orders}" var="order">
                    <div class="order-glass-card">
                        <div class="row align-items-center">
                            <div class="col-md-8">
                                <div class="d-flex align-items-center mb-3">
                                    <span class="text-muted me-2">订单号:</span>
                                    <span class="order-id-text me-3">${order.id}</span>
                                    <span class="status-badge
                                        <c:choose>
                                            <c:when test="${order.status == 'pending'}">status-pending</c:when>
                                            <c:when test="${order.status == 'paid'}">status-paid</c:when>
                                            <c:when test="${order.status == 'shipped'}">status-shipped</c:when>
                                            <c:when test="${order.status == 'completed'}">status-completed</c:when>
                                            <c:when test="${order.status == 'cancelled'}">status-cancelled</c:when>
                                        </c:choose>">
                                        <c:choose>
                                            <c:when test="${order.status == 'pending'}">待处理</c:when>
                                            <c:when test="${order.status == 'paid'}">已支付</c:when>
                                            <c:when test="${order.status == 'shipped'}">已发货</c:when>
                                            <c:when test="${order.status == 'completed'}">已完成</c:when>
                                            <c:when test="${order.status == 'cancelled'}">已取消</c:when>
                                            <c:otherwise>${order.status}</c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>

                                <div class="row mb-3">
                                    <div class="col-6 col-sm-4">
                                        <div class="info-label">下单时间</div>
                                        <div class="info-value small">
                                            <fmt:formatDate value="${order.orderTime}" pattern="yyyy-MM-dd HH:mm"/>
                                        </div>
                                    </div>
                                    <div class="col-6 col-sm-4">
                                        <div class="info-label">订单金额</div>
                                        <div class="info-value price-value">
                                            ¥<fmt:formatNumber value="${order.totalPrice}" pattern="#0.00" />
                                        </div>
                                    </div>
                                </div>

                                <div class="mt-2">
                                    <div class="info-label mb-2">包含商品</div>
                                    <div class="d-flex flex-wrap">
                                        <c:set var="orderItems" value="${orderItemsMap[order.id]}" />
                                        <c:forEach items="${orderItems}" var="item">
                                            <div class="item-pill">
                                                <span class="fw-bold">${item.product.name}</span>
                                                <span class="text-muted ms-1">×${item.num}</span>
                                            </div>
                                        </c:forEach>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-4 text-md-end mt-4 mt-md-0">
                                <a href="${pageContext.request.contextPath}/OrderDetailServlet?orderId=${order.id}" class="detail-btn">
                                    订单详情
                                </a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </c:otherwise>
        </c:choose>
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
        // 使用更暖的色调：紫、粉、金
        const colors = ['#a18cd1', '#fbc2eb', '#e0c3fc', '#f8bbd0', '#d1c4e9'];
        for (let i = 0; i < 5; i++) {
            particles.push({
                x: Math.random() * width,
                y: Math.random() * height,
                vx: (Math.random() - 0.5) * 0.8,
                vy: (Math.random() - 0.5) * 0.8,
                size: Math.random() * 500 + 300,
                color: colors[i % colors.length]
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