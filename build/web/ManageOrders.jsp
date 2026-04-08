<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Gritmode - Quản lý đơn hàng</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body class="bg-light">
        <nav class="navbar navbar-dark bg-black mb-4">
            <div class="container">
                <span class="navbar-brand fw-bold">GRITMODE ADMIN - ORDERS</span>
                <a href="MainController?action=Admin" class="btn btn-outline-light btn-sm">Quản lý kho</a>
            </div>
        </nav>

        <div class="container">
            <h3 class="fw-bold mb-4 text-uppercase">Danh sách đơn hàng mới</h3>

            <div class="card border-0 shadow-sm">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-dark">
                            <tr>
                                <th>Mã ĐH</th>
                                <th>Khách hàng</th>
                                <th>Ngày đặt</th>
                                <th>Tổng tiền</th>
                                <th>Trạng thái</th>
                                <th>Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="o" items="${LIST_ORDERS}">
                                <tr>
                                    <td class="fw-bold">#${o.id}</td>
                                    <td>
                                        <div>${o.name}</div>
                                        <small class="text-muted">${o.phone}</small>
                                    </td>
                                    <td>${o.date}</td>
                                    <td class="text-danger fw-bold">
                                        <fmt:formatNumber value="${o.total}" type="number"/>đ
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${o.status == 1}"><span class="badge bg-warning text-dark">Chờ xử lý</span></c:when>
                                            <c:when test="${o.status == 2}"><span class="badge bg-success">Đã giao</span></c:when>
                                            <c:otherwise><span class="badge bg-danger">Đã hủy</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <a href="MainController?action=OrderDetail&id=${o.id}" class="btn btn-sm btn-dark"> Chi tiết
                                            <i class="fas fa-eye"></i>
                                        </a>

                                        <c:if test="${o.status == 1}">
                                            <a href="MainController?action=UpdateStatus&orderID=${o.id}&status=2" 
                                               class="btn btn-sm btn-success" onclick="return confirm('Xác nhận đã giao đơn hàng này?')">
                                                <i class="fas fa-check"></i> Giao
                                            </a>
                                            <a href="MainController?action=UpdateStatus&orderID=${o.id}&status=0" 
                                               class="btn btn-sm btn-danger" onclick="return confirm('Bạn có chắc muốn hủy đơn này?')">
                                                <i class="fas fa-times"></i> Hủy
                                            </a>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </body>
</html>