<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>后台管理 - 用户订单详情</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        :root {
            --admin-dark: #2c3e50;
            --admin-blue: #34495e;
            --accent-blue: #3498db;
            --bg-gray: #f4f7f6;
        }

        body {
            background-color: var(--bg-gray);
            font-family: 'Segoe UI', system-ui, sans-serif;
            color: #333;
        }

        .admin-header-stripe {
            height: 4px;
            background: linear-gradient(90deg, #3498db, #f39c12);
            width: 100%;
        }

        .admin-container {
            max-width: 1300px;
            margin: 30px auto;
            padding: 0 20px;
        }

        .order-card {
            background: white;
            border: none;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.03);
            margin-bottom: 20px;
            overflow: hidden;
            border-left: 4px solid transparent;
        }
        
        .order-card.status-pending { border-left-color: #f39c12; }
        .order-card.status-paid { border-left-color: #3498db; }
        .order-card.status-shipped { border-left-color: #9b59b6; }
        .order-card.status-completed { border-left-color: #2ecc71; }
        .order-card.status-cancelled { border-left-color: #95a5a6; }

        .order-header {
            padding: 15px 20px;
            background-color: #f8fafc;
            border-bottom: 1px solid #f1f5f9;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .order-body {
            padding: 20px;
        }
        
        .status-badge {
            font-size: 0.8rem;
            padding: 4px 10px;
            border-radius: 4px;
            font-weight: 600;
        }
        
        .item-pill {
            background: #f1f5f9;
            padding: 4px 10px;
            border-radius: 4px;
            font-size: 0.85rem;
            margin-right: 8px;
            margin-bottom: 8px;
            display: inline-block;
        }
    </style>
</head>
<body>

<div class="admin-header-stripe"></div>

<jsp:include page="/client/header.jsp"></jsp:include>
<jsp:include page="../../admin/menu.jsp">
    <jsp:param name="page" value="order"/>
</jsp:include>

<div class="admin-container">
    <div class="d-flex align-items-center mb-4">
        <a href="${pageContext.request.contextPath}/AdminOrderServlet?method=listUsers" class="btn btn-outline-secondary me-3">
            ← 返回用户列表
        </a>
        <h4 class="m-0">
            <span class="fw-bold text-primary">${targetUser.name}</span> 的订单记录
        </h4>
    </div>

    <c:choose>
        <c:when test="${empty orders}">
            <div class="text-center py-5 bg-white rounded shadow-sm">
                <p class="text-muted mb-0">该用户暂无订单记录</p>
            </div>
        </c:when>
        <c:otherwise>
            <c:forEach items="${orders}" var="order">
                <div class="order-card status-${order.status}">
                    <div class="order-header">
                        <div>
                            <span class="fw-bold me-2">订单号 #${order.id}</span>
                            <span class="text-muted small">
                                <fmt:formatDate value="${order.orderTime}" pattern="yyyy-MM-dd HH:mm:ss"/>
                            </span>
                        </div>
                        <div class="d-flex align-items-center gap-3">
                            <span class="fw-bold text-danger">¥<fmt:formatNumber value="${order.totalPrice}" pattern="#0.00" /></span>
                            
                            <!-- 状态修改表单 -->
                            <form action="${pageContext.request.contextPath}/AdminOrderServlet" method="post" class="d-flex align-items-center m-0">
                                <input type="hidden" name="method" value="updateStatus">
                                <input type="hidden" name="orderId" value="${order.id}">
                                <input type="hidden" name="userId" value="${targetUser.id}">
                                
                                <select name="status" class="form-select form-select-sm me-2" style="width: auto;" onchange="this.form.submit()">
                                    <option value="pending" ${order.status == 'pending' ? 'selected' : ''}>待处理</option>
                                    <option value="paid" ${order.status == 'paid' ? 'selected' : ''}>已支付</option>
                                    <option value="shipped" ${order.status == 'shipped' ? 'selected' : ''}>已发货</option>
                                    <option value="completed" ${order.status == 'completed' ? 'selected' : ''}>已完成</option>
                                    <option value="cancelled" ${order.status == 'cancelled' ? 'selected' : ''}>已取消</option>
                                </select>
                            </form>
                        </div>
                    </div>
                    <div class="order-body">
                        <div class="text-muted small mb-2">商品清单：</div>
                        <div>
                            <c:set var="items" value="${orderItemsMap[order.id]}" />
                            <c:forEach items="${items}" var="item">
                                <div class="item-pill">
                                    <span class="text-dark">${item.product.name}</span>
                                    <span class="text-muted ms-1">x${item.num}</span>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </c:otherwise>
    </c:choose>
</div>

<jsp:include page="/client/footer.jsp"></jsp:include>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>