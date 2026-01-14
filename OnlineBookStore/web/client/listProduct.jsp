<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>探索书城 - 全部商品</title>
    <link href="${pageContext.request.contextPath}/client/css/bootstrap.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            /* 调整玻璃背景，使其在深色/亮色背景下都更有质感 */
            --glass-bg: rgba(255, 255, 255, 0.75);
        }

        body {
            /* 使用淡色渐变作为基底，防止纯白带来的空旷感 */
            background: linear-gradient(180deg, #f0f2f5 0%, #e8eaf6 100%);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            margin: 0;
        }

        /* 强化动态背景：增加颜色深度 */
        #bg-canvas {
            position: fixed;
            top: 0; left: 0; width: 100%; height: 100%;
            z-index: -1;
            filter: blur(80px); /* 增加模糊度让过渡更柔和 */
            opacity: 0.7; /* 提高透明度，减少留白感 */
        }

        .main-wrapper { flex: 1 0 auto; padding-bottom: 60px; }

        /* 搜索容器增加层次感 */
        .search-container {
            background: white;
            border-radius: 50px;
            padding: 8px 15px;
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.15);
            border: 1px solid rgba(102, 126, 234, 0.2);
            margin-bottom: 50px;
        }

        /* 书籍卡片细节优化 */
        .book-card {
            background: var(--glass-bg);
            backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 255, 255, 0.5);
            border-radius: 24px;
            overflow: hidden;
            transition: all 0.4s ease;
            height: 100%;
            display: flex;
            flex-direction: column;
        }
        .book-card:hover {
            transform: translateY(-12px);
            box-shadow: 0 25px 50px rgba(0,0,0,0.12);
            border-color: #667eea;
        }

        .img-container {
            padding: 25px;
            background: rgba(255,255,255,0.4);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 240px;
        }
        .book-img {
            height: 200px;
            object-fit: contain;
            filter: drop-shadow(2px 10px 12px rgba(0,0,0,0.15));
        }

        /* ISBN 标签样式 */
        .isbn-tag {
            font-size: 0.75rem;
            background: rgba(102, 126, 234, 0.1);
            color: #5a67d8;
            padding: 2px 10px;
            border-radius: 50px;
            display: inline-block;
            margin-bottom: 10px;
        }

        .price-text {
            font-size: 1.3rem;
            font-weight: 800;
            background: var(--primary-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .add-cart-btn {
            background: var(--primary-gradient);
            border: none;
            color: white;
            border-radius: 12px;
            padding: 8px 15px;
            font-size: 0.9rem;
            font-weight: bold;
            transition: 0.3s;
        }
    </style>
</head>
<body class="d-flex flex-column">

<canvas id="bg-canvas"></canvas>

<div class="main-wrapper">
    <jsp:include page="header.jsp"></jsp:include>

    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-8 col-lg-6">
                <form action="${pageContext.request.contextPath}/ListServlet" method="get" class="search-container d-flex align-items-center">
                    <input type="text" name="textfield" class="form-control border-0 shadow-none bg-transparent"
                           value="${empty param.textfield ? (empty keyword ? '' : keyword) : param.textfield}"
                           placeholder="输入书名或搜索关键词...">
                    <button type="submit" class="btn btn-primary rounded-pill px-4 shadow-sm" style="background: var(--primary-gradient); border:none;">搜索</button>
                </form>
            </div>
        </div>

        <c:if test="${!empty products && products.size() > 0}">
            <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 row-cols-lg-4 g-4">
                <c:forEach items="${products}" var="product">
                    <div class="col">
                        <div class="book-card">
                            <div class="img-container">
                                <a href="${pageContext.request.contextPath}/ProductDetailServlet?id=${product.id}" class="d-block w-100 h-100 d-flex justify-content-center align-items-center">
                                    <c:set var="finalImg" value="${empty product.imageUrl ? '/client/images/book-placeholder.png' : '/client/images/bookpictures/'.concat(product.imageUrl)}"/>
                                    <img src="${pageContext.request.contextPath}${finalImg}" class="book-img" onerror="this.src='https://via.placeholder.com/150x200?text=No+Cover'">
                                </a>
                            </div>

                            <div class="card-body p-4 pt-2">
                                <div class="isbn-tag">ISBN: ${empty product.isbn ? '待补充' : product.isbn}</div>

                                <a href="${pageContext.request.contextPath}/ProductDetailServlet?id=${product.id}" class="text-decoration-none">
                                    <h6 class="fw-bold text-dark mb-2 text-truncate" title="${product.name}">${product.name}</h6>
                                </a>

                                <p class="small text-muted mb-4" style="height: 40px; overflow: hidden; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical;">
                                        ${empty product.description ? '暂无简介，快来开启这段阅读旅程吧。' : product.description}
                                </p>

                                <div class="d-flex align-items-center justify-content-between mt-auto">
                                    <div class="price-text">¥<fmt:formatNumber value="${product.price}" pattern="#0.00" /></div>

                                    <form action="${pageContext.request.contextPath}/AddCartServlet" method="post" class="d-flex align-items-center gap-2">
                                        <input type="number" name="num" value="1" min="1" class="form-control form-control-sm text-center shadow-none" style="width: 50px; border-radius: 8px;">
                                        <input type="hidden" name="pid" value="${product.id}">
                                        <button type="submit" class="add-cart-btn">＋</button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:if>

        <c:if test="${empty products || products.size() == 0}">
            <div class="text-center py-5">
                <h3 class="text-muted opacity-50">🛸 未能搜寻到相关书籍</h3>
            </div>
        </c:if>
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
        // 增加色块数量到 6 个，颜色更丰富，填充空白感
        const colors = ['#667eea', '#764ba2', '#a1c4fd', '#c2e9fb', '#fbc2eb'];
        for (let i = 0; i < 6; i++) {
            particles.push({
                x: Math.random() * width,
                y: Math.random() * height,
                vx: (Math.random() - 0.5) * 1.0,
                vy: (Math.random() - 0.5) * 1.0,
                vy: (Math.random() - 0.5) * 1.0,
                size: Math.random() * 400 + 400,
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