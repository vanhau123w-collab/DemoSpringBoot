<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
<title>User List</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
    <div class="container mt-4">
        <div class="card">
            <div class="card-header bg-warning text-dark">
               <div class="row">
                   <div class="col-6"><h3>User Management</h3></div>
                   <div class="col-6 text-end"><a href="/admin/users/add" class="btn btn-primary"><i class="fas fa-plus"></i> Add User</a></div>
               </div>
            </div>
            <div class="card-body">
                <table class="table table-bordered">
                    <thead>
                        <tr><th>Username</th><th>Fullname</th><th>Email</th><th>Role</th><th>Action</th></tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${users}" var="u">
                            <tr>
                                <td>${u.username}</td>
                                <td>${u.fullname}</td>
                                <td>${u.email}</td>
                                <td>
                                    <span class="badge ${u.admin ? 'bg-danger' : 'bg-secondary'}">${u.admin ? 'Admin' : 'User'}</span>
                                </td>
                                <td>
                                    <a href="/admin/users/edit/${u.username}" class="btn btn-sm btn-info">Edit</a>
                                    <a href="/admin/users/delete/${u.username}" class="btn btn-sm btn-danger">Delete</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    <jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>