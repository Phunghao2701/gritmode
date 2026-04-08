<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Thêm sản phẩm mới - Gritmode</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6 card shadow p-4">
                <h2 class="text-center mb-4">THÊM ÁO MỚI</h2>
                <form action="MainController" method="POST">
                    <div class="mb-3">
                        <label class="form-label">Tên sản phẩm</label>
                        <input type="text" name="name" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Giá tiền (VNĐ)</label>
                        <input type="number" name="price" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Link ảnh (Drive/FB)</label>
                        <input type="text" name="image" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Mô tả</label>
                        <textarea name="description" class="form-control" rows="3"></textarea>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Số lượng nhập kho</label>
                        <input type="number" name="stock" class="form-control" value="0">
                    </div>
                    
                    <button type="submit" name="action" value="Create" class="btn btn-primary w-100">XÁC NHẬN THÊM</button>
                    <a href="MainController?action=Admin" class="btn btn-link w-100 mt-2">Quay lại quản lý</a>
                </form>
            </div>
        </div>
    </div>
</body>
</html>