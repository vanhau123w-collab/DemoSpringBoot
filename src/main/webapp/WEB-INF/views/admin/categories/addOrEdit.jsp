<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${category.isEdit ? 'Edit Category' : 'Add New Category'}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
    <div class="container mt-4">
        <form action="<c:url value='/admin/categories/saveOrUpdate' />" method="POST">
            <div class="card">
                <div class="card-header bg-info text-white">
                    <h2>${category.isEdit ? 'Edit Category' : 'Add New Category'}</h2>
                </div>
                
                <div class="card-body">
                    <input type="hidden" name="isEdit" value="${category.isEdit}">
                    
                    <div class="mb-3">
                        <label for="categoryId" class="form-label">Category ID:</label>
                        <input type="text" readonly="readonly" class="form-control" 
                               value="${category.id}" id="categoryId" name="id" 
                               placeholder="Auto Generated ID">
                    </div>

                    <div class="mb-3">
                        <label for="categoryName" class="form-label">Category Name:</label>
                        <input type="text" class="form-control" 
                               value="${category.categoryName}" id="categoryName" name="categoryName" 
                               placeholder="Enter Category Name">
                    </div>
                    
                    <div class="mb-3">
                        <label for="images" class="form-label">Images:</label>
                        <input type="text" class="form-control" 
                               value="${category.images}" id="images" name="images" 
                               placeholder="Image URL">
                    </div>
                </div>
                
                <div class="card-footer text-muted">
                    <a href="<c:url value='/admin/categories/add'/>" class="btn btn-secondary">
                        <i class="fas fa-plus"></i> New
                    </a>
                    <a href="<c:url value='/admin/categories' />" class="btn btn-success">
                        <i class="fas fa-list"></i> List Categories
                    </a>
                    <button class="btn btn-primary" type="submit">
                        <i class="fas fa-save"></i> 
                        <span>${category.isEdit ? 'Update' : 'Save'}</span>
                    </button>
                </div>
            </div>
        </form>
    </div>
    <jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>