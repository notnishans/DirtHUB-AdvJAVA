package dao;

import utils.DBConnection;
import java.sql.*;
import java.util.*;

public class SalesDAO {

  public double getTotalRevenue() {
    String sql = "SELECT SUM(total_amount) as total FROM orders WHERE status = 'Completed'";
    try (Connection conn = DBConnection.getConnection();
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery(sql)) {

      if (rs.next()) {
        return rs.getDouble("total");
      }
    } catch (SQLException e) {
      e.printStackTrace();
    }
    return 0.0;
  }

  public Map<String, Double> getMonthlySales() {
    Map<String, Double> monthlySales = new LinkedHashMap<>();
    String sql = "SELECT DATE_FORMAT(order_date, '%Y-%m') as month, " +
        "SUM(total_amount) as total " +
        "FROM orders " +
        "WHERE status = 'Completed' " +
        "AND order_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH) " +
        "GROUP BY DATE_FORMAT(order_date, '%Y-%m') " +
        "ORDER BY month";

    try (Connection conn = DBConnection.getConnection();
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery(sql)) {

      while (rs.next()) {
        String month = rs.getString("month");
        double total = rs.getDouble("total");
        monthlySales.put(month, total);
      }
    } catch (SQLException e) {
      e.printStackTrace();
    }
    return monthlySales;
  }
}