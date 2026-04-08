<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!doctype html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Gritmode Shop - Bộ Sưu Tập Áo Thun</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
      :root {
        --gritmode-orange: #ff4500;
        --gritmode-black: #1a1a1a;
        --gritmode-light: #f8f9fa;
      }
      .navbar { background-color: #fff; box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1); }
      .nav-link:hover { color: var(--gritmode-orange) !important; }
      .category-list .list-group-item { border: none; padding: 10px 0; font-weight: 500; transition: all 0.3s; cursor: pointer; }
      .category-list .list-group-item:hover { color: var(--gritmode-orange); padding-left: 10px; }
      .product-card { border: none; transition: all 0.3s ease; margin-bottom: 30px; position: relative; }
      .product-img-container { overflow: hidden; position: relative; background-color: #f0f0f0; border-radius: 8px; }
      .product-card img { transition: transform 0.5s ease; width: 100%; height: 350px; object-fit: cover; }
      .product-card:hover img { transform: scale(1.1); }
      .quick-view { position: absolute; bottom: -50px; left: 0; right: 0; background: var(--gritmode-black); color: #fff; text-align: center; padding: 10px; transition: bottom 0.3s ease; text-decoration: none; font-weight: bold; }
      .product-card:hover .quick-view { bottom: 0; }
      .product-title { font-weight: 700; font-size: 1.1rem; margin-top: 15px; color: var(--gritmode-black); text-decoration: none; display: block; }
      .product-price { color: var(--gritmode-orange); font-weight: 800; font-size: 1.2rem; }
      .out-of-stock { filter: grayscale(100%); opacity: 0.6; }
    </style>
  </head>
  <body class="bg-light">
    <nav class="navbar navbar-expand-lg sticky-top py-3">
      <div class="container">
        <a class="navbar-brand fw-bold" href="MainController?action=Home">GRITMODE</a>
        <div class="collapse navbar-collapse" id="navbarNav">
          <ul class="navbar-nav mx-auto">
            <li class="nav-item"><a class="nav-link" href="MainController?action=Home">HOME</a></li>
            <li class="nav-item"><a class="nav-link active text-danger" href="MainController?action=shop">SHOP</a></li>
            <li class="nav-item"><a class="nav-link" href="#">ABOUT</a></li>
            <li class="nav-item"><a class="nav-link" href="#">CONTACT</a></li>
          </ul>
          <div class="d-flex gap-3">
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
          </div>
        </div>
      </div>
    </nav>

    <header class="bg-white border-bottom py-5 mb-5">
      <div class="container text-center">
        <h1 class="display-4 fw-bold">SHOP ALL</h1>
      </div>
    </header>

    <div class="container pb-5">
      <div class="row">
        <aside class="col-lg-3 d-none d-lg-block">
          <h5 class="fw-bold mb-4">DANH MỤC</h5>
          <div class="list-group category-list bg-transparent">
            <a class="list-group-item list-group-item-action">Tất cả sản phẩm</a>
            <a class="list-group-item list-group-item-action">Áo thun Oversize</a>
          </div>
        </aside>

        <main class="col-lg-9">
          <div id="product-list" class="row">
            <c:choose>
              <c:when test="${not empty LIST_PRODUCTS}">
                <c:forEach var="p" items="${LIST_PRODUCTS}">
                  <div class="col-md-4 col-sm-6 mb-4">
                    <div class="product-card">
                      <div class="product-img-container">
                        <img src="${p.image}" alt="${p.name}" class="${p.stock <= 0 ? 'out-of-stock' : ''}">
                        
                        <c:if test="${p.stock > 0}">
                          <a href="MainController?action=Detail&id=${p.id}" class="quick-view">XEM CHI TIẾT</a>
                        </c:if>
                        <c:if test="${p.stock <= 0}">
                          <div class="quick-view bg-secondary">HẾT HÀNG</div>
                        </c:if>
                      </div>
                      <a href="#" class="product-title text-uppercase">${p.name}</a>
                      <span class="product-price">
                        <fmt:formatNumber value="${p.price}" type="number"/>đ
                      </span>
                      <div class="mt-1">
                        <small class="text-muted">Kho: ${p.stock}</small>
                      </div>
                    </div>
                  </div>
                </c:forEach>
              </c:when>
              <c:otherwise>
                <p class="text-center">Hiện chưa có sản phẩm nào trong kho.</p>
              </c:otherwise>
            </c:choose>
          </div>
        </main>
      </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <jsp:include page="Footer.jsp"></jsp:include>
  </body>
</html>