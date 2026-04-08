<%@page contentType="text/html" pageEncoding="UTF-8"%>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

<style>
    /* Footer chính */
    .main-footer {
        background-color: #f8f9fa;
        border-top: 1px solid #dee2e6;
        padding: 50px 0 20px 0;
        margin-top: 50px;
    }
    .footer-title {
        font-weight: bold;
        text-transform: uppercase;
        margin-bottom: 20px;
        font-size: 16px;
    }
    .footer-link {
        color: #6c757d;
        text-decoration: none;
        display: block;
        margin-bottom: 10px;
        transition: 0.3s;
    }
    .footer-link:hover {
        color: #000;
        padding-left: 5px;
    }

    /* Nút liên hệ nổi ở góc màn hình */
    .contact-fixed {
        position: fixed;
        bottom: 20px;
        right: 20px;
        z-index: 9999;
        display: flex;
        flex-direction: column;
        gap: 12px;
    }
    .btn-contact {
        width: 45px;
        height: 45px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        color: white !important;
        text-decoration: none;
        box-shadow: 0 4px 10px rgba(0,0,0,0.15);
        transition: 0.3s;
    }
    .btn-contact:hover {
        transform: scale(1.1);
    }
    .bg-messenger {
        background-color: #0084ff;
    }
    .bg-zalo {
        background-color: #0068ff;
        font-weight: bold;
        font-size: 11px;
    }
    .bg-hotline {
        background-color: #ff0000;
        animation: pulse-red 2s infinite;
    }

    @keyframes pulse-red {
        0% {
            transform: scale(0.95);
            box-shadow: 0 0 0 0 rgba(255, 0, 0, 0.7);
        }
        70% {
            transform: scale(1);
            box-shadow: 0 0 0 10px rgba(255, 0, 0, 0);
        }
        100% {
            transform: scale(0.95);
            box-shadow: 0 0 0 0 rgba(255, 0, 0, 0);
        }
    }
</style>

<footer class="main-footer">
    <div class="container">
        <div class="row">
            <div class="col-md-4 mb-4">
                <h5 class="footer-title">Gritmode Streetwear</h5>
                <p class="text-muted">Định hình phong cách cá nhân qua những thiết kế độc bản. Gritmode - Không chỉ là quần áo, đó là thái độ sống.</p>
                <div class="mt-3">
                    <a href="#" class="me-3 text-dark"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" class="me-3 text-dark"><i class="fab fa-instagram"></i></a>
                    <a href="#" class="text-dark"><i class="fab fa-tiktok"></i></a>
                </div>
            </div>

            <div class="col-md-4 mb-4 text-center">
                <h5 class="footer-title">Hỗ trợ</h5>
                <a href="#" class="footer-link">Hướng dẫn chọn size</a>
                <a href="#" class="footer-link">Chính sách đổi trả</a>
                <a href="#" class="footer-link">Tra cứu đơn hàng</a>
            </div>

            <div class="col-md-4 mb-4">
                <h5 class="footer-title">Liên hệ</h5>
                <p class="text-muted"><i class="fas fa-map-marker-alt me-2"></i> Quận 9, TP. Hồ Chí Minh</p>
                <p class="text-muted"><i class="fas fa-phone-alt me-2"></i> 0901.695.086</p>
                <p class="text-muted"><i class="fas fa-envelope me-2"></i> contact@gritmode.com</p>
            </div>
        </div>
        <hr> 
    </div>
    <div class="bg-dark text-white text-center py-4">
            <small> © 2026 GRITMODE LOCAL BRAND</small>
        </div>
</footer>

<div class="contact-fixed">
    <a href="https://m.me/phung.hao.66055" target="_blank" class="btn-contact bg-messenger" title="Messenger">
        <i class="fab fa-facebook-messenger"></i>
    </a>
    <a href="https://zalo.me/0901695086" target="_blank" class="btn-contact bg-zalo" title="Zalo">
        Zalo
    </a>
    <a href="tel:0901695086" class="btn-contact bg-hotline" title="Gọi hotline">
        <i class="fas fa-phone-alt"></i>
    </a>
</div>