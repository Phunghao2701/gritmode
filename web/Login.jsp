<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> <%-- DÒNG NÀY LÀ QUAN TRỌNG NHẤT --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Gritmode - Đăng nhập</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    </head>
    <body class="bg-dark d-flex align-items-center" style="height: 100vh;">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-md-4 card p-4 shadow border-0">
                    <h3 class="text-center fw-bold mb-4">ADMIN LOGIN</h3>
                    
                    <form action="MainController" method="POST">
                        <div class="mb-3">
                            <label class="form-label">Tên đăng nhập</label>
                            <input type="text" name="userID" class="form-control" required placeholder="Username">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Mật khẩu</label>
                            <input type="password" name="password" class="form-control" required placeholder="Password">
                        </div>
                        
                        <button type="submit" name="action" value="Login" class="btn btn-danger w-100 fw-bold">ĐĂNG NHẬP</button>

                        <%-- Thẻ c:if này chỉ hoạt động khi có dòng taglib ở trên cùng --%>
                        <c:if test="${not empty requestScope.ERROR}">
                            <div class="alert alert-danger mt-3 text-center py-2" role="alert" style="font-size: 0.85rem;">
                                <i class="fas fa-exclamation-circle me-2"></i> ${requestScope.ERROR}
                            </div>
                        </c:if>

                        <div class="text-center mt-4">
                            <a href="MainController?action=shop" class="text-muted small text-decoration-none">
                                <i class="fas fa-arrow-left me-1"></i> Quay lại Shop
                            </a>
                        </div>
                    </form>
                    
                    <%-- Mình xóa cái dòng p dưới này vì đã có alert ở trên rồi cho đỡ rối nhé --%>
                </div>
            </div>
        </div>
    </body>
</html>