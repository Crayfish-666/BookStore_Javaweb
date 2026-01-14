<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>用户中心 - 网上书城</title>
    <link href="${pageContext.request.contextPath}/client/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<jsp:include page="header.jsp"></jsp:include>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card border-0 shadow-sm rounded-lg">
                <div class="card-header bg-white border-bottom-0 py-4">
                    <h3 class="mb-0 text-center fw-bold text-primary">个人资料</h3>
                </div>
                <div class="card-body p-5">
                    <c:choose>
                        <c:when test="${not empty sessionScope.user}">
                            <div class="text-center mb-5">
                                <div class="avatar-circle bg-primary text-white d-inline-flex align-items-center justify-content-center mb-3" style="width: 80px; height: 80px; border-radius: 50%; font-size: 2rem;">
                                    ${sessionScope.user.name.substring(0,1)}
                                </div>
                                <h4 class="mb-1">${sessionScope.user.name}</h4>
                                <p class="text-muted">普通会员</p>
                            </div>

                            <div class="row g-4">
                                <div class="col-md-6">
                                    <label class="form-label text-muted small">电子邮箱</label>
                                    <div class="p-3 bg-light rounded">${sessionScope.user.email}</div>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label text-muted small">联系电话</label>
                                    <div class="p-3 bg-light rounded">${sessionScope.user.telephone}</div>
                                </div>
                                <div class="col-12">
                                    <label class="form-label text-muted small">个人简介</label>
                                    <div class="p-3 bg-light rounded" style="min-height: 100px;">
                                        ${not empty sessionScope.user.introduce ? sessionScope.user.introduce : '这个用户很懒，什么都没写...'}
                                    </div>
                                </div>
                            </div>
                            
                            <div class="mt-5 text-center">
                                <a href="${pageContext.request.contextPath}/OrderListServlet" class="btn btn-outline-primary px-4 me-2">查看我的订单</a>
                                <a href="${pageContext.request.contextPath}/client/index.jsp" class="btn btn-primary px-4">返回首页</a>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="text-center py-5">
                                <p class="lead mb-4">您尚未登录</p>
                                <a href="${pageContext.request.contextPath}/client/login.jsp" class="btn btn-primary px-5">立即登录</a>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp"></jsp:include>
<script src="${pageContext.request.contextPath}/client/js/bootstrap.bundle.min.js"></script>
</body>
</html>
