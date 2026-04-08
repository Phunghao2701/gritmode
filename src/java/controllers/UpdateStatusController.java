/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controllers;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.OrderDAO;
import model.ProductDAO;
import model.ProductDTO;

/**
 *
 * @author LENOVO
 */
@WebServlet(name = "UpdateStatusController", urlPatterns = {"/UpdateStatusController"})
public class UpdateStatusController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String url = "MainController?action=ManageOrders"; // Quay lại trang danh sách sau khi xong
        try {
            // Trong processRequest của UpdateStatusController
            int orderID = Integer.parseInt(request.getParameter("orderID"));
            int status = Integer.parseInt(request.getParameter("status"));

            OrderDAO orderDao = new OrderDAO();
            ProductDAO productDao = new ProductDAO();

// Thực hiện cập nhật trạng thái đơn hàng
            boolean isUpdated = orderDao.updateStatus(orderID, status);

// NẾU TRẠNG THÁI LÀ "ĐÃ GIAO" (STATUS = 2) THÌ MỚI TRỪ KHO
            if (isUpdated && status == 2) {
                List<ProductDTO> items = orderDao.getDetailByOrderID(orderID);
                for (ProductDTO item : items) {
                    productDao.updateProductStock(item.getId(), item.getQuantity());
                }
            }
        } catch (Exception e) {
            log("Error at UpdateStatusController: " + e.toString());
        } finally {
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
