<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>后台管理 - 订单控制台</title>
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

        .admin-card {
            background: white;
            border: none;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.05);
            overflow: hidden;
        }

        .card-header-custom {
            background: white;
            padding: 20px 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .card-title-text {
            font-size: 1.25rem;
            font-weight: 700;
            color: var(--admin-dark);
            margin: 0;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .table-custom { margin-bottom: 0; }
        .table-custom thead { background-color: #f8fafc; }
        .table-custom th {
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.75rem;
            letter-spacing: 0.05em;
            color: #64748b;
            padding: 15px 25px;
            border: none;
        }
        .table-custom td {
            padding: 15px 25px;
            font-size: 0.9rem;
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
        }
        .table-custom tbody tr:hover { background-color: #f8fbff; }
        
        .avatar-circle {
            width: 40px;
            height: 40px;
            background-color: #e2e8f0;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            color: #64748b;
            margin-right: 15px;
        }
        
        .btn-view {
            background-color: var(--accent-blue);
            color: white;
            border: none;
            padding: 6px 16px;
            border-radius: 6px;
            font-size: 0.85rem;
            text-decoration: none;
            transition: 0.2s;
        }
        .btn-view:hover {
            background-color: #2980b9;
            color: white;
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
    <div class="admin-card">
        <div class="card-header-custom">
            <h5 class="card-title-text">
                <span>👥</span> 用户订单概览
            </h5>
        </div>

        <div class="table-responsive">
            <table class="table table-custom">
                <thead>
                <tr>
                    <th style="width: 80px;">ID</th>
                    <th>用户信息</th>
                    <th>联系方式</th>
                    <th class="text-center">订单数量</th>
                    <th class="text-end">操作</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${userStats}" var="stat">
                    <tr>
                        <td class="text-muted">#${stat.user.id}</td>
                        <td>
                            <div class="d-flex align-items-center">
                                <div class="avatar-circle">
                                    ${stat.user.name.substring(0,1)}
                                </div>
                                <div>
                                    <div class="fw-bold text-dark">${stat.user.name}</div>
                                    <div class="small text-muted">${stat.user.email}</div>
                                </div>
                            </div>
                        </td>
                        <td>${stat.user.telephone}</td>
                        <td class="text-center">
                            <span class="badge rounded-pill ${stat.orderCount > 0 ? 'bg-primary' : 'bg-secondary'}">
                                ${stat.orderCount} 单
                            </span>
                        </td>
                        <td class="text-end">
                            <a href="${pageContext.request.contextPath}/AdminOrderServlet?method=listUserOrders&userId=${stat.user.id}" class="btn-view">
                                查看订单
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<jsp:include page="/client/footer.jsp"></jsp:include>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>