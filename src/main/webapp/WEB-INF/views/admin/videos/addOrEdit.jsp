<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %> 

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Video Form</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
    <div class="container mt-5">
        <div class="card col-md-8 mx-auto">
            <div class="card-header bg-success text-white">
                <h3>Video Information</h3>
            </div>
            <div class="card-body">
                <form:form action="/admin/videos/saveOrUpdate" method="POST" modelAttribute="video">
                    
                    <div class="mb-3">
                        <label>Video ID</label>
                        <form:input path="videoId" cssClass="form-control" readonly="true" />
                    </div>

                    <div class="mb-3">
                        <label>Title (*)</label>
                        <form:input path="title" cssClass="form-control" required="required"/>
                    </div>
                    
                    <div class="mb-3">
                        <label>Poster URL</label>
                        <form:input path="poster" cssClass="form-control" placeholder="https://..."/>
                    </div>
                    
                    <div class="mb-3">
                        <label>Description</label>
                        <form:textarea path="description" cssClass="form-control" rows="3"/>
                    </div>

                    <div class="mb-3">
                        <label>Category</label>
                        <form:select path="category.id" cssClass="form-select">
                            <form:options items="${categories}" itemValue="id" itemLabel="categoryName"/>
                        </form:select>
                    </div>
                    
                    <div class="form-check mb-3">
                        <form:checkbox path="active" cssClass="form-check-input" />
                        <label class="form-check-label">Active</label>
                    </div>

                    <button type="submit" class="btn btn-primary">Save</button>
                    <a href="/admin/videos" class="btn btn-secondary">Cancel</a>
                </form:form>
            </div>
        </div>
    </div>
    <jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>