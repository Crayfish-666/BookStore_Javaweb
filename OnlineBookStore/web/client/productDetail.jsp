<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${product.name} - 商品详情</title>
    <link href="${pageContext.request.contextPath}/client/css/bootstrap.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --glass-bg: rgba(255, 255, 255, 0.85);
        }

        body {
            background: linear-gradient(180deg, #f0f2f5 0%, #e8eaf6 100%);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        
        #bg-canvas {
            position: fixed;
            top: 0; left: 0; width: 100%; height: 100%;
            z-index: -1;
            filter: blur(80px);
            opacity: 0.7;
        }

        .main-wrapper { flex: 1 0 auto; padding-bottom: 60px; }

        .detail-card {
            background: var(--glass-bg);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.6);
            border-radius: 24px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.05);
            overflow: hidden;
            margin-top: 40px;
        }
        
        .book-cover-container {
            background: rgba(255,255,255,0.5);
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px;
            height: 100%;
            min-height: 400px;
        }
        
        .book-cover {
            max-width: 100%;
            max-height: 400px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            border-radius: 4px;
            transition: transform 0.3s;
        }
        .book-cover:hover { transform: scale(1.02); }
        
        .book-info { padding: 40px; }
        
        .book-title {
            font-size: 2rem;
            font-weight: 800;
            margin-bottom: 15px;
            color: #2d3748;
        }
        
        .isbn-badge {
            display: inline-block;
            background: rgba(102, 126, 234, 0.1);
            color: #5a67d8;
            padding: 4px 12px;
            border-radius: 50px;
            font-size: 0.9rem;
            margin-bottom: 20px;
            font-family: monospace;
        }
        
        .price-tag {
            font-size: 2.5rem;
            font-weight: 800;
            background: var(--primary-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 25px;
        }
        
        .description-box {
            background: rgba(255,255,255,0.5);
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 30px;
            line-height: 1.8;
            color: #4a5568;
        }
        
        .action-area {
            display: flex;
            gap: 15px;
            align-items: center;
        }
        
        .btn-add-cart {
            background: var(--primary-gradient);
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 12px;
            font-weight: bold;
            font-size: 1.1rem;
            transition: 0.3s;
            flex-grow: 1;
        }
        .btn-add-cart:hover {
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
            transform: translateY(-2px);
            color: white;
        }
        
        .quantity-input {
            width: 80px;
            text-align: center;
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            height: 50px;
            font-weight: bold;
            font-size: 1.1rem;
        }
    </style>
</head>
<body class="d-flex flex-column">

<canvas id="bg-canvas"></canvas>

<div class="main-wrapper">
    <jsp:include page="header.jsp"></jsp:include>

    <div class="container">
        <nav aria-label="breadcrumb" class="mt-4">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/client/index.jsp">首页</a></li>
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/ListServlet">全部商品</a></li>
                <li class="breadcrumb-item active" aria-current="page">${product.name}</li>
            </ol>
        </nav>
        
        <div class="detail-card">
            <div class="row g-0">
                <div class="col-md-5 border-end border-light">
                    <div class="book-cover-container">
                        <c:set var="finalImg" value="${empty product.imageUrl ? '/client/images/book-placeholder.png' : '/client/images/bookpictures/'.concat(product.imageUrl)}"/>
                        <img src="${pageContext.request.contextPath}${finalImg}" class="book-cover" onerror="this.src='https://via.placeholder.com/300x400?text=No+Cover'">
                    </div>
                </div>
                <div class="col-md-7">
                    <div class="book-info">
                        <div class="isbn-badge">ISBN: ${empty product.isbn ? '暂无' : product.isbn}</div>
                        <h1 class="book-title">${product.name}</h1>
                        
                        <div class="price-tag">¥<fmt:formatNumber value="${product.price}" pattern="#0.00" /></div>
                        
                        <h5 class="fw-bold text-muted mb-3">内容简介</h5>
                        <div class="description-box">
                            ${empty product.description ? '暂无简介' : product.description}
                        </div>
                        
                        <form action="${pageContext.request.contextPath}/AddCartServlet" method="post" class="action-area">
                            <input type="hidden" name="pid" value="${product.id}">
                            <input type="number" name="num" value="1" min="1" class="form-control quantity-input shadow-none">
                            <button type="submit" class="btn btn-add-cart">
                                🛒 加入购物车
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp"></jsp:include>

<script src="${pageContext.request.contextPath}/client/js/bootstrap.bundle.min.js"></script>
</body>
</html>