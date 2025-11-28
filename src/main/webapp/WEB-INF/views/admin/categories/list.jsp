<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>List Categories</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
    <div class="container mt-4">
        
        <div class="card">
            <div class="card-header bg-primary text-white">
                <div class="row">
                    <div class="col-md-6">
                        <h3>Category Management</h3>
                    </div>
                    <div class="col-md-6 text-end">
                        <a href="<c:url value='/admin/categories/add'/>" class="btn btn-warning">
                            <i class="fas fa-plus"></i> Add New Category
                        </a>
                    </div>
                </div>
            </div>

            <div class="card-body">
                <c:if test="${message != null}">
                    <div class="alert alert-primary" role="alert">
                        <i class="fas fa-info-circle"></i> ${message}
                    </div>
                </c:if>
                
                <table class="table table-striped table-hover table-bordered">
                    <thead class="table-dark">
                        <tr>
                            <th>Category ID</th>
                            <th>Category Name</th>
                            <th>Images</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${categories}" var="category">
                            <tr>
                                <td>${category.id}</td>
                                
                                <td>${category.categoryName}</td>
                                
                                <td>
                                    <c:if test="${not empty category.images}">
                                        <img src="${category.images}" width="50" height="50" style="object-fit: cover;">
                                    </c:if>
                                </td>
                                
                                <td>
                                    <a href="<c:url value='/admin/categories/view/${category.id}'/>" class="btn btn-outline-info btn-sm">
                                        <i class="fa fa-eye"></i> View
                                    </a>
                                    
                                    <a href="<c:url value='/admin/categories/edit/${category.id}'/>" class="btn btn-outline-warning btn-sm">
                                        <i class="fa fa-edit"></i> Edit
                                    </a>
                                    
                                    <a href="<c:url value='/admin/categories/delete/${category.id}'/>" class="btn btn-outline-danger btn-sm"
                                       onclick="return confirm('Bạn có chắc chắn muốn xóa danh mục này?');">
                                        <i class="fa fa-trash"></i> Delete
                                    </a>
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