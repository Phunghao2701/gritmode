<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Gritmode - Quản Trị Hệ Thống</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
        <style>
            .product-img-admin {
                width: 60px;
                height: 60px;
                object-fit: cover;
                border-radius: 5px;
            }
            .table-container {
                background: white;
                border-radius: 15px;
                padding: 20px;
                box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            }
        </style>
    </head>
    <body class="bg-light">

        <div class="container py-5">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h2 class="fw-bold text-uppercase">Quản Lý Sản Phẩm</h2>
                    <p class="text-muted">Chào mừng Admin, hôm nay kho hàng thế nào?</p>
                </div>
                <div class="d-flex gap-2">
                    <a href="MainController?action=Home" class="btn btn-outline-dark shadow-sm">
                        <i class="fas fa-home"></i> Xem Shop
                    </a>
                    <a href="MainController?action=ManageOrders" class="btn btn-warning fw-bold">
                        <i class="fas fa-clipboard-list me-1"></i> Xem Đơn Hàng
                    </a>
                    <a href="Add.jsp" class="btn btn-primary shadow-sm">
                        <i class="fas fa-plus"></i> Thêm Áo Mới
                    </a>
                </div>
            </div>

            <div class="table-container">
                <table class="table table-hover align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th class="text-center">ID</th>
                            <th>Ảnh</th>
                            <th>Tên Sản Phẩm</th>
                            <th>Giá Bán</th>
                            <th class="text-center">Kho (Stock)</th>
                            <th class="text-center">Thao Tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="p" items="${requestScope.LIST_PRODUCTS}">
                            <tr>
                                <td class="text-center fw-bold text-muted">#${p.id}</td>
                                <td><img src="${p.image}" class="product-img-admin border"></td>
                                <td>
                                    <div class="fw-bold">${p.name}</div>
                                    <small class="text-muted text-truncate d-inline-block" style="max-width: 200px;">
                                        ${p.description}
                                    </small>
                                </td>
                                <td class="text-danger fw-bold">
                                    <fmt:formatNumber value="${p.price}" type="number"/>đ
                                </td>
                                <td class="text-center">
                                    <c:choose>
                                        <c:when test="${p.stock <= 0}">
                                            <span class="badge bg-danger">Hết hàng</span>
                                        </c:when>
                                        <c:when test="${p.stock < 10}">
                                            <span class="badge bg-warning text-dark">Sắp hết (${p.stock})</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-success">${p.stock}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="text-center">
                                    <div class="btn-group shadow-sm">
                                        <a href="Edit.jsp?id=${p.id}&name=${p.name}&price=${p.price}&image=${p.image}&stock=${p.stock}&description=${p.description}" 
                                           class="btn btn-warning btn-sm">
                                            Edit
                                        </a>
                                        <a href="MainController?action=Delete&id=${p.id}" 
                                           class="btn btn-outline-danger btn-sm"
                                           onclick="return confirm('Hào chắc chắn muốn xóa mẫu áo này chứ?')">
                                            <i class="fas fa-trash"></i>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>

                <c:if test="${empty LIST_PRODUCTS}">
                    <div class="text-center py-5">
                        <img src="https://cdn-icons-png.flaticon.com/512/4076/4076432.png" width="100" class="mb-3 opacity-50">
                        <p class="text-muted">Kho trống trơn, hãy thêm sản phẩm đầu tiên nhé!</p>
                    </div>
                </c:if>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>