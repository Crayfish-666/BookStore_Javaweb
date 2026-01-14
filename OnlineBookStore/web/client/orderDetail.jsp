<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>订单详情 - 网上书城</title>
    <link href="${pageContext.request.contextPath}/client/css/bootstrap.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-gradient: linear-gradient(135deg, #667eea 0%, #fbc2eb 100%);
            --glass-bg: rgba(255, 255, 255, 0.7);
        }

        body {
            background: linear-gradient(135deg, #fdfcfb 0%, #e2d1c3 100%);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            margin: 0;
        }

        /* 动态背景 canvas */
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

        /* 详情主卡片 */
        .detail-glass-card {
            background: var(--glass-bg);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            box-shadow: 0 15px 35px rgba(0,0,0,0.05);
            padding: 30px;
            margin-bottom: 30px;
        }

        /* 状态标签样式 */
        .status-badge {
            padding: 6px 16px;
            border-radius: 50px;
            font-size: 0.9rem;
            font-weight: bold;
            display: inline-block;
        }
        .status-pending { background: #fff3cd; color: #856404; }
        .status-paid { background: #e3f2fd; color: #1976d2; }
        .status-shipped { background: #e8f5e9; color: #2e7d32; }
        .status-completed { background: #f3e5f5; color: #7b1fa2; border: 1px solid #ce93d8; }
        .status-cancelled { background: #ffebee; color: #c62828; }

        .info-label { font-size: 0.85rem; color: #7b7b7b; margin-bottom: 4px; }
        .info-value { font-size: 1.1rem; font-weight: 700; color: #333; }
        .order-id { font-family: 'Courier New', monospace; color: #6a1b9a; }

        /* 商品列表区域样式 */
        .item-row {
            background: rgba(255, 255, 255, 0.4);
            border-radius: 15px;
            padding: 15px;
            margin-bottom: 12px;
            transition: 0.3s;
            border: 1px solid rgba(255, 255, 255, 0.3);
        }
        .item-row:hover {
            background: rgba(255, 255, 255, 0.6);
            transform: translateX(10px);
        }

        .price-text { color: #d81b60; font-weight: 700; }

        /* 底部合计栏 */
        .total-section {
            border-top: 2px dashed rgba(0,0,0,0.1);
            padding-top: 20px;
            margin-top: 20px;
            text-align: right;
        }
        .total-amount {
            font-size: 2rem;
            font-weight: 800;
            background: var(--primary-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        /* 按钮样式 */
        .action-btn {
            border-radius: 50px;
            padding: 10px 30px;
            font-weight: bold;
            transition: 0.3s;
            text-decoration: none;
            display: inline-block;
        }
        .btn-back {
            background: rgba(255,255,255,0.5);
            color: #6a1b9a;
            border: 1px solid rgba(106, 27, 154, 0.2);
        }
        .btn-shop {
            background: var(--primary-gradient);
            color: white !important;
            border: none;
            box-shadow: 0 8px 20px rgba(161, 140, 209, 0.3);
        }
        .action-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 25px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>

<canvas id="bg-canvas"></canvas>

<div class="main-wrapper">
    <jsp:include page="header.jsp"></jsp:include>
<%--    <jsp:include page="caidan.jsp"></jsp:include>--%>

    <div class="container">
        <h2 class="page-title">🔍 订单详情回顾</h2>

        <c:if test="${!empty order}">
            <div class="detail-glass-card">
                <div class="row g-4 mb-4">
                    <div class="col-md-4">
                        <div class="info-label">订单编号</div>
                        <div class="info-value order-id">${order.id}</div>
                    </div>
                    <div class="col-md-4 text-md-center">
                        <div class="info-label">当前状态</div>
                        <span class="status-badge
                            <c:choose>
                                <c:when test="${order.status == 'pending'}">status-pending</c:when>
                                <c:when test="${order.status == 'paid'}">status-paid</c:when>
                                <c:when test="${order.status == 'shipped'}">status-shipped</c:when>
                                <c:when test="${order.status == 'completed'}">status-completed</c:when>
                                <c:when test="${order.status == 'cancelled'}">status-cancelled</c:when>
                            </c:choose>">
                                ${order.status == 'pending' ? '🕒 待处理' :
                                        order.status == 'paid' ? '💳 已支付' :
                                                order.status == 'shipped' ? '🚚 已发货' :
                                                        order.status == 'completed' ? '✅ 已完成' : '❌ 已取消'}
                        </span>
                    </div>
                    <div class="col-md-4 text-md-end">
                        <div class="info-label">下单日期</div>
                        <div class="info-value"><fmt:formatDate value="${order.orderTime}" pattern="yyyy-MM-dd HH:mm"/></div>
                    </div>
                </div>

                <hr style="opacity: 0.1;">

                <h5 class="fw-bold mb-4" style="color: #4a148c;">📦 购买清单</h5>
                <c:if test="${!empty orderItems}">
                    <c:forEach items="${orderItems}" var="item">
                        <div class="item-row row align-items-center g-0">
                            <div class="col-6">
                                <div class="fw-bold text-dark">${item.product.name}</div>
                                <div class="small text-muted">单价: ¥<fmt:formatNumber value="${item.product.price}" pattern="#0.00" /></div>
                            </div>
                            <div class="col-3 text-center">
                                <span class="badge rounded-pill bg-white text-dark border">数量: ${item.num}</span>
                            </div>
                            <div class="col-3 text-end">
                                <div class="price-text">¥<fmt:formatNumber value="${item.product.price * item.num}" pattern="#0.00" /></div>
                            </div>
                        </div>
                    </c:forEach>
                </c:if>

                <div class="total-section">
                    <div class="info-label">最终结算总额</div>
                    <div class="total-amount">¥<fmt:formatNumber value="${order.totalPrice}" pattern="#0.00" /></div>
                </div>
            </div>
        </c:if>

        <div class="text-center mt-4">
            <a href="${pageContext.request.contextPath}/OrderListServlet" class="action-btn btn-back me-3">返回订单列表</a>
            <a href="${pageContext.request.contextPath}/ListServlet" class="action-btn btn-shop">继续探索好书</a>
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
        const colors = ['#fad0c4', '#ff9a9e', '#fbc2eb', '#a18cd1', '#e2d1c3'];
        for (let i = 0; i < 6; i++) {
            particles.push({
                x: Math.random() * width,
                y: Math.random() * height,
                vx: (Math.random() - 0.5) * 0.6,
                vy: (Math.random() - 0.5) * 0.6,
                size: Math.random() * 600 + 400,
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

</body>
</html>