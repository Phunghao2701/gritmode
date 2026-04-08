<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Giỏ hàng - Gritmode</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .cart-img { width: 80px; height: 100px; object-fit: cover; border-radius: 4px; }
        .btn-black { background: #000; color: #fff; border-radius: 0; text-transform: uppercase; font-weight: bold; }
        .btn-black:hover { background: #ff0000; color: #fff; }
    </style>
</head>
<body class="bg-light">
    <div class="container mt-5">
        <h2 class="fw-bold mb-4">GIỎ HÀNG CỦA BẠN</h2>
        <c:choose>
            <c:when test="${not empty sessionScope.CART.cart}">
                <div class="row">
                    <div class="col-md-8">
                        <table class="table bg-white shadow-sm">
                            <thead>
                                <tr>
                                    <th>Sản phẩm</th>
                                    <th>Giá</th>
                                    <th>Số lượng</th>
                                    <th>Tổng</th>
                                    <th></th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="item" items="${sessionScope.CART.cart.values()}">
                                    <tr>
                                        <td>
                                            <img src="${item.image}" class="cart-img me-2">
                                            <span class="fw-bold">${item.name}</span>
                                        </td>
                                        <td><fmt:formatNumber value="${item.price}" type="number"/>đ</td>
                                        <td>${item.quantity}</td>
                                        <td class="text-danger fw-bold">
                                            <fmt:formatNumber value="${item.price * item.quantity}" type="number"/>đ
                                        </td>
                                        <td><a href="MainController?action=Remove&id=${item.id}" class="text-muted"><i class="fas fa-trash"></i></a></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                    <div class="col-md-4">
                        <div class="card p-4 border-0 shadow-sm">
                            <h5>TỔNG CỘNG</h5>
                            <hr>
                            <h3 class="text-danger fw-bold"><fmt:formatNumber value="${sessionScope.CART.totalMoney}" type="number"/>đ</h3>
                            <a href="Checkout.jsp" class="btn btn-black w-100 py-3 mt-3">TIẾN HÀNH THANH TOÁN</a>
                        </div>
                    </div>
                </div>
            </c:when>
            <c:otherwise>
                <div class="text-center py-5">
                    <p>Giỏ hàng đang trống!</p>
                    <a href="MainController?action=shop" class="btn btn-outline-dark">TIẾP TỤC MUA SẮM</a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>