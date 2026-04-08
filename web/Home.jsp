<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!doctype html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title>Gritmode - Định Nghĩa Phong Cách | Home</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />

        <style>
            :root {
                --gritmode-orange: #ff4500;
                --gritmode-black: #1a1a1a;
                --gritmode-white: #ffffff;
            }
            body {
                font-family: "Segoe UI", sans-serif;
                color: var(--gritmode-black);
            }

            .navbar {
                background-color: var(--gritmode-white);
                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
                transition: all 0.3s ease;
            }
            .navbar-brand {
                font-weight: 800;
                font-size: 1.5rem;
                color: var(--gritmode-black) !important;
            }
            .nav-link {
                color: var(--gritmode-black) !important;
                font-weight: 600;
                margin: 0 10px;
            }
            .nav-link:hover, .nav-link.active {
                color: var(--gritmode-orange) !important;
            }

            .hero-section {
                background: linear-gradient(rgba(0, 0, 0, 0.3), rgba(0, 0, 0, 0.5)),
                    url("https://images.unsplash.com/photo-1523381235312-3a1647fa9918?auto=format&fit=crop&w=1950&q=80");
                background-size: cover;
                background-position: center;
                background-attachment: fixed;
                height: 100vh;
                display: flex;
                align-items: center;
                color: var(--gritmode-white);
                margin-top: -76px;
            }
            .hero-content h1 {
                font-size: 4.5rem;
                font-weight: 800;
            }
            .btn-gritmode {
                background-color: var(--gritmode-orange);
                color: #fff;
                border-radius: 50px;
                padding: 12px 30px;
                border: none;
                font-weight: 700;
                transition: 0.3s;
                text-decoration: none;
                display: inline-block;
            }
            .btn-gritmode:hover {
                transform: translateY(-3px);
                box-shadow: 0 5px 15px rgba(255, 69, 0, 0.3);
                color: #fff;
            }
        </style>
    </head>
    <body>
        <nav class="navbar navbar-expand-lg fixed-top py-3">
            <div class="container">
                <a class="navbar-brand" href="MainController?action=Home">GRITMODE</a>

                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav mx-auto">
                        <li class="nav-item"><a class="nav-link active" href="MainController?action=Home">HOME</a></li>
                        <li class="nav-item"><a class="nav-link" href="MainController?action=Shop">SHOP</a></li>
                        <li class="nav-item"><a class="nav-link" href="About.jsp">ABOUT</a></li>
                        <li class="nav-item"><a class="nav-link" href="Contact.jsp">CONTACT</a></li>
                    </ul>

                    <div class="nav-icons d-flex align-items-center">
                        <a href="#" class="text-dark me-3"><i class="fas fa-search"></i></a>
                        <a href="Login.jsp" class="text-dark me-3"><i class="fas fa-user"></i></a>
                        <a href="Cart.jsp" class="text-dark position-relative">
                            <i class="fas fa-shopping-bag"></i>
                            <span id="cart-count" class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">0</span>
                        </a>
                    </div>
                </div>
            </div>
        </nav>

        <div class="hero-section">
            <div class="container text-center text-lg-start">
                <div class="row">
                    <div class="col-lg-8 hero-content">
                        <p class="text-uppercase tracking-wider">Mùa Hè Này, Bùng Nổ Phong Cách</p>
                        <h1>GRITMODE<br />Nâng Tầm Tự Tin</h1>
                        <p>Khám phá bộ sưu tập áo thun Local Brand chất lượng nhất.</p>
                        <div class="d-flex gap-3 justify-content-center justify-content-lg-start">
                            <a href="MainController?action=Shop" class="btn btn-gritmode text-uppercase">MUA NGAY</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <footer class="bg-dark text-white text-center py-4">
            <small> © 2026 GRITMODE LOCAL BRAND</small>
        </footer>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script src="main.js"></script>
        <script>
            window.addEventListener("scroll", function () {
                const navbar = document.querySelector(".navbar");
                if (window.scrollY > 50) {
                    navbar.classList.add("bg-dark", "navbar-dark");
                    navbar.style.padding = "10px 0";
                } else {
                    navbar.classList.remove("bg-dark", "navbar-dark");
                    navbar.style.padding = "20px 0";
                }
            });
        </script>
    </body>
</html>