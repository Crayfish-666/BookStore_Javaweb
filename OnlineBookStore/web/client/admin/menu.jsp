<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<style>
    /* obsidian 极简黑风格导航 */
    .admin-nav-wrapper {
        background: #1a1c1e; /* 深曜石黑 */
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        padding: 5px 0;
        border-bottom: 1px solid #333;
    }

    /* 品牌 Logo 区域 */
    .admin-brand {
        font-family: 'Inter', system-ui, sans-serif;
        color: #ffffff;
        font-weight: 700;
        font-size: 1.1rem;
        padding-right: 40px;
        display: flex;
        align-items: center;
        letter-spacing: -0.5px;
    }
    .brand-dot {
        width: 8px;
        height: 8px;
        background: #3b82f6; /* 科技蓝 */
        border-radius: 50%;
        margin-left: 6px;
        display: inline-block;
        box-shadow: 0 0 10px #3b82f6;
    }

    .admin-nav .nav-link {
        color: #94a3b8 !important; /* 冷灰色文字 */
        font-weight: 500;
        font-size: 0.9rem;
        margin: 0 5px;
        padding: 10px 18px !important;
        border-radius: 8px;
        transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
    }

    /* 悬停效果：背景微亮，文字变蓝 */
    .admin-nav .nav-link:hover {
        color: #3b82f6 !important;
        background: rgba(59, 130, 246, 0.08);
    }

    /* 激活状态：胶囊高亮 */
    .admin-nav .nav-link.active {
        color: #ffffff !important;
        background: #3b82f6 !important;
        box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);
    }

    /* 退出按钮：极简描边 */
    .nav-exit-wrap {
        border-left: 1px solid #334155;
        margin-left: 20px;
        padding-left: 20px;
    }

    .nav-exit {
        color: #ef4444 !important; /* 警示红 */
        font-size: 0.85rem !important;
        border: 1px solid rgba(239, 68, 68, 0.3);
        border-radius: 6px;
        padding: 6px 16px !important;
        transition: 0.3s;
    }
    .nav-exit:hover {
        background: #ef4444 !important;
        color: #fff !important;
        box-shadow: 0 0 15px rgba(239, 68, 68, 0.4);
    }

    /* 响应式微调 */
    @media (max-width: 992px) {
        .admin-brand { font-size: 0.9rem; padding-right: 15px; }
        .admin-nav .nav-link { padding: 8px 12px !important; font-size: 0.85rem; }
    }
</style>

<div class="admin-nav-wrapper">
    <div class="container">
        <div class="d-flex align-items-center">
            <div class="admin-brand">
                Console<span class="brand-dot"></span>
            </div>

            <ul class="nav admin-nav">
                <li class="nav-item">
                    <a class="nav-link ${param.page == 'order' ? 'active' : ''}" href="${pageContext.request.contextPath}/AdminOrderServlet?method=listUsers">
                        订单控制台
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${param.page == 'user' ? 'active' : ''}" href="${pageContext.request.contextPath}/UserListServlet">
                        用户矩阵
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${param.page == 'product' ? 'active' : ''}" href="${pageContext.request.contextPath}/AdminProductServlet?method=list">
                        书库资源
                    </a>
                </li>
            </ul>

            <div class="ms-auto d-flex align-items-center nav-exit-wrap">
                <a class="nav-link nav-exit" href="${pageContext.request.contextPath}/client/index.jsp">
                    退出系统
                </a>
            </div>
        </div>
    </div>
</div>