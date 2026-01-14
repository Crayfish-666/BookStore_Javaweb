<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>后台管理 - 客户权限控制</title>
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
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            color: #333;
        }

        /* 顶部管理栏装饰 */
        .admin-header-stripe {
            height: 4px;
            background: linear-gradient(90deg, #3498db, #2ecc71);
            width: 100%;
        }

        .admin-container {
            max-width: 1300px;
            margin: 30px auto;
            padding: 0 20px;
        }

        /* 专门为管理员设计的仪表盘卡片 */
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
            border-bottom: 1px solid #edf2f7;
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

        /* 表格样式升级 */
        .table-custom {
            margin-bottom: 0;
        }
        .table-custom thead {
            background-color: #f8fafc;
        }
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
            padding: 18px 25px;
            font-size: 0.9rem;
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
        }
        .table-custom tbody tr:hover {
            background-color: #f1f7ff;
        }

        /* 用户头像/缩写占位图 */
        .user-avatar {
            width: 35px;
            height: 35px;
            background: var(--admin-blue);
            color: white;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 0.8rem;
        }

        /* 按钮重定义：更硬朗 */
        .btn-add {
            background-color: var(--admin-dark);
            color: white;
            border: none;
            padding: 8px 20px;
            border-radius: 6px;
            font-weight: 600;
            transition: 0.3s;
        }
        .btn-add:hover {
            background-color: var(--accent-blue);
            color: white;
            transform: translateY(-1px);
        }

        .op-link {
            text-decoration: none;
            font-weight: 600;
            font-size: 0.85rem;
            transition: 0.2s;
        }
        .edit-link { color: var(--accent-blue); }
        .edit-link:hover { color: #2980b9; text-decoration: underline; }
        .del-link { color: #e74c3c; }
        .del-link:hover { color: #c0392b; text-decoration: underline; }

        /* 性别标签 */
        .sex-badge {
            padding: 4px 10px;
            border-radius: 4px;
            font-size: 0.75rem;
            font-weight: bold;
        }
        .sex-male { background: #e0f2fe; color: #0369a1; }
        .sex-female { background: #fdf2f8; color: #be185d; }
    </style>
</head>
<body>

<div class="admin-header-stripe"></div>

<jsp:include page="/client/header.jsp"></jsp:include>
<jsp:include page="menu.jsp">
    <jsp:param name="page" value="user"/>
</jsp:include>

<div class="admin-container">
    <div class="admin-card">
        <div class="card-header-custom">
            <h5 class="card-title-text">
                <span>👤</span> 客户管理中心
            </h5>
            <a href="${pageContext.request.contextPath}/client/admin/user_add.jsp" class="btn btn-add">
                + 新增会员账号
            </a>
        </div>

        <div class="table-responsive">
            <table class="table table-custom">
                <thead>
                <tr>
                    <th>用户信息</th>
                    <th>账号密码</th>
                    <th>性别</th>
                    <th>联系电话</th>
                    <th>个人介绍</th>
                    <th class="text-end">管理操作</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${users}" var="user">
                    <tr>
                        <td>
                            <div class="d-flex align-items-center">
                                <div class="user-avatar me-3">
                                        ${user.name.substring(0,1).toUpperCase()}
                                </div>
                                <div>
                                    <div class="fw-bold">${user.name}</div>
                                    <div class="text-muted small">${user.email}</div>
                                </div>
                            </div>
                        </td>
                        <td>
                            <div class="small">ID: <span class="text-secondary">${user.id}</span></div>
                            <div class="text-info" style="font-family: monospace;">PW: ********</div>
                        </td>
                        <td>
                                <span class="sex-badge ${user.sex == '男' ? 'sex-male' : 'sex-female'}">
                                        ${user.sex}
                                </span>
                        </td>
                        <td>${user.telephone}</td>
                        <td>
                            <div class="text-truncate" style="max-width: 150px;" title="${user.introduce}">
                                    ${empty user.introduce ? '无介绍' : user.introduce}
                            </div>
                        </td>
                        <td class="text-end">
                            <a class="op-link edit-link" href="${pageContext.request.contextPath}/UserEditServlet?id=${user.id}">编辑参数</a>
                            <span class="text-muted mx-2">|</span>
                            <a class="op-link del-link" href="javascript:void(0)"
                               onclick="if(confirm('警告：确定要彻底删除该客户资料吗？')) location.href='${pageContext.request.contextPath}/UserListServlet?method=delete&id=${user.id}'">
                                注销账号
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>

        <div class="p-3 bg-light text-muted small text-center border-top">
            当前共有 <strong class="text-dark">${users.size()}</strong> 位注册会员正在系统管理中
        </div>
    </div>
</div>

<jsp:include page="/client/footer.jsp"></jsp:include>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>