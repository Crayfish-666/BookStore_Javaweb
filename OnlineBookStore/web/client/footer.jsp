<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<style>
    .custom-footer {
        background: rgba(10, 10, 20, 0.9) !important;
        backdrop-filter: blur(10px);
        color: rgba(255, 255, 255, 0.8);
        border-top: 1px solid rgba(255, 255, 255, 0.1);
        padding-top: 3rem;
        padding-bottom: 2rem;
    }

    .footer-logo {
        filter: brightness(0) invert(1);
        opacity: 0.9;
    }

    .footer-link {
        color: rgba(255, 255, 255, 0.6);
        text-decoration: none;
        transition: all 0.3s;
        font-size: 0.9rem;
    }

    .footer-link:hover {
        color: #667eea;
        padding-left: 5px;
    }

    .copyright-section {
        border-top: 1px solid rgba(255, 255, 255, 0.05);
        margin-top: 2rem;
        padding-top: 1.5rem;
    }
</style>

<footer class="custom-footer mt-auto">
    <div class="container">
        <div class="row">
            <div class="col-lg-4 text-center text-lg-start mb-4 mb-lg-0">
                <img src="${pageContext.request.contextPath}/client/images/logo.png" alt="Logo" height="35" class="mb-3 footer-logo">
                <p class="small pe-lg-5">
                    我们致力于提供最纯粹的阅读体验，连接书籍与灵魂的桥梁。让知识在数字时代焕发新生。
                </p>
            </div>

            <div class="col-6 col-lg-2 mb-4 mb-lg-0">
                <h6 class="text-white fw-bold mb-3">图书分类</h6>
                <ul class="list-unstyled">
                    <li><a href="#" class="footer-link">文学艺术</a></li>
                    <li><a href="#" class="footer-link">技术开发</a></li>
                    <li><a href="#" class="footer-link">少儿科普</a></li>
                </ul>
            </div>

            <div class="col-6 col-lg-2 mb-4 mb-lg-0">
                <h6 class="text-white fw-bold mb-3">服务支持</h6>
                <ul class="list-unstyled">
                    <li><a href="#" class="footer-link">配送政策</a></li>
                    <li><a href="#" class="footer-link">售后申请</a></li>
                    <li><a href="#" class="footer-link">联系我们</a></li>
                </ul>
            </div>

            <div class="col-lg-4">
                <h6 class="text-white fw-bold mb-3">获取最新资讯</h6>
                <div class="input-group mb-2">
                    <input type="text" class="form-control form-control-sm bg-dark border-secondary text-white shadow-none" placeholder="输入邮箱地址">
                    <button class="btn btn-primary btn-sm px-3 border-0" style="background: var(--primary-gradient);">订阅</button>
                </div>
            </div>
        </div>

        <div class="row copyright-section">
            <div class="col-md-6 text-center text-md-start mb-2 mb-md-0">
                <small>&copy; 2026 网上书城 · 开启灵感之旅</small>
            </div>
            <div class="col-md-6 text-center text-md-end">
                <a href="#" class="footer-link me-3">隐私条款</a>
                <a href="#" class="footer-link">站点地图</a>
            </div>
        </div>
    </div>
</footer>