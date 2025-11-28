<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Video Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
    <div class="container mt-4">
        <div class="card">
            <div class="card-header bg-primary text-white">
                <div class="row align-items-center">
                    <div class="col-md-6">
                        <h3 class="mb-0">Video Management</h3>
                    </div>
                    <div class="col-md-6 text-end">
                        <a href="<c:url value='/admin/videos/add'/>" class="btn btn-warning">
                            <i class="fas fa-plus"></i> Add New Video
                        </a>
                    </div>
                </div>
            </div>

            <div class="card-body">
                <c:if test="${not empty message}">
                    <div class="alert alert-success">
                        ${message}
                    </div>
                </c:if>

                <table class="table table-striped table-hover table-bordered align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>Poster</th>
                            <th>Title</th>
                            <th>Views</th>
                            <th>Category</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${videos}" var="video">
                            <tr>
                                <td class="text-center" style="width: 100px;">
                                    <c:if test="${not empty video.poster}">
                                        <img src="${video.poster}" width="80" class="img-thumbnail">
                                    </c:if>
                                    <c:if test="${empty video.poster}">
                                        <i class="fas fa-film fa-2x text-muted"></i>
                                    </c:if>
                                </td>
                                
                                <td>
                                    <strong>${video.title}</strong><br>
                                    <small class="text-muted">ID: ${video.videoId}</small>
                                </td>

                                <td>${video.views}</td>

                                <td>
                                    <span class="badge bg-info text-dark">
                                        ${video.category.categoryName}
                                    </span>
                                </td>

                                <td>
                                    <c:if test="${video.active}">
                                        <span class="badge bg-success">Active</span>
                                    </c:if>
                                    <c:if test="${!video.active}">
                                        <span class="badge bg-secondary">Inactive</span>
                                    </c:if>
                                </td>

                                <td style="width: 180px;">
                                    <a href="<c:url value='/admin/videos/edit/${video.videoId}'/>" class="btn btn-outline-primary btn-sm">
                                        <i class="fas fa-edit"></i> Edit
                                    </a>
                                    
                                    <a href="<c:url value='/admin/videos/delete/${video.videoId}'/>" 
                                       class="btn btn-outline-danger btn-sm"
                                       onclick="return confirm('Bạn có chắc muốn xóa video này?');">
                                        <i class="fas fa-trash"></i> Delete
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