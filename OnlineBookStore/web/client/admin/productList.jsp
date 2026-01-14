<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>后台管理 - 书库资源控制</title>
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

        /* 统一的管理员卡片风格 */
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

        /* 商品表格样式优化 */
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

        /* 图书封面微缩图 */
        .book-thumbnail {
            width: 45px;
            height: 60px;
            object-fit: cover;
            border-radius: 4px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            background-color: #eee;
            transition: transform 0.2s;
        }
        .book-thumbnail:hover {
            transform: scale(2.5);
            position: relative;
            z-index: 10;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        /* 价格标签 */
        .price-tag {
            font-weight: 700;
            color: #2c3e50;
        }

        /* 简介文本限制 */
        .desc-truncate {
            max-width: 250px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            color: #64748b;
            font-size: 0.85rem;
        }

        /* 按钮与操作 */
        .btn-add {
            background-color: #27ae60;
            color: white;
            border: none;
            padding: 8px 20px;
            border-radius: 6px;
            font-weight: 600;
        }
        .btn-add:hover { background-color: #219150; color: white; }

        .op-link {
            text-decoration: none;
            font-weight: 600;
            font-size: 0.85rem;
        }
        .edit-link { color: var(--accent-blue); }
        .del-link { color: #e74c3c; }
    </style>
</head>
<body>

<div class="admin-header-stripe"></div>

<jsp:include page="/client/header.jsp"></jsp:include>
<jsp:include page="menu.jsp">
    <jsp:param name="page" value="product"/>
</jsp:include>

<div class="admin-container">
    <div class="admin-card">
        <div class="card-header-custom">
            <h5 class="card-title-text">
                <span>📚</span> 商品库管理
            </h5>
            <a href="${pageContext.request.contextPath}/AdminProductServlet?method=add" class="btn btn-add">
                + 入库新书
            </a>
        </div>

        <div class="table-responsive">
            <table class="table table-custom">
                <thead>
                <tr>
                    <th style="width: 80px;">ID</th>
                    <th style="width: 100px;">封面</th>
                    <th>书名及ISBN</th>
                    <th>销售价</th>
                    <th>内容简介</th>
                    <th class="text-end">管理操作</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${products}" var="p">
                    <tr>
                        <td class="text-muted">#${p.id}</td>
                        <td>
                            <img src="${pageContext.request.contextPath}/client/images/bookpictures/${p.imageUrl}"
                                 alt="${p.name}" class="book-thumbnail">
                        </td>
                        <td>
                            <div class="fw-bold text-dark">${p.name}</div>
                            <div class="small text-muted" style="font-family: monospace;">ISBN: ${empty p.isbn ? '未记录' : p.isbn}</div>
                        </td>
                        <td>
                            <span class="price-tag">¥<fmt:formatNumber value="${p.price}" pattern="#0.00" /></span>
                        </td>
                        <td>
                            <div class="desc-truncate" title="${p.description}">
                                    ${empty p.description ? '暂无介绍内容' : p.description}
                            </div>
                        </td>
                        <td class="text-end">
                            <a class="op-link edit-link" href="${pageContext.request.contextPath}/AdminProductServlet?method=edit&id=${p.id}">编辑资料</a>
                            <span class="text-muted mx-2">|</span>
                            <a class="op-link del-link" href="javascript:void(0)" onclick="confirmDelete(${p.id})">下架删除</a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>

        <div class="p-3 bg-light text-muted small text-center border-top">
            书库内现有 <strong class="text-dark">${products.size()}</strong> 款图书正在销售中
        </div>
    </div>
</div>

<jsp:include page="/client/footer.jsp"></jsp:include>

<script>
    function confirmDelete(id) {
        if(confirm("⚠ 安全警告：\n确定要永久下架并删除这个商品吗？此操作不可撤销。")) {
            location.href = "${pageContext.request.contextPath}/AdminProductServlet?method=delete&id=" + id;
        }
    }
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>