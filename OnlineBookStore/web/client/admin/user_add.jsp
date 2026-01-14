    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>添加用户 - 后台管理</title>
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
            background: linear-gradient(90deg, #3498db, #2ecc71);
            width: 100%;
        }

        .admin-container {
            max-width: 700px;
            margin: 40px auto;
            padding: 0 20px;
        }

        /* 表单卡片 */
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
            text-align: center;
        }

        .card-title-text {
            font-size: 1.4rem;
            font-weight: 800;
            color: var(--admin-dark);
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
        }

        .form-body {
            padding: 40px;
        }

        /* 表单控件美化 */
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

        /* 单选框定制 */
        .gender-selector {
            background: #f8fafc;
            padding: 10px 15px;
            border-radius: 8px;
            border: 1px solid #e2e8f0;
        }

        /* 底部按钮栏 */
        .form-footer {
            background-color: #f8fafc;
            padding: 25px 40px;
            border-top: 1px solid #edf2f7;
            display: flex;
            justify-content: center;
            gap: 15px;
        }

        .btn-submit {
            background-color: var(--admin-dark);
            color: white;
            border: none;
            padding: 10px 40px;
            border-radius: 8px;
            font-weight: 700;
            transition: 0.3s;
        }

        .btn-submit:hover {
            background-color: var(--accent-blue);
            color: white;
            transform: translateY(-2px);
        }

        .btn-reset {
            background-color: transparent;
            color: #64748b;
            border: 1px solid #cbd5e1;
            padding: 10px 30px;
            border-radius: 8px;
            font-weight: 600;
        }

        .btn-reset:hover {
            background-color: #f1f5f9;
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
            <h4 class="card-title-text">
                <span>👤</span> 创建新会员账号
            </h4>
        </div>

        <form action="${pageContext.request.contextPath}/UserAddServlet" method="post">
            <div class="form-body">
                <div class="row g-4">
                    <div class="col-md-6">
                        <label class="form-label">电子邮箱 / Email</label>
                        <input type="email" name="email" class="form-control" placeholder="example@link.com" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">账户名称 / Username</label>
                        <input type="text" name="name" class="form-control" placeholder="用于登录的姓名" required>
                    </div>

                    <div class="col-12">
                        <label class="form-label">设置初始密码 / Password</label>
                        <input type="password" name="password" class="form-control" placeholder="请输入安全强度高的密码" required>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">性别 / Gender</label>
                        <div class="gender-selector d-flex align-items-center">
                            <div class="form-check form-check-inline mb-0 me-4">
                                <input class="form-check-input" type="radio" name="sex" id="male" value="男" checked>
                                <label class="form-check-label" for="male">男 (Male)</label>
                            </div>
                            <div class="form-check form-check-inline mb-0">
                                <input class="form-check-input" type="radio" name="sex" id="female" value="女">
                                <label class="form-check-label" for="female">女 (Female)</label>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">联系电话 / Phone</label>
                        <input type="text" name="telephone" class="form-control" placeholder="11位手机号">
                    </div>

                    <div class="col-12">
                        <label class="form-label">个人备注 / Introduction</label>
                        <textarea name="introduce" class="form-control" rows="3" placeholder="关于该用户的简要记录..."></textarea>
                    </div>
                </div>
            </div>

            <div class="form-footer">
                <button type="submit" class="btn btn-submit">确认添加用户</button>
                <button type="reset" class="btn btn-reset">清空重填</button>
            </div>
        </form>
    </div>
</div>

<jsp:include page="/client/footer.jsp"></jsp:include>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>