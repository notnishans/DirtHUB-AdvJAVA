package controller;

import dao.OrderDAO;
import models.Order;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/admin/orders/*")
public class OrderServlet extends HttpServlet {
    private OrderDAO orderDAO;
    
    @Override
    public void init() throws ServletException {
        orderDAO = new OrderDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getPathInfo();
        
        try {
            if (action == null || action.equals("/")) {
                // Show orders page
                List<Order> orders = orderDAO.getAllOrders();
                request.setAttribute("orders", orders);
                request.getRequestDispatcher("/admin/orders.jsp").forward(request, response);
            } else if (action.equals("/search")) {
                // Handle search request
                String searchTerm = request.getParameter("search");
                String status = request.getParameter("status");
                String date = request.getParameter("date");
                
                List<Order> orders = orderDAO.searchOrders(searchTerm, status, date);
                sendJsonResponse(response, orders);
            }
        } catch (SQLException e) {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database error: " + e.getMessage());
        }
    }
    
    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String orderId = request.getParameter("orderId");
        
        try {
            boolean success = orderDAO.deleteOrder(orderId);
            if (success) {
                response.setStatus(HttpServletResponse.SC_OK);
                response.getWriter().write("{\"success\": true}");
            } else {
                response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                response.getWriter().write("{\"success\": false, \"message\": \"Order not found\"}");
            }
        } catch (SQLException e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"success\": false, \"message\": \"Database error: " + e.getMessage() + "\"}");
        }
    }
    
    private void sendJsonResponse(HttpServletResponse response, List<Order> orders) throws IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        StringBuilder json = new StringBuilder();
        json.append("[");
        
        for (int i = 0; i < orders.size(); i++) {
            Order order = orders.get(i);
            json.append("{")
                .append("\"orderId\":\"").append(escapeJson(order.getOrderId())).append("\",")
                .append("\"customerName\":\"").append(escapeJson(order.getCustomerName())).append("\",")
                .append("\"orderDate\":\"").append(order.getOrderDate()).append("\",")
                .append("\"total\":").append(order.getTotal()).append(",")
                .append("\"paymentStatus\":\"").append(escapeJson(order.getPaymentStatus())).append("\",")
                .append("\"orderStatus\":\"").append(escapeJson(order.getOrderStatus())).append("\"")
                .append("}");
            
            if (i < orders.size() - 1) {
                json.append(",");
            }
        }
        
        json.append("]");
        response.getWriter().write(json.toString());
    }
    
    private String escapeJson(String input) {
        if (input == null) return "";
        return input.replace("\\", "\\\\")
                   .replace("\"", "\\\"")
                   .replace("\n", "\\n")
                   .replace("\r", "\\r")
                   .replace("\t", "\\t");
    }
}