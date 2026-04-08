/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controllers;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Cart;
import model.OrderDAO;
import model.ProductDTO;

/**
 *
 * @author LENOVO
 */
@WebServlet(name = "CheckoutController", urlPatterns = {"/CheckoutController"})
public class CheckoutController extends HttpServlet {
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String url = "Thankyou.jsp"; // Chuyển sang trang cảm ơn khi thành công
        try {
            // 1. Lấy thông tin khách hàng từ Form
            String name = request.getParameter("customerName");
            String address = request.getParameter("address");
            String phone = request.getParameter("phone");

            HttpSession session = request.getSession();
            Cart cart = (Cart) session.getAttribute("CART");

            if (cart != null && !cart.getCart().isEmpty()) {
                OrderDAO dao = new OrderDAO();
                // BƯỚC A: Lưu bảng Orders (Cái vỏ) và lấy ID
                int orderID = dao.createOrder(name, address, phone, cart.getTotalMoney());

                if (orderID > 0) {
                    // BƯỚC B: Lặp qua giỏ hàng lưu bảng OrderDetails (Cái ruột)
                    for (ProductDTO item : cart.getCart().values()) {
                        dao.createOrderDetail(orderID, item);
                    }
                    
                    // BƯỚC C: Xóa giỏ hàng sau khi đặt xong
                    session.removeAttribute("CART");
                } else {
                    url = "Checkout.jsp"; // Lỗi thì ở lại trang checkout
                    request.setAttribute("ERROR", "Có lỗi xảy ra, vui lòng thử lại!");
                }
            }
        } catch (Exception e) {
            log("Error at CheckoutController: " + e.toString());
        } finally {
            // Dùng sendRedirect để tránh khách F5 bị đặt đơn trùng
            response.sendRedirect(url);
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
