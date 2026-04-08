<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>${DETAIL_PRODUCT.name} - Gritmode</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
        <style>
            .product-main-img {
                width: 100%;
                border-radius: 12px;
                object-fit: cover;
                height: 600px;
            }
            .breadcrumb-item a {
                color: #6c757d;
                text-decoration: none;
            }
            .price-detail {
                color: #ff4500;
                font-size: 2rem;
                font-weight: 800;
            }
            .btn-add-cart {
                background: #1a1a1a;
                color: #fff;
                padding: 15px;
                border-radius: 8px;
                font-weight: bold;
                transition: 0.3s;
            }
            .btn-add-cart:hover {
                background: #333;
                color: #fff;
            }
            .stock-badge {
                font-size: 0.9rem;
                padding: 5px 12px;
                border-radius: 20px;
            }
        </style>
    </head>
    <body class="bg-light">

        <nav class="navbar navbar-expand-lg bg-white sticky-top py-3 shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="MainController?action=Home">GRITMODE</a>
        
        <div class="d-flex align-items-center gap-3">
            <a href="Cart.jsp" class="text-dark position-relative me-3 text-decoration-none">
                <i class="fas fa-shopping-bag fa-lg"></i>
                <c:if test="${not empty sessionScope.CART.cart}">
                    <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger" style="font-size: 0.7rem;">
                        <c:set var="totalItems" value="0"/>
                        <c:forEach var="item" items="${sessionScope.CART.cart.values()}">
                            <c:set var="totalItems" value="${totalItems + item.quantity}"/>
                        </c:forEach>
                        ${totalItems}
                    </span>
                </c:if>
                <c:if test="${empty sessionScope.CART.cart}">
                    <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-secondary" style="font-size: 0.7rem;">0</span>
                </c:if>
            </a>

            <a href="MainController?action=shop" class="btn btn-outline-dark btn-sm fw-bold text-uppercase">
                <i class="fas fa-arrow-left me-1"></i> Quay lại Shop
            </a>
        </div>
    </div>
</nav>

        <div class="container mt-5 pb-5">
            <nav aria-label="breadcrumb" class="mb-4">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="MainController?action=Home">Trang chủ</a></li>
                    <li class="breadcrumb-item"><a href="MainController?action=shop">Shop</a></li>
                    <li class="breadcrumb-item active">${DETAIL_PRODUCT.name}</li>
                </ol>
            </nav>

            <div class="row g-5">
                <div class="col-md-6">
                    <div class="bg-white p-2 rounded shadow-sm">
                        <img src="${DETAIL_PRODUCT.image}" class="product-main-img" alt="${DETAIL_PRODUCT.name}">
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="ps-lg-4">
                        <h1 class="fw-bold text-uppercase mb-3">${DETAIL_PRODUCT.name}</h1>

                        <div class="mb-3">
                            <c:choose>
                                <c:when test="${DETAIL_PRODUCT.stock > 0}">
                                    <span class="badge bg-success-subtle text-success stock-badge">Còn hàng (${DETAIL_PRODUCT.stock})</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge bg-danger-subtle text-danger stock-badge">Hết hàng</span>
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <div class="price-detail mb-4">
                            <fmt:formatNumber value="${DETAIL_PRODUCT.price}" type="number"/>đ
                        </div>

                        <hr>

                        <div class="my-4">
                            <h5 class="fw-bold">Mô tả sản phẩm:</h5>
                            <p class="text-muted" style="line-height: 1.8;">
                                ${not empty DETAIL_PRODUCT.description ? DETAIL_PRODUCT.description : "Chưa có mô tả chi tiết cho sản phẩm này."}
                            </p>
                        </div>

                        <form action="MainController" method="POST" class="mt-5">
                            <input type="hidden" name="id" value="${DETAIL_PRODUCT.id}">

                            <div class="row g-3">
                                <div class="col-3">
                                    <input type="number" name="quantity" class="form-control form-control-lg text-center" value="1" min="1" max="${DETAIL_PRODUCT.stock}">
                                </div>
                                <div class="col-9">
                                    <c:if test="${DETAIL_PRODUCT.stock > 0}">
                                        <button type="submit" name="action" value="AddToCart" class="btn btn-add-cart w-100 text-uppercase">
                                            <i class="fas fa-cart-plus me-2"></i> Thêm vào giỏ hàng
                                        </button>
                                    </c:if>
                                    <c:if test="${DETAIL_PRODUCT.stock <= 0}">
                                        <button type="button" class="btn btn-secondary w-100 py-3 text-uppercase" disabled>
                                            Hết hàng
                                        </button>
                                    </c:if>
                                </div>
                            </div>
                        </form>
                        <c:if test="${param.message == 'added'}">
                            <div class="alert alert-success mt-2">Đã thêm vào giỏ hàng thành công!</div>
                        </c:if>

                        <div class="mt-4 p-3 bg-white border rounded">
                            <small class="text-muted d-block mb-1"><i class="fas fa-truck me-2"></i> Giao hàng toàn quốc (2-4 ngày)</small>
                            <small class="text-muted"><i class="fas fa-undo me-2"></i> Đổi trả dễ dàng trong 7 ngày</small>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>