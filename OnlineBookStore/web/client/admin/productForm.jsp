<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${empty product ? '添加商品' : '编辑商品'} - 后台管理系统</title>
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
            max-width: 900px;
            margin: 40px auto;
            padding: 0 20px;
        }

        /* 表单卡片样式 */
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
        }

        .card-title-text {
            font-size: 1.4rem;
            font-weight: 800;
            color: var(--admin-dark);
            margin: 0;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .form-body {
            padding: 40px;
        }

        /* 标签与输入框美化 */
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
            transition: all 0.2s;
            background-color: #f8fafc;
        }

        .form-control:focus {
            background-color: #fff;
            border-color: var(--accent-blue);
            box-shadow: 0 0 0 4px rgba(52, 152, 219, 0.1);
            outline: none;
        }

        .input-group-text {
            background-color: #e2e8f0;
            border: none;
            color: #475569;
            font-weight: bold;
        }

        /* 底部操作栏 */
        .form-footer {
            background-color: #f8fafc;
            padding: 25px 40px;
            border-top: 1px solid #edf2f7;
            display: flex;
            justify-content: flex-end;
            gap: 15px;
        }

        .btn-save {
            background-color: var(--admin-dark);
            color: white;
            border: none;
            padding: 10px 30px;
            border-radius: 8px;
            font-weight: 700;
            transition: 0.3s;
        }

        .btn-save:hover {
            background-color: var(--accent-blue);
            color: white;
            transform: translateY(-2px);
        }

        .btn-cancel {
            background-color: transparent;
            color: #64748b;
            border: 1px solid #cbd5e1;
            padding: 10px 30px;
            border-radius: 8px;
            font-weight: 600;
            transition: 0.3s;
        }

        .btn-cancel:hover {
            background-color: #f1f5f9;
            color: #334155;
        }

        .hint-text {
            font-size: 0.8rem;
            color: #94a3b8;
            margin-top: 6px;
        }
    </style>
</head>
<body>

<div class="admin-header-stripe"></div>

<jsp:include page="/client/header.jsp"></jsp:include>
<jsp:include page="menu.jsp">
    <jsp:param name="page" value="product"/>
</jsp:include>

<div class="admin-container">
    <div class="form-card">
        <div class="card-header-custom">
            <h4 class="card-title-text">
                <span>${empty product ? '📝' : '✏️'}</span>
                ${empty product ? '添加新商品' : '编辑商品信息'}
            </h4>
        </div>

        <form action="${pageContext.request.contextPath}/AdminProductServlet?method=save" method="post">
            <input type="hidden" name="id" value="${product.id}">

            <div class="form-body">
                <div class="row g-4">
                    <div class="col-12">
                        <label for="name" class="form-label">商品标题 / Book Title</label>
                        <input type="text" id="name" name="name" class="form-control"
                               placeholder="请输入完整的图书名称" value="${product.name}" required>
                    </div>

                    <div class="col-md-6">
                        <label for="price" class="form-label">销售价格</label>
                        <div class="input-group">
                            <span class="input-group-text">¥</span>
                            <input type="number" id="price" name="price" class="form-control"
                                   step="0.01" placeholder="0.00" value="${product.price}" required>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <label for="isbn" class="form-label">ISBN 编号</label>
                        <input type="text" id="isbn" name="isbn" class="form-control"
                               placeholder="国际标准书号" value="${product.isbn}">
                    </div>

                    <div class="col-12">
                        <label for="imageUrl" class="form-label">封面图片文件名</label>
                        <div class="input-group">
                            <input type="text" id="imageUrl" name="imageUrl" class="form-control"
                                   placeholder="例如: java_web.jpg" value="${product.imageUrl}">
                        </div>
                        <p class="hint-text">💡 图片请预先上传至 <code>images/bookpictures</code> 目录中</p>
                    </div>

                    <div class="col-12">
                        <label for="description" class="form-label">商品简介 / Description</label>
                        <textarea id="description" name="description" class="form-control"
                                  rows="6" placeholder="请详细描述书籍的内容、作者信息及推荐理由...">${product.description}</textarea>
                    </div>
                </div>
            </div>

            <div class="form-footer">
                <a href="${pageContext.request.contextPath}/AdminProductServlet?method=list" class="btn btn-cancel">取消修改</a>
                <button type="submit" class="btn btn-save">确认保存商品</button>
            </div>
        </form>
    </div>
</div>

<jsp:include page="/client/footer.jsp"></jsp:include>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>