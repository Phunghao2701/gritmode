<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Chi tiết đơn hàng #${param.id}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .product-img { width: 60px; height: 75px; object-fit: cover; border-radius: 4px; }
    </style>
</head>
<body class="bg-light">
    <div class="container py-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3 class="fw-bold text-uppercase">Chi tiết đơn hàng #${param.id}</h3>
            <a href="MainController?action=ManageOrders" class="btn btn-outline-dark">Quay lại danh sách</a>
        </div>

        <div class="card border-0 shadow-sm p-4">
            <table class="table align-middle">
                <thead class="table-light">
                    <tr>
                        <th>Ảnh</th>
                        <th>Sản phẩm</th>
                        <th>Đơn giá</th>
                        <th>Số lượng</th>
                        <th>Thành tiền</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="item" items="${DETAIL_LIST}">
                        <tr>
                            <td><img src="${item.image}" class="product-img"></td>
                            <td class="fw-bold text-uppercase">${item.name}</td>
                            <td><fmt:formatNumber value="${item.price}" type="number"/>đ</td>
                            <td>${item.quantity}</td>
                            <td class="text-danger fw-bold">
                                <fmt:formatNumber value="${item.price * item.quantity}" type="number"/>đ
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>