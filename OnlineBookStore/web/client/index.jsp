<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>网上书城 - 灵动首页</title>
    <link href="${pageContext.request.contextPath}/client/css/bootstrap.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --glass-bg: rgba(255, 255, 255, 0.85);
        }

        body {
            margin: 0;
            padding: 0;
            overflow-x: hidden;
            background: #f8f9fa;
        }

        /* 动态背景画布 */
        #bg-canvas {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: -1;
            filter: blur(50px); /* 增加模糊感，让背景像流动的云彩 */
            opacity: 0.6;
        }

        /* 轮播图美化 */
        .carousel {
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            margin: 20px auto;
            max-width: 1300px;
        }
        .carousel-item img {
            height: 450px;
            object-fit: cover;
        }

        /* 玻璃拟态搜索框 */
        .search-glass-card {
            background: var(--glass-bg);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.3);
            border-radius: 24px;
            padding: 3rem;
            box-shadow: 0 15px 35px rgba(0,0,0,0.05);
            margin-top: -60px;
            position: relative;
            z-index: 10;
        }

        .user-name {
            background: var(--primary-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            font-weight: 800;
        }

        .form-control-custom {
            border-radius: 50px !important;
            padding: 1rem 2rem;
            border: 2px solid #eee;
            transition: all 0.3s;
        }

        .form-control-custom:focus {
            border-color: #667eea;
            box-shadow: 0 0 15px rgba(102, 126, 234, 0.2);
        }

        /* 分类按钮 */
        .category-pill {
            background: white;
            border: none;
            border-radius: 50px;
            padding: 12px 25px;
            font-weight: 600;
            color: #555;
            transition: all 0.3s;
            box-shadow: 0 4px 6px rgba(0,0,0,0.02);
            text-decoration: none;
            display: inline-block;
        }

        .category-pill:hover {
            background: var(--primary-gradient);
            color: white !important;
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(118, 75, 162, 0.2);
        }

        /* 公告美化 */
        .notice-glass {
            background: rgba(255, 255, 255, 0.6);
            border-radius: 20px;
            border-left: 8px solid #667eea;
            padding: 2rem;
        }
    </style>
</head>
<body class="d-flex flex-column min-vh-100">

<canvas id="bg-canvas"></canvas>

<jsp:include page="header.jsp"></jsp:include>

<main class="flex-grow-1 mt-4">
    <div id="mainCarousel" class="carousel slide container" data-bs-ride="carousel" data-bs-interval="2000">
        <div class="carousel-indicators">
            <button type="button" data-bs-target="#mainCarousel" data-bs-slide-to="0" class="active"></button>
            <button type="button" data-bs-target="#mainCarousel" data-bs-slide-to="1"></button>
            <button type="button" data-bs-target="#mainCarousel" data-bs-slide-to="2"></button>
            <button type="button" data-bs-target="#mainCarousel" data-bs-slide-to="3"></button>
            <button type="button" data-bs-target="#mainCarousel" data-bs-slide-to="4"></button>
        </div>
        <div class="carousel-inner">
            <div class="carousel-item active">
                <img src="${pageContext.request.contextPath}/client/ad/index_ad1.jpg" class="d-block w-100" alt="Ad 1" onerror="this.src='https://images.unsplash.com/photo-1507842217343-583bb7270b66?w=1200&h=450&fit=crop'">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/client/ad/index_ad2.jpg" class="d-block w-100" alt="Ad 2" onerror="this.src='https://images.unsplash.com/photo-1481627561322-6c94b7066e4d?w=1200&h=450&fit=crop'">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/client/ad/index_ad3.jpg" class="d-block w-100" alt="Ad 3" onerror="this.src='https://images.unsplash.com/photo-1507842217343-583bb7270b66?w=1200&h=450&fit=crop'">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/client/ad/index_ad4.jpg" class="d-block w-100" alt="Ad 4" onerror="this.src='https://images.unsplash.com/photo-1507842217343-583bb7270b66?w=1200&h=450&fit=crop'">
            </div>
            <div class="carousel-item">
                <img src="${pageContext.request.contextPath}/client/ad/index_ad5.jpg" class="d-block w-100" alt="Ad 5" onerror="this.src='https://images.unsplash.com/photo-1507842217343-583bb7270b66?w=1200&h=450&fit=crop'">
            </div>
        </div>
        <button class="carousel-control-prev" type="button" data-bs-target="#mainCarousel" data-bs-slide="prev">
            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Previous</span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#mainCarousel" data-bs-slide="next">
            <span class="carousel-control-next-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Next</span>
        </button>
    </div>

    <div class="container">
        <div class="row justify-content-center mb-5">
            <div class="col-lg-9">
                <div class="search-glass-card text-center">
                    <h5 class="text-muted mb-2">Welcome Back, <span class="user-name">${user.name != null ? user.name : "访客"}</span></h5>
                    <h2 class="fw-bold mb-4" style="letter-spacing: -1px;">今天想读点什么？</h2>

                    <form action="${pageContext.request.contextPath}/ListServlet" method="get" class="px-md-5">
                        <div class="input-group">
                            <input type="text" name="textfield" class="form-control form-control-lg form-control-custom" placeholder="输入书名、作者或关键词...">
                            <button class="btn btn-primary px-5 ms-2 rounded-pill fw-bold" type="submit" style="background: var(--primary-gradient); border:none;">搜索</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <div class="mb-5">
            <h4 class="fw-bold mb-4 ms-2">热门分类</h4>
            <div class="d-flex flex-wrap gap-3 justify-content-start">
                <a href="#" class="category-pill">📖 文学艺术</a>
                <a href="#" class="category-pill">💻 计算机科学</a>
                <a href="#" class="category-pill">📈 经济管理</a>
                <a href="#" class="category-pill">🎨 创意生活</a>
                <a href="#" class="category-pill">🇬🇧 外语学习</a>
                <a href="#" class="category-pill">🔬 科学技术</a>
            </div>
        </div>

        <div class="row mb-5">
            <div class="col-md-12">
                <div class="notice-glass">
                    <h5 class="fw-bold text-primary mb-3">📢 官方动态</h5>
                    <p class="text-secondary lead">我们正在优化您的阅读体验。全新“云端书库”功能即将上线，敬请期待！如有任何疑问，欢迎点击帮助中心联系我们。</p>
                </div>
            </div>
        </div>
    </div>
</main>

<jsp:include page="footer.jsp"></jsp:include>

<script>
    const canvas = document.getElementById('bg-canvas');
    const ctx = canvas.getContext('2d');
    let width, height, particles = [];

    function init() {
        width = canvas.width = window.innerWidth;
        height = canvas.height = window.innerHeight;
        particles = [];
        for (let i = 0; i < 7; i++) { // 创建5个巨大的彩色光点
            particles.push({
                x: Math.random() * width,
                y: Math.random() * height,
                vx: (Math.random() - 0.5) * 2.0,
                vy: (Math.random() - 0.5) * 2.0,
                size: Math.random() * 400 + 300,
                color: i % 2 === 0 ? '#667eea' : '#764ba2'
            });
        }
    }

    function animate() {
        ctx.clearRect(0, 0, width, height);
        particles.forEach(p => {
            p.x += p.vx;
            p.y += p.vy;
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
    init();
    animate();
</script>

<script src="${pageContext.request.contextPath}/client/js/bootstrap.bundle.min.js"></script>
</body>
</html>