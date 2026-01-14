<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>修改用户信息 - 后台管理</title>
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
            max-width: 700px;
            margin: 40px auto;
            padding: 0 20px;
        }

        /* 编辑卡片 */
        .form-card {
            background: white;
            border: none;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            overflow: hidden;
        }

        .card-header-custom {
            background: #fff;
            padding: 25px 30px;
            border-bottom: 1px solid #edf2f7;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
        }

        .card-title-text {
            font-size: 1.4rem;
            font-weight: 800;
            color: var(--admin-dark);
            margin: 0;
        }

        .user-id-badge {
            background: #e2e8f0;
            color: #475569;
            padding: 2px 10px;
            border-radius: 4px;
            font-size: 0.8rem;
            font-family: monospace;
        }

        .form-body {
            padding: 40px;
        }

        /* 统一标签与输入框 */
        .form-label {
            font-weight: 600;
            color: #64748b;
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 8px;
        }

        .form-control {
            border: 1px solid #e2e8f0;
            padding: 12px 15px;
            border-radius: 8px;
            background-color: #f8fafc;
            transition: all 0.2s ease;
        }

        .form-control:focus {
            background-color: #fff;
            border-color: var(--accent-blue);
            box-shadow: 0 0 0 4px rgba(52, 152, 219, 0.1);
        }

        /* 选框区域 */
        .gender-selector {
            background: #f8fafc;
            padding: 10px 15px;
            border-radius: 8px;
            border: 1px solid #e2e8f0;
        }

        /* 底部操作 */
        .form-footer {
            background-color: #f8fafc;
            padding: 25px 40px;
            border-top: 1px solid #edf2f7;
            display: flex;
            justify-content: center;
            gap: 15px;
        }

        .btn-save {
            background-color: var(--accent-blue);
            color: white;
            border: none;
            padding: 10px 40px;
            border-radius: 8px;
            font-weight: 700;
            transition: 0.3s;
        }

        .btn-save:hover {
            background-color: #2980b9;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.3);
        }

        .btn-back {
            background-color: transparent;
            color: #64748b;
            border: 1px solid #cbd5e1;
            padding: 10px 30px;
            border-radius: 8px;
            font-weight: 600;
        }
    </style>
</head>
<body>

<div class="admin-header-stripe"></div>

<jsp:include page="/client/header.jsp"></jsp:include>
<jsp:include page="menu.jsp">
    <jsp:param name="page" value="user"/>
</jsp:include>

<div class="admin-container">
    <div class="form-card">
        <div class="card-header-custom">
            <span style="font-size: 1.5rem;">⚙️</span>
            <h4 class="card-title-text">修改用户信息</h4>
            <span class="user-id-badge">UID: ${u.id}</span>
        </div>

        <form action="${pageContext.request.contextPath}/UserEditServlet" method="post">
            <input type="hidden" name="method" value="save">
            <input type="hidden" name="id" value="${u.id}">

            <div class="form-body">
                <div class="row g-4">
                    <div class="col-md-6">
                        <label class="form-label">会员邮箱 / Email</label>
                        <input type="email" name="email" value="${u.email}" class="form-control" required>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">账户名称 / Username</label>
                        <input type="text" name="name" value="${u.name}" class="form-control" required>
                    </div>

                    <div class="col-12">
                        <label class="form-label">登录密码 / Password</label>
                        <div class="input-group">
                            <input type="text" name="password" value="${u.password}" class="form-control" style="font-family: monospace;" required>
                            <span class="input-group-text bg-white">🔑</span>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">性别 / Gender</label>
                        <div class="gender-selector d-flex">
                            <div class="form-check form-check-inline mb-0 me-4">
                                <input class="form-check-input" type="radio" name="sex" id="male" value="男" ${u.sex == '男' ? 'checked' : ''}>
                                <label class="form-check-label" for="male">男</label>
                            </div>
                            <div class="form-check form-check-inline mb-0">
                                <input class="form-check-input" type="radio" name="sex" id="female" value="女" ${u.sex == '女' ? 'checked' : ''}>
                                <label class="form-check-label" for="female">女</label>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">联系电话 / Phone</label>
                        <input type="text" name="telephone" value="${u.telephone}" class="form-control">
                    </div>

                    <div class="col-12">
                        <label class="form-label">个人简述 / Bio</label>
                        <textarea name="introduce" class="form-control" rows="3">${u.introduce}</textarea>
                    </div>
                </div>
            </div>

            <div class="form-footer">
                <button type="button" class="btn btn-back" onclick="history.back()">返回列表</button>
                <button type="submit" class="btn btn-save">保存所有更改</button>
            </div>
        </form>
    </div>
</div>

<jsp:include page="/client/footer.jsp"></jsp:include>

</body>
</html>