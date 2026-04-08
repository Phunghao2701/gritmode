package controllers;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.ProductDAO;
import model.ProductDTO;

@WebServlet(name = "CreateController", urlPatterns = {"/CreateController"})
public class CreateController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8"); // Đảm bảo tên áo có dấu không bị lỗi
        
        String url = "Add.jsp"; // Mặc định nếu lỗi thì ở lại trang add
        try {
            // 1. Lấy dữ liệu từ Form của add.jsp
            String name = request.getParameter("name");
            double price = Double.parseDouble(request.getParameter("price"));
            String image = request.getParameter("image");
            String description = request.getParameter("description");
            int stock = Integer.parseInt(request.getParameter("stock"));

            // 2. Đóng gói vào DTO (ID để đại là 0 vì SQL tự tăng)
            ProductDTO product = new ProductDTO(0, name, price, image, description, stock);
            
            // 3. Gọi DAO để Insert
            ProductDAO dao = new ProductDAO();
            boolean check = dao.insertProduct(product);
            String finalImage = dao.convertDriveLink(image);
            
            if (check) {
                // Thêm thành công thì quay về trang Admin để xem danh sách mới
                url = "MainController?action=Admin"; 
            }
        } catch (Exception e) {
            log("Error at CreateController: " + e.toString());
        } finally {
            // Dùng sendRedirect nếu muốn tránh việc nhấn F5 bị thêm trùng dữ liệu
            // Hoặc dùng forward nếu muốn truyền thông báo lỗi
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