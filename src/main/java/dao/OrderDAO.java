package dao;

import models.Order;
import utils.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {
    
    public List<Order> getAllOrders() throws SQLException {
        List<Order> orders = new ArrayList<>();
        String query = "SELECT * FROM orders ORDER BY order_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Order order = new Order();
                order.setOrderId(rs.getString("order_id"));
                order.setCustomerName(rs.getString("customer_name"));
                order.setOrderDate(rs.getDate("order_date"));
                order.setTotal(rs.getDouble("total"));
                order.setPaymentStatus(rs.getString("payment_status"));
                order.setOrderStatus(rs.getString("order_status"));
                orders.add(order);
            }
        }
        return orders;
    }
    
    public List<Order> searchOrders(String searchTerm, String status, String date) throws SQLException {
        List<Order> orders = new ArrayList<>();
        StringBuilder query = new StringBuilder("SELECT * FROM orders WHERE 1=1");
        List<Object> params = new ArrayList<>();
        
        if (searchTerm != null && !searchTerm.trim().isEmpty()) {
            query.append(" AND (order_id LIKE ? OR customer_name LIKE ?)");
            params.add("%" + searchTerm + "%");
            params.add("%" + searchTerm + "%");
        }
        
        if (status != null && !status.equals("All Status")) {
            query.append(" AND order_status = ?");
            params.add(status);
        }
        
        if (date != null && !date.trim().isEmpty()) {
            query.append(" AND DATE(order_date) = ?");
            params.add(date);
        }
        
        query.append(" ORDER BY order_date DESC");
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query.toString())) {
            
            for (int i = 0; i < params.size(); i++) {
                stmt.setObject(i + 1, params.get(i));
            }
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Order order = new Order();
                    order.setOrderId(rs.getString("order_id"));
                    order.setCustomerName(rs.getString("customer_name"));
                    order.setOrderDate(rs.getDate("order_date"));
                    order.setTotal(rs.getDouble("total"));
                    order.setPaymentStatus(rs.getString("payment_status"));
                    order.setOrderStatus(rs.getString("order_status"));
                    orders.add(order);
                }
            }
        }
        return orders;
    }
    
    public boolean deleteOrder(String orderId) throws SQLException {
        String query = "DELETE FROM orders WHERE order_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            
            stmt.setString(1, orderId);
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
        }
    }

	public int getTotalOrders() {
		// TODO Auto-generated method stub
		return 0;
	}
}