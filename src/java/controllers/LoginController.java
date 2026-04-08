package controllers;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.UserDAO;
import model.UserDTO;

@WebServlet(name = "LoginController", urlPatterns = {"/LoginController"})
public class LoginController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String url = "Login.jsp"; // Mặc định nếu thất bại thì quay lại trang login
        try {
            // 1. Lấy thông tin từ form login.jsp
            String userID = request.getParameter("userID");
            String password = request.getParameter("password");

            // 2. Gọi DAO để kiểm tra trong SQL Server
            UserDAO dao = new UserDAO();
            UserDTO loginUser = dao.checkLogin(userID, password);

            
            if (loginUser != null) {
                // 3. Nếu đúng tài khoản, kiểm tra xem có phải Admin (AD) không
                if ("AD".equals(loginUser.getRoleID())) {
                    HttpSession session = request.getSession();
                    session.setAttribute("LOGIN_USER", loginUser); 
                    url = "MainController?action=Admin"; 
                } else {
                    // Thông báo khi đúng pass nhưng không phải Admin
                    request.setAttribute("ERROR", "Access denied: You do not have Admin rights!");
                }
            } else {
                // Thông báo khi sai tài khoản hoặc mật khẩu
                request.setAttribute("ERROR", "Invalid username or password!");
            }
        } catch (Exception e) {
            log("Error at LoginController: " + e.toString());
        } finally {
            // Dùng forward để truyền được thông báo lỗi (ERROR) về lại trang login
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