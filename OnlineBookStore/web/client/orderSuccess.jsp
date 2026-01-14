<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>下单成功 - 遇见好书</title>
    <link href="${pageContext.request.contextPath}/client/css/bootstrap.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-gradient: linear-gradient(135deg, #667eea 0%, #fbc2eb 100%);
            --glass-bg: rgba(255, 255, 255, 0.75);
        }

        body {
            background: linear-gradient(135deg, #fdfcfb 0%, #e2d1c3 100%);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            margin: 0;
        }

        #bg-canvas {
            position: fixed;
            top: 0; left: 0; width: 100%; height: 100%;
            z-index: -1;
            filter: blur(80px);
            opacity: 0.6;
        }

        .main-wrapper { flex: 1 0 auto; padding-bottom: 50px; }

        /* 成功提示区域 */
        .success-hero {
            text-align: center;
            padding: 40px 20px;
        }

        .success-icon-wrap {
            width: 80px;
            height: 80px;
            background: #fff;
            color: #43a047;
            font-size: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            margin: 0 auto 20px;
            box-shadow: 0 10px 25px rgba(67, 160, 71, 0.2);
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0% { transform: scale(1); box-shadow: 0 0 0 0 rgba(67, 160, 71, 0.4); }
            70% { transform: scale(1.05); box-shadow: 0 0 0 15px rgba(67, 160, 71, 0); }
            100% { transform: scale(1); box-shadow: 0 0 0 0 rgba(67, 160, 71, 0); }
        }

        /* 玻璃拟态收据卡片 */
        .receipt-card {
            background: var(--glass-bg);
            backdrop-filter: blur(20px);
            border-radius: 30px;
            border: 1px solid rgba(255, 255, 255, 0.5);
            box-shadow: 0 20px 50px rgba(0,0,0,0.05);
            max-width: 800px;
            margin: 0 auto;
            padding: 40px;
            position: relative;
        }
        /* 装饰性锯齿底边效果 */
        .receipt-card::after {
            content: "";
            position: absolute;
            bottom: -10px; left: 0; right: 0;
            height: 10px;
            background-image: radial-gradient(circle, transparent 70%, var(--glass-bg) 75%);
            background-size: 20px 20px;
            background-position: 0 -10px;
        }

        .info-row {
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px dashed rgba(0,0,0,0.1);
        }
        .info-label { color: #7b7b7b; font-size: 0.9rem; }
        .info-value { font-weight: 700; color: #333; }

        /* 商品行微调 */
        .product-item {
            padding: 10px 0;
            display: flex;
            justify-content: space-between;
            font-size: 0.95rem;
        }

        .total-price {
            font-size: 1.8rem;
            font-weight: 800;
            color: #d81b60;
            margin-top: 20px;
        }

        /* 底部按钮 */
        .action-btn {
            border-radius: 50px;
            padding: 12px 25px;
            font-weight: bold;
            transition: 0.3s;
            text-decoration: none;
            display: inline-block;
            margin: 10px;
            border: none;
        }
        .btn-outline {
            background: rgba(255,255,255,0.6);
            color: #6a1b9a;
            border: 1px solid rgba(106, 27, 154, 0.2);
        }
        .btn-primary-custom {
            background: var(--primary-gradient);
            color: white !important;
            box-shadow: 0 10px 20px rgba(161, 140, 209, 0.3);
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
        <div class="success-hero">
            <div class="success-icon-wrap">✓</div>
            <h2 class="fw-bold text-dark">订单已收到！</h2>
            <p class="text-muted">好书已经在为您打包的路上，准备开启阅读之旅吧。</p>
        </div>

        <c:if test="${!empty order}">
            <div class="receipt-card">
                <h5 class="fw-bold mb-4" style="color: #4a148c;">订单概览</h5>

                <div class="info-row">
                    <span class="info-label">订单编号</span>
                    <span class="info-value" style="font-family: monospace;">${order.id}</span>
                </div>
                <div class="info-row">
                    <span class="info-label">支付状态</span>
                    <span class="info-value text-success">已确认</span>
                </div>
                <div class="info-row">
                    <span class="info-label">下单时间</span>
                    <span class="info-value"><fmt:formatDate value="${order.orderTime}" pattern="yyyy-MM-dd HH:mm"/></span>
                </div>

                <div class="mt-4 pt-2">
                    <div class="info-label mb-3">商品清单</div>
                    <c:forEach items="${orderItems}" var="item">
                        <div class="product-item">
                            <span>${item.product.name} <small class="text-muted">×${item.num}</small></span>
                            <span class="fw-bold">¥<fmt:formatNumber value="${item.product.price * item.num}" pattern="#0.00" /></span>
                        </div>
                    </c:forEach>
                </div>

                <div class="text-end mt-4 pt-3 border-top">
                    <div class="info-label">实付款</div>
                    <div class="total-price">¥<fmt:formatNumber value="${order.totalPrice}" pattern="#0.00" /></div>
                </div>
            </div>
        </c:if>

        <div class="text-center mt-5">
            <a href="${pageContext.request.contextPath}/OrderListServlet" class="action-btn btn-outline">我的订单</a>
            <a href="${pageContext.request.contextPath}/ListServlet" class="action-btn btn-outline">继续购物</a>
            <a href="${pageContext.request.contextPath}/client/index.jsp" class="action-btn btn-primary-custom">回到首页</a>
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