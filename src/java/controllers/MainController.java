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

/**
 *
 * @author LENOVO
 */
@WebServlet(name = "MainController", urlPatterns = {"/MainController"})
public class MainController extends HttpServlet {

    private static final String HOME = "Home.jsp";
    private static final String SHOP = "shop";
    private static final String SHOP_CONTROLLER = "ShopController";
    private static final String ADMIN = "Admin";
    private static final String ADMIN_CONTROLLER = "AdminController";
    private static final String CREATE = "Create";
    private static final String CREATE_CONTROLLER = "CreateController";
    private static final String DELETE = "Delete";
    private static final String DELETE_CONTROLLER = "DeleteController";
    private static final String UPDATE = "Update";
    private static final String UPDATE_CONTROLLER = "UpdateController";
    private static final String LOGIN = "Login";
    private static final String LOGIN_CONTROLLER = "LoginController";
    private static final String DETAIL = "Detail";
    private static final String DETAIL_CONTROLLER = "DetailController";
    private static final String ADD_TO_CART = "AddToCart";
    private static final String ADD_TO_CART_CONTROLLER = "AddToCartController";
    private static final String CHECKOUT = "Checkout";
    private static final String CHECKOUT_CONTROLLER = "CheckoutController";
    private static final String CONFIRM_CHECKOUT = "ConfirmCheckout";
    private static final String MANAGE_ORDER = "ManageOrders";
    private static final String MANAGE_ORDER_CONTROLLER = "ManageOrderController";
    private static final String UPDATE_STATUS = "UpdateStatus";
    private static final String UPDATE_STATUS_CONTROLLER = "UpdateStatusController";
    private static final String ORDER_DETAIL = "OrderDetail";
    private static final String ORDER_DETAIL_CONTROLLER = "OrderDetailController";
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");
        String url = HOME;
        try {
            String action = request.getParameter("action");
            if (SHOP.equalsIgnoreCase(action)) {
                url = SHOP_CONTROLLER;
            } else if (CREATE.equalsIgnoreCase(action)) {
                url = CREATE_CONTROLLER;
            } else if (DELETE.equalsIgnoreCase(action)) {
                url = DELETE_CONTROLLER;
            }else if (ADMIN.equalsIgnoreCase(action)) {
                url = ADMIN_CONTROLLER;
            }else if (UPDATE.equalsIgnoreCase(action)) {
                url = UPDATE_CONTROLLER;
            }else if (LOGIN.equalsIgnoreCase(action)) {
                url = LOGIN_CONTROLLER;
            }else if (DETAIL.equalsIgnoreCase(action)) {
                url = DETAIL_CONTROLLER;
            }else if (ADD_TO_CART.equalsIgnoreCase(action)) {
                url = ADD_TO_CART_CONTROLLER;
            }else if (CHECKOUT.equalsIgnoreCase(action)) {
                url = CHECKOUT_CONTROLLER;
            }else if (CONFIRM_CHECKOUT.equalsIgnoreCase(action)) {
                url = CHECKOUT_CONTROLLER;
            }else if (MANAGE_ORDER.equalsIgnoreCase(action)) {
                url = MANAGE_ORDER_CONTROLLER;
            }else if (UPDATE_STATUS.equalsIgnoreCase(action)) {
                url = UPDATE_STATUS_CONTROLLER;
            }else if (ORDER_DETAIL.equalsIgnoreCase(action)) {
                url = ORDER_DETAIL_CONTROLLER;
            }
        } catch (Exception e) {
            log("Error at MainController: " + e.toString());
        } finally {
            request.getRequestDispatcher(url).forward(request, response);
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
