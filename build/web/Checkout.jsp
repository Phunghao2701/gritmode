<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gritmode - Thanh Toán</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        :root { --gritmode-red: #ff0000; }
        .checkout-card { border: none; border-radius: 0; box-shadow: 0 10px 30px rgba(0,0,0,0.05); }
        .form-control { border-radius: 0; padding: 12px; border: 1px solid #eee; }
        .form-control:focus { border-color: #000; box-shadow: none; }
        .qr-box { border: 2px dashed #000; padding: 15px; background: #fff; }
        .btn-confirm { background: #000; color: #fff; border-radius: 0; font-weight: bold; letter-spacing: 1px; }
        .btn-confirm:hover { background: var(--gritmode-red); color: #fff; }
    </style>
</head>
<body class="bg-light">

<div class="container py-5">
    <div class="text-center mb-5">
        <h2 class="fw-bold text-uppercase" style="letter-spacing: 2px;">Checkout</h2>
        <div class="mx-auto" style="width: 50px; height: 3px; background: #000;"></div>
    </div>

    <form action="MainController" method="POST">
        <div class="row g-4">
            <div class="col-lg-7">
                <div class="card checkout-card p-4">
                    <h5 class="fw-bold mb-4 text-uppercase"><i class="fas fa-truck me-2"></i> Thông tin giao hàng</h5>
                    <div class="row g-3">
                        <div class="col-12">
                            <label class="small fw-bold">HỌ VÀ TÊN</label>
                            <input type="text" name="customerName" class="form-control" placeholder="Nhập tên của bạn" required>
                        </div>
                        <div class="col-md-6">
                            <label class="small fw-bold">SỐ ĐIỆN THOẠI</label>
                            <input type="text" name="phone" class="form-control" placeholder="090..." required>
                        </div>
                        <div class="col-md-6">
                            <label class="small fw-bold">EMAIL (TÙY CHỌN)</label>
                            <input type="email" name="email" class="form-control" placeholder="name@example.com">
                        </div>
                        <div class="col-12">
                            <label class="small fw-bold">ĐỊA CHỈ NHẬN HÀNG</label>
                            <textarea name="address" class="form-control" rows="3" placeholder="Số nhà, tên đường, phường/xã..." required></textarea>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-lg-5">
                <div class="card checkout-card p-4 bg-white">
                    <h5 class="fw-bold mb-4 text-uppercase">Tóm tắt đơn hàng</h5>
                    
                    <div class="mb-4">
                        <c:forEach var="item" items="${sessionScope.CART.cart.values()}">
                            <div class="d-flex justify-content-between mb-2">
                                <span class="text-muted small">${item.name} x ${item.quantity}</span>
                                <span class="fw-bold small"><fmt:formatNumber value="${item.price * item.quantity}" type="number"/>đ</span>
                            </div>
                        </c:forEach>
                        <hr>
                        <div class="d-flex justify-content-between mb-2 h5 fw-bold">
                            <span>TỔNG CỘNG:</span>
                            <span class="text-danger"><fmt:formatNumber value="${sessionScope.CART.totalMoney}" type="number"/>đ</span>
                        </div>
                    </div>

                    <div class="qr-box text-center mb-4">
                        <p class="small fw-bold mb-2">QUÉT MÃ ĐỂ THANH TOÁN</p>
                        <c:set var="bank" value="MB"/>
                        <c:set var="stk" value="966682701"/>
                        <c:set var="amount" value="${sessionScope.CART.totalMoney}"/>
                        <c:set var="info" value="GRITMODE_ORDER"/>
                        
                        <img src="https://img.vietqr.io/image/${bank}-${stk}-compact.png?amount=${amount}&addInfo=${info}" 
                             class="img-fluid mb-2" style="max-width: 200px;" alt="QR Code">
                        
                        <div class="small mt-2">
                            <div>STK: <b>${stk}</b> - MB Bank</div>
                            <div>Nội dung: <b>${info}</b></div>
                        </div>
                    </div>

                    <button type="submit" name="action" value="ConfirmCheckout" class="btn btn-confirm w-100 py-3 text-uppercase">
                        Xác nhận đặt hàng
                    </button>
                    
                    <div class="text-center mt-3">
                        <a href="viewCart.jsp" class="text-muted small text-decoration-none"><i class="fas fa-chevron-left me-1"></i> Sửa lại giỏ hàng</a>
                    </div>
                </div>
            </div>
        </div>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>