<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %> 
<!DOCTYPE html>
<html>
<head>
<title>User Form</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
    <div class="container mt-5 col-md-6">
        <div class="card">
            <div class="card-header bg-primary text-white"><h3>User Information</h3></div>
            <div class="card-body">
                <form:form action="/admin/users/saveOrUpdate" method="POST" modelAttribute="user">
                    
                    <div class="mb-3">
                        <label>Username</label>
                        <form:input path="username" cssClass="form-control" readonly="${isEdit}" />
                    </div>

                    <div class="mb-3">
                        <label>Password</label>
                        <form:password path="password" cssClass="form-control" />
                    </div>

                    <div class="mb-3">
                        <label>Fullname</label>
                        <form:input path="fullname" cssClass="form-control" />
                    </div>
                    
                    <div class="mb-3">
                        <label>Email</label>
                        <form:input path="email" cssClass="form-control" />
                    </div>

                    <div class="form-check mb-3">
                        <form:checkbox path="admin" cssClass="form-check-input" />
                        <label class="form-check-label">Is Admin?</label>
                    </div>

                    <button type="submit" class="btn btn-primary">Save</button>
                    <a href="/admin/users" class="btn btn-secondary">Cancel</a>
                </form:form>
            </div>
        </div>
    </div>
    <jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>