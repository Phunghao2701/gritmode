<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Gritmode - Chỉnh sửa sản phẩm</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6 card shadow-sm p-4">
                <h3 class="fw-bold mb-4 text-center">CHỈNH SỬA SẢN PHẨM #${param.id}</h3>
                
                <form action="MainController" method="POST">
                    <input type="hidden" name="id" value="${param.id}">
                    
                    <div class="mb-3">
                        <label class="form-label">Tên áo</label>
                        <input type="text" name="name" class="form-control" value="${param.name}" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Giá (VNĐ)</label>
                        <input type="number" name="price" class="form-control" value="${param.price}" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Link ảnh</label>
                        <input type="text" name="image" class="form-control" value="${param.image}" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Số lượng kho</label>
                        <input type="number" name="stock" class="form-control" value="${param.stock}" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Mô tả</label>
                        <textarea name="description" class="form-control" rows="3">${param.description}</textarea>
                    </div>
                    
                    <button type="submit" name="action" value="Update" class="btn btn-success w-100">LƯU THAY ĐỔI</button>
                    <a href="MainController?action=Admin" class="btn btn-link w-100 mt-2 text-dark">Hủy bỏ</a>
                </form>
            </div>
        </div>
    </div>
</body>
</html>