package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import dao.ProductDAO;
import dao.OrderDAO;
import dao.SalesDAO;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/admin/dashboard")
public class DashboardServlet extends HttpServlet {
  private ProductDAO productDAO;
  private OrderDAO orderDAO;
  private SalesDAO salesDAO;

  @Override
  public void init() throws ServletException {
    productDAO = new ProductDAO();
    orderDAO = new OrderDAO();
    salesDAO = new SalesDAO();
  }

  @Override
  protected void doGet(HttpServletRequest request, HttpServletResponse response)
      throws ServletException, IOException {

    // Get dashboard statistics
    int totalProducts = productDAO.getTotalProducts();
    int totalOrders = orderDAO.getTotalOrders();
    double totalRevenue = salesDAO.getTotalRevenue();
    int lowStockProducts = productDAO.getLowStockProducts();

    // Get monthly sales data for the chart
    Map<String, Double> monthlySales = salesDAO.getMonthlySales();

    // Set attributes for JSP
    request.setAttribute("totalProducts", totalProducts);
    request.setAttribute("totalOrders", totalOrders);
    request.setAttribute("totalRevenue", totalRevenue);
    request.setAttribute("lowStockProducts", lowStockProducts);
    request.setAttribute("monthlySales", monthlySales);

    // Forward to dashboard JSP
    request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
  }
}