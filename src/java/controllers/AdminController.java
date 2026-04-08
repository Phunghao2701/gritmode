package controllers;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.ProductDAO;
import model.ProductDTO;
import model.UserDTO;

@WebServlet(name = "AdminController", urlPatterns = {"/AdminController"})
public class AdminController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        // ĐOẠN BẢO VỆ NẰM Ở ĐÂY NÈ HÀO:
        HttpSession session = request.getSession();
        UserDTO loginUser = (UserDTO) session.getAttribute("LOGIN_USER");

        if (loginUser == null || !"AD".equals(loginUser.getRoleID())) {
            response.sendRedirect("login.jsp");
            return; // Dừng luôn, không cho chạy xuống code lấy list sản phẩm bên dưới
        }
        String url = "Admin.jsp"; // Chuyển đến file giao diện admin
        try {
            // 1. Gọi DAO lấy danh sách sản phẩm từ SQL Server
            ProductDAO dao = new ProductDAO();
            List<ProductDTO> list = dao.getAllProducts();

            // 2. Đẩy list vào request attribute để admin.jsp có thể đọc
            request.setAttribute("LIST_PRODUCTS", list);

        } catch (Exception e) {
            log("Error at AdminController: " + e.toString());
        } finally {
            request.getRequestDispatcher(url).forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}
