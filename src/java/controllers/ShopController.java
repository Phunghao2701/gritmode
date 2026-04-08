package controllers;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.ProductDAO;
import model.ProductDTO;



@WebServlet(name = "ShopController", urlPatterns = {"/ShopController"})
public class ShopController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try {
            // 1. Gọi DAO lấy danh sách
            ProductDAO dao = new ProductDAO();
            List<ProductDTO> list = dao.getAllProducts();
            
            // 2. Đẩy list vào request attribute
            request.setAttribute("LIST_PRODUCTS", list);
            
        } catch (Exception e) {
            log("Error at ShopController: " + e.toString());
        } finally {
            // 3. Chuyển sang trang Shop.jsp để hiển thị
            request.getRequestDispatcher("Shop.jsp").forward(request, response);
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