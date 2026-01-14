<%--
  Created by IntelliJ IDEA.
  User: Crayfish'sLaptop
  Date: 2026/1/13
  Time: 17:46
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About</title>
    <style>
        /* --- 核心变量与设置 --- */
        :root {
            --bg-dark: #0f0c29;
            --neon-blue: #00f2fe;
            --neon-purple: #4facfe;
            --neon-pink: #ff0099;
            --text-light: #ffffff;
            --glass-bg: rgba(255, 255, 255, 0.05);
            --glass-border: rgba(255, 255, 255, 0.1);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Montserrat', sans-serif; /* 建议使用现代无衬线字体 */
            background-color: var(--bg-dark);
            color: var(--text-light);
            overflow-x: hidden; /* 防止横向滚动条 */
            min-height: 100vh;
            position: relative;
        }

        /* --- 动态背景层 --- */
        /* 创建一个巨大的旋转渐变光晕 */
        .animated-bg-blob {
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 150vmax; /* 确保覆盖整个屏幕 */
            height: 150vmax;
            background-image: conic-gradient(
                    from 0deg,
                    var(--neon-blue),
                    var(--neon-purple),
                    var(--neon-pink),
                    var(--neon-purple),
                    var(--neon-blue)
            );
            opacity: 0.25;
            filter: blur(100px); /* 极度模糊制造光晕感 */
            animation: rotateBlob 30s linear infinite;
            z-index: -1;
        }

        @keyframes rotateBlob {
            0% { transform: translate(-50%, -50%) rotate(0deg); }
            100% { transform: translate(-50%, -50%) rotate(360deg); }
        }

        /* --- 通用玻璃拟态样式 --- */
        .glass {
            background: var(--glass-bg);
            backdrop-filter: blur(12px); /* 核心：背景磨砂模糊 */
            -webkit-backdrop-filter: blur(12px);
            border: 1px solid var(--glass-border);
            border-radius: 20px;
            box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.37);
        }

        /* --- 布局与容器 --- */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 2rem;
        }

        /* --- Hero 区域 (首屏) --- */
        .hero-section {
            min-height: 90vh;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 4rem 0;
        }

        .hero-content {
            flex: 1;
            padding-right: 3rem;
        }

        /* 渐变文字效果 */
        h1.gradient-text {
            font-size: 5rem;
            font-weight: 800;
            line-height: 1.1;
            margin-bottom: 1.5rem;
            background: linear-gradient(to right, var(--neon-blue), var(--neon-pink));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            animation: textShine 5s linear infinite alternate;
        }

        @keyframes textShine {
            0% { filter: hue-rotate(0deg); }
            100% { filter: hue-rotate(90deg); }
        }

        .hero-subtitle {
            font-size: 1.5rem;
            opacity: 0.8;
            margin-bottom: 3rem;
            max-width: 600px;
        }

        /* 发光按钮 */
        .glow-btn {
            display: inline-block;
            padding: 1rem 2.5rem;
            background: transparent;
            color: var(--neon-blue);
            border: 2px solid var(--neon-blue);
            border-radius: 50px;
            font-size: 1.1rem;
            font-weight: bold;
            text-decoration: none;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .glow-btn:hover {
            background: var(--neon-blue);
            color: var(--bg-dark);
            box-shadow: 0 0 20px var(--neon-blue), 0 0 40px var(--neon-blue);
        }

        /* 右侧 CSS 3D 能量球Visual */
        .hero-visual {
            flex: 1;
            display: flex;
            justify-content: center;
            position: relative;
        }

        .cyber-sphere {
            width: 300px;
            height: 300px;
            border-radius: 50%;
            position: relative;
            /* 使用多重阴影制造发光球体效果 */
            box-shadow:
                    inset 0 0 50px #fff,
                    inset 20px 0 80px var(--neon-pink),
                    inset -20px 0 80px var(--neon-blue),
                    inset 20px 0 300px var(--neon-purple),
                    0 0 50px #fff,
                    -10px 0 80px var(--neon-pink),
                    10px 0 80px var(--neon-blue);
            animation: rotateSphere 10s linear infinite alternate;
        }

        .cyber-sphere::after {
            content: '';
            position: absolute;
            width: 100%; height: 100%;
            border-radius: 50%;
            border: 2px dashed rgba(255,255,255,0.5);
            animation: rotateBlob 20s linear infinite reverse;
        }

        @keyframes rotateSphere {
            0% { transform: rotate(0deg) scale(1); }
            100% { transform: rotate(360deg) scale(1.1); }
        }

        /* --- 特性卡片区域 --- */
        .features-section {
            padding: 5rem 0;
        }

        .section-title {
            text-align: center;
            font-size: 2.5rem;
            margin-bottom: 3rem;
        }

        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
        }

        .feature-card {
            padding: 3rem 2rem;
            text-align: center;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            cursor: pointer;
        }

        .feature-card:hover {
            transform: translateY(-15px) scale(1.03);
            /* 悬停时卡片边缘发光 */
            border-color: var(--neon-purple);
            box-shadow: 0 15px 40px -10px rgba(124, 79, 255, 0.5);
        }

        .card-icon {
            font-size: 3.5rem;
            margin-bottom: 1.5rem;
            display: inline-block;
            /* 图标渐变色 */
            background: linear-gradient(to bottom right, var(--neon-blue), var(--neon-pink));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .feature-card h3 {
            font-size: 1.5rem;
            margin-bottom: 1rem;
            transition: color 0.3s;
        }

        .feature-card:hover h3 {
            color: var(--neon-blue);
        }

        .feature-card p {
            opacity: 0.7;
            line-height: 1.7;
        }

        /* --- 进场动画实用类 --- */
        .fade-in-up {
            opacity: 0;
            transform: translateY(30px);
            animation: fadeInUp 0.8s ease forwards;
        }

        /* 延迟类，用于错开动画时间 */
        .delay-1 { animation-delay: 0.2s; }
        .delay-2 { animation-delay: 0.4s; }
        .delay-3 { animation-delay: 0.6s; }
        .delay-4 { animation-delay: 0.8s; }

        @keyframes fadeInUp {
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* --- 移动端适配 --- */
        @media (max-width: 768px) {
            .hero-section {
                flex-direction: column-reverse;
                text-align: center;
                padding-top: 2rem;
            }
            .hero-content { padding-right: 0; }
            h1.gradient-text { font-size: 3.5rem; }
            .hero-visual { margin-bottom: 3rem; }
            .cyber-sphere { width: 200px; height: 200px; }
            .hero-subtitle { margin: 0 auto 3rem auto; }
        }
    </style>
</head>
<body>

<div class="animated-bg-blob"></div>

<main class="container">

    <section class="hero-section">
        <div class="hero-content">
            <h1 class="gradient-text fade-in-up">重新定义<br>您的数字体验</h1>
            <p class="hero-subtitle fade-in-up delay-1">
                我们融合尖端科技与极致美学，打造具有未来感的交互界面，捕捉每一位访客的目光。
            </p>
            <a href="#features" class="glow-btn fade-in-up delay-2">探索未来 ✨</a>
        </div>

        <div class="hero-visual fade-in-up delay-3">
            <div class="cyber-sphere"></div>
        </div>
    </section>


    <section id="features" class="features-section">
        <h2 class="section-title fade-in-up">核心能力</h2>

        <div class="grid">
            <div class="glass feature-card fade-in-up delay-1">
                <span class="card-icon">⚡</span>
                <h3>极速响应</h3>
                <p>基于最新的 Web 技术栈构建，确保毫秒级的加载速度和丝般顺滑的交互体验，拒绝等待。</p>
            </div>

            <div class="glass feature-card fade-in-up delay-2">
                <span class="card-icon">🎨</span>
                <h3>视觉冲击</h3>
                <p>利用动态光影、全新的色彩搭配和细腻的动画效果，创造令人过目难忘的沉浸式视觉盛宴。</p>
            </div>

            <div class="glass feature-card fade-in-up delay-3">
                <span class="card-icon">🔗</span>
                <h3>无缝连接</h3>
                <p>打破设备壁垒。无论是在桌面大屏还是移动端，都能呈现一致且完美的自适应布局。</p>
            </div>
        </div>
    </section>

</main>

<script>
    // 简单的脚本：让页面向下滚动时，卡片也有进场动画（可选增强）
    // 这里为了简化，直接在CSS里用了加载时动画。
    // 如果需要滚动触发，可以使用 IntersectionObserver API。
</script>

</body>
</html>
