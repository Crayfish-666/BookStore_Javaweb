<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>注册 - 网上书城</title>
    <link href="${pageContext.request.contextPath}/client/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex flex-column min-vh-100">

<jsp:include page="header.jsp"></jsp:include>

<main class="flex-grow-1 py-5">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-8 col-lg-6">
                <div class="card shadow-sm">
                    <div class="card-body p-4 p-md-5">
                        <h3 class="card-title text-center mb-4">新会员注册</h3>
                        
                        <form action="${pageContext.request.contextPath}/RegisterServlet" method="post">
                            <div class="mb-3">
                                <label for="email" class="form-label">邮箱地址</label>
                                <input type="email" class="form-control" id="email" name="email" required>
                            </div>
                            
                            <div class="mb-3">
                                <label for="username" class="form-label">账号</label>
                                <input type="text" class="form-control" id="username" name="name" required placeholder="字母数字下划线 1-10位">
                                <div class="form-text text-danger">${formBean.errors.name}${DBMes}</div>
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="password" class="form-label">密码</label>
                                    <input type="password" class="form-control" id="password" name="password" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label for="repassword" class="form-label">确认密码</label>
                                    <input type="password" class="form-control" id="repassword" name="password2" required>
                                </div>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label d-block">性别</label>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="sex" id="male" value="男" checked>
                                    <label class="form-check-label" for="male">男</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="sex" id="female" value="女">
                                    <label class="form-check-label" for="female">女</label>
                                </div>
                            </div>
                            
                            <div class="mb-3">
                                <label for="telephone" class="form-label">联系电话</label>
                                <input type="tel" class="form-control" id="telephone" name="telephone">
                            </div>
                            
                            <div class="mb-3">
                                <label for="introduce" class="form-label">个人介绍</label>
                                <textarea class="form-control" id="introduce" name="introduce" rows="3"></textarea>
                            </div>
                            
                            <div class="d-grid gap-2 mt-4">
                                <button type="submit" class="btn btn-primary btn-lg">注册</button>
                            </div>
                            
                            <div class="mt-3 text-center">
                                <a href="${pageContext.request.contextPath}/client/login.jsp" class="text-decoration-none">已有账号？立即登录</a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</main>

<jsp:include page="footer.jsp"></jsp:include>
<script src="${pageContext.request.contextPath}/client/js/bootstrap.bundle.min.js"></script>
</body>
</html>