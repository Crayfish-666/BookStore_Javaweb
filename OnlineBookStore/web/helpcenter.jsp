<%--
  Created by IntelliJ IDEA.
  User: Crayfish'sLaptop
  Date: 2026/1/13
  Time: 17:45
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>帮助中心</title>
    <style>
        :root {
            /* 高饱和度色盘 */
            --electric-blue: #0033FF;
            --hot-pink: #FF0055;
            --neon-yellow: #FFEA00;
            --deep-black: #111111;
            --pure-white: #FFFFFF;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
            background-color: var(--pure-white);
            color: var(--deep-black);
            line-height: 1.6;
        }

        /* 顶部导航 */
        header {
            background-color: var(--deep-black);
            color: var(--pure-white);
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 5px solid var(--neon-yellow);
        }

        .logo {
            font-weight: 900;
            font-size: 1.5rem;
            letter-spacing: -1px;
        }

        .logo span { color: var(--hot-pink); }

        /* Hero 区域：搜索 */
        .hero {
            background: linear-gradient(135deg, var(--electric-blue) 0%, var(--hot-pink) 100%);
            padding: 5rem 2rem;
            text-align: center;
            color: var(--pure-white);
        }

        .hero h1 {
            font-size: 3rem;
            margin-bottom: 1.5rem;
            font-weight: 800;
            text-shadow: 2px 2px 0px var(--deep-black);
        }

        .search-box {
            max-width: 600px;
            margin: 0 auto;
            position: relative;
        }

        .search-input {
            width: 100%;
            padding: 1.5rem;
            border: 4px solid var(--deep-black);
            font-size: 1.2rem;
            border-radius: 0; /* 锐利边缘 */
            box-shadow: 8px 8px 0px var(--deep-black);
            outline: none;
            transition: transform 0.2s;
        }

        .search-input:focus {
            transform: translate(-2px, -2px);
            box-shadow: 12px 12px 0px var(--neon-yellow);
        }

        /* 快速分类卡片 */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 4rem 2rem;
        }

        .section-title {
            font-size: 2rem;
            font-weight: 900;
            margin-bottom: 2rem;
            border-left: 10px solid var(--electric-blue);
            padding-left: 1rem;
            text-transform: uppercase;
        }

        .category-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
            margin-bottom: 4rem;
        }

        .card {
            background: var(--pure-white);
            border: 4px solid var(--deep-black);
            padding: 2rem;
            text-align: center;
            transition: all 0.3s;
            cursor: pointer;
            position: relative;
            overflow: hidden;
        }

        .card:hover {
            background-color: var(--neon-yellow);
            transform: translateY(-5px);
            box-shadow: 10px 10px 0px var(--hot-pink);
        }

        .card-icon {
            font-size: 3rem;
            margin-bottom: 1rem;
            color: var(--electric-blue);
        }

        .card h3 {
            font-weight: 800;
            margin-bottom: 0.5rem;
        }

        /* FAQ 列表 */
        .faq-section {
            background-color: #F0F0F0;
            padding: 3rem;
            border: 4px solid var(--deep-black);
        }

        .faq-item {
            background: var(--pure-white);
            border: 2px solid var(--deep-black);
            margin-bottom: 1rem;
            box-shadow: 4px 4px 0px var(--electric-blue);
        }

        .faq-question {
            padding: 1.5rem;
            font-weight: 700;
            cursor: pointer;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .faq-question::after {
            content: '+';
            font-size: 1.5rem;
            color: var(--hot-pink);
            font-weight: 900;
        }

        .faq-answer {
            padding: 0 1.5rem 1.5rem 1.5rem;
            color: #555;
            display: none; /* 实际交互需要JS，这里仅展示样式 */
        }

        /* 模拟展开效果 */
        .faq-item.active .faq-answer {
            display: block;
        }
        .faq-item.active .faq-question::after {
            content: '-';
        }

        /* 底部联系栏 */
        .footer-cta {
            background-color: var(--deep-black);
            color: var(--pure-white);
            text-align: center;
            padding: 4rem 2rem;
            margin-top: 4rem;
        }

        .cta-btn {
            display: inline-block;
            background-color: var(--hot-pink);
            color: var(--pure-white);
            padding: 1rem 3rem;
            font-weight: 900;
            text-decoration: none;
            font-size: 1.2rem;
            border: 3px solid var(--pure-white);
            margin-top: 1.5rem;
            box-shadow: 6px 6px 0px var(--electric-blue);
            transition: all 0.2s;
        }

        .cta-btn:hover {
            background-color: var(--neon-yellow);
            color: var(--deep-black);
            box-shadow: 6px 6px 0px var(--pure-white);
            border-color: var(--deep-black);
        }

    </style>
</head>
<body>

<header>
    <div class="logo">HELP<span>CENTER</span></div>
    <nav>
        <a href="/index.jsp" style="color:white; text-decoration:none; font-weight:700;">返回首页</a>
    </nav>
</header>

<section class="hero">
    <h1>遇到问题了？</h1>
    <div class="search-box">
        <input type="text" class="search-input" placeholder="输入关键词，例如：'重置密码' 或 '退款'">
    </div>
</section>

<div class="container">

    <div class="section-title">按类别浏览</div>
    <div class="category-grid">
        <div class="card">
            <div class="card-icon">🔐</div>
            <h3>账号与安全</h3>
            <p>登录、密码重置、两步验证</p>
        </div>
        <div class="card">
            <div class="card-icon">💳</div>
            <h3>账单与支付</h3>
            <p>发票、退款、订阅管理</p>
        </div>
        <div class="card">
            <div class="card-icon">🚀</div>
            <h3>新手入门</h3>
            <p>如何使用、功能介绍、设置</p>
        </div>
        <div class="card">
            <div class="card-icon">🐞</div>
            <h3>故障排除</h3>
            <p>报错修复、连接问题、Bug反馈</p>
        </div>
    </div>

    <div class="section-title">热门问题 (FAQ)</div>
    <div class="faq-section">
        <div class="faq-item active">
            <div class="faq-question">如何更改我的订阅计划？</div>
            <div class="faq-answer">
                进入“我的账户”页面，点击“订阅管理”，选择您想要升级或降级的套餐，系统将自动计算差价。
            </div>
        </div>
        <div class="faq-item">
            <div class="faq-question">在哪里下载购买的发票？</div>
            <div class="faq-answer">（点击展开答案...）</div>
        </div>
        <div class="faq-item">
            <div class="faq-question">为什么我的账号被锁定了？</div>
            <div class="faq-answer">（点击展开答案...）</div>
        </div>
        <div class="faq-item">
            <div class="faq-question">支持哪些支付方式？</div>
            <div class="faq-answer">（点击展开答案...）</div>
        </div>
    </div>

</div>

<footer class="footer-cta">
    <h2 style="font-size: 2.5rem; margin-bottom: 1rem;">没找到答案？</h2>
    <p>我们的人工客服团队随时待命，为您解决疑难杂症。</p>
    <a href="#" class="cta-btn">联系人工客服</a>
</footer>

</body>
</html>