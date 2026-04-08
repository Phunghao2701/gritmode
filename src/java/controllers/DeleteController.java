package controllers;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.ProductDAO;

@WebServlet(name = "DeleteController", urlPatterns = {"/DeleteController"})
public class DeleteController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String url = "MainController?action=Admin"; // Xóa xong mặc định về trang quản lý
        try {
            // 1. Lấy ID của áo cần xóa từ link (ví dụ: ?id=5)
            int id = Integer.parseInt(request.getParameter("id"));
            
            // 2. Gọi DAO thực thi lệnh "thanh trừng"
            ProductDAO dao = new ProductDAO();
            boolean check = dao.deleteProduct(id);
            
            if (check) {
                log("Xóa thành công sản phẩm ID: " + id);
            }
        } catch (Exception e) {
            log("Error at DeleteController: " + e.toString());
        } finally {
            // Dùng sendRedirect để trình duyệt tải lại danh sách mới sạch sẽ
            response.sendRedirect(url);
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