package dao;

import models.Product;
import utils.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProductDAO {

  public boolean addProduct(Product product) {
    String sql = "INSERT INTO products (name, category, price, stock, status, image_url, description) VALUES (?, ?, ?, ?, ?, ?, ?)";
    try (Connection conn = DBConnection.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

      pstmt.setString(1, product.getName());
      pstmt.setString(2, product.getCategory());
      pstmt.setDouble(3, product.getPrice());
      pstmt.setInt(4, product.getStock());
      pstmt.setString(5, product.getStatus());
      pstmt.setString(6, product.getImageUrl());
      pstmt.setString(7, product.getDescription());

      int affectedRows = pstmt.executeUpdate();

      if (affectedRows > 0) {
        try (ResultSet generatedKeys = pstmt.getGeneratedKeys()) {
          if (generatedKeys.next()) {
            product.setId(generatedKeys.getInt(1));
            return true;
          }
        }
      }
      return false;
    } catch (SQLException e) {
      e.printStackTrace();
      return false;
    }
  }

  public boolean updateProduct(Product product) {
    String sql = "UPDATE products SET name = ?, category = ?, price = ?, stock = ?, status = ?, image_url = ?, description = ? WHERE id = ?";
    try (Connection conn = DBConnection.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql)) {

      pstmt.setString(1, product.getName());
      pstmt.setString(2, product.getCategory());
      pstmt.setDouble(3, product.getPrice());
      pstmt.setInt(4, product.getStock());
      pstmt.setString(5, product.getStatus());
      pstmt.setString(6, product.getImageUrl());
      pstmt.setString(7, product.getDescription());
      pstmt.setInt(8, product.getId());

      return pstmt.executeUpdate() > 0;
    } catch (SQLException e) {
      e.printStackTrace();
      return false;
    }
  }

  public boolean deleteProduct(int id) {
    String sql = "DELETE FROM products WHERE id = ?";
    try (Connection conn = DBConnection.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql)) {

      pstmt.setInt(1, id);
      return pstmt.executeUpdate() > 0;
    } catch (SQLException e) {
      e.printStackTrace();
      return false;
    }
  }

  public Product getProduct(int id) {
    String sql = "SELECT * FROM products WHERE id=?";
    try (Connection conn = DBConnection.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql)) {

      pstmt.setInt(1, id);
      ResultSet rs = pstmt.executeQuery();

      if (rs.next()) {
        Product product = new Product();
        product.setId(rs.getInt("id"));
        product.setName(rs.getString("name"));
        product.setDescription(rs.getString("description"));
        product.setPrice(rs.getDouble("price"));
        product.setStock(rs.getInt("stock"));
        product.setCategory(rs.getString("category"));
        product.setImageUrl(rs.getString("image_url"));
        product.setStatus(rs.getString("status"));
        return product;
      }
    } catch (SQLException e) {
      e.printStackTrace();
    }
    return null;
  }

  public List<Product> getAllProducts() {
    List<Product> products = new ArrayList<>();
    String sql = "SELECT * FROM products";
    try (Connection conn = DBConnection.getConnection();
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery(sql)) {

      while (rs.next()) {
        Product product = new Product();
        product.setId(rs.getInt("id"));
        product.setName(rs.getString("name"));
        product.setCategory(rs.getString("category"));
        product.setPrice(rs.getDouble("price"));
        product.setStock(rs.getInt("stock"));
        product.setStatus(rs.getString("status"));
        product.setImageUrl(rs.getString("image_url"));
        product.setDescription(rs.getString("description"));
        products.add(product);
      }
    } catch (SQLException e) {
      e.printStackTrace();
    }
    return products;
  }

  public List<Product> getAvailableProducts() {
    List<Product> products = new ArrayList<>();
    String sql = "SELECT * FROM products WHERE status = 'In Stock' AND stock > 0";
    try (Connection conn = DBConnection.getConnection();
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery(sql)) {

      while (rs.next()) {
        Product product = new Product();
        product.setId(rs.getInt("id"));
        product.setName(rs.getString("name"));
        product.setCategory(rs.getString("category"));
        product.setPrice(rs.getDouble("price"));
        product.setStock(rs.getInt("stock"));
        product.setStatus(rs.getString("status"));
        product.setImageUrl(rs.getString("image_url"));
        product.setDescription(rs.getString("description"));
        products.add(product);
      }
    } catch (SQLException e) {
      e.printStackTrace();
    }
    return products;
  }

  public Product getProductById(int id) {
    String sql = "SELECT * FROM products WHERE id = ?";
    try (Connection conn = DBConnection.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql)) {
      pstmt.setInt(1, id);
      ResultSet rs = pstmt.executeQuery();

      if (rs.next()) {
        Product product = new Product();
        product.setId(rs.getInt("id"));
        product.setName(rs.getString("name"));
        product.setCategory(rs.getString("category"));
        product.setPrice(rs.getDouble("price"));
        product.setStock(rs.getInt("stock"));
        product.setStatus(rs.getString("status"));
        product.setImageUrl(rs.getString("image_url"));
        product.setDescription(rs.getString("description"));
        return product;
      }
    } catch (SQLException e) {
      e.printStackTrace();
    }
    return null;
  }

public int getTotalProducts() {
	// TODO Auto-generated method stub
	return 0;
}

public int getLowStockProducts() {
	// TODO Auto-generated method stub
	return 0;
}
}