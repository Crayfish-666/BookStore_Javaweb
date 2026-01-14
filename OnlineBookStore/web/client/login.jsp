<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>登录 - 网上书城</title>
    <link href="${pageContext.request.contextPath}/client/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex flex-column min-vh-100">

<jsp:include page="header.jsp"></jsp:include>

<main class="flex-grow-1 d-flex align-items-center justify-content-center py-5">
    <div class="card shadow-sm" style="width: 100%; max-width: 400px;">
        <div class="card-body p-4">
            <h3 class="card-title text-center mb-4">用户登录</h3>
            
            <form action="${pageContext.request.contextPath}/LoginServlet" method="post">
                <div class="mb-3">
                    <label for="username" class="form-label">账号</label>
                    <input type="text" class="form-control" id="username" name="name" required placeholder="请输入账号">
                    <div class="form-text text-danger">${formBean.errors.name}${DBMes}</div>
                </div>
                
                <div class="mb-3">
                    <label for="password" class="form-label">密码</label>
                    <input type="password" class="form-control" id="password" name="password" required placeholder="请输入密码">
                </div>
                
                <div class="d-grid gap-2">
                    <button type="submit" class="btn btn-primary">立即登录</button>
                </div>
                
                <div class="mt-3 text-center">
                    <a href="${pageContext.request.contextPath}/client/uregister.jsp" class="text-decoration-none">还没有账号？立即注册</a>
                </div>
            </form>
        </div>
    </div>
</main>

<jsp:include page="footer.jsp"></jsp:include>
<script src="${pageContext.request.contextPath}/client/js/bootstrap.bundle.min.js"></script>
</body>
</html>