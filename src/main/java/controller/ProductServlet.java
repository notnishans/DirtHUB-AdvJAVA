package controller;

import dao.ProductDAO;
import models.Product;
import utils.ProductData;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@WebServlet({ "/admin/products/*", "/productpage", "/products" })
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
    maxFileSize = 1024 * 1024 * 10, // 10MB
    maxRequestSize = 1024 * 1024 * 50) // 50MB
public class ProductServlet extends HttpServlet {

  private ProductDAO productDAO;
  private static final String UPLOAD_DIRECTORY = "uploads";

  @Override
  public void init() throws ServletException {
    productDAO = new ProductDAO();
  }

  @Override
  protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    String action = request.getPathInfo();
    String servletPath = request.getServletPath();

    if ("/products".equals(servletPath)) {
      // Handle requests for the customer product list page
      List<Product> products = productDAO.getAllProducts();
      request.setAttribute("products", products);
      request.getRequestDispatcher("/productlist.jsp").forward(request, response);

    } else if ("/productpage".equals(servletPath)) {
      // Handle requests for the customer single product page
      try {
        int productId = Integer.parseInt(request.getParameter("id"));
        Product product = productDAO.getProductById(productId);
        if (product != null) {
          request.setAttribute("product", product);
          request.getRequestDispatcher("/WEB-INF/views/productpage.jsp").forward(request, response);
        } else {
          response.sendError(HttpServletResponse.SC_NOT_FOUND, "Product not found");
        }
      } catch (NumberFormatException e) {
        response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid product ID");
      }

    } else if (action == null || action.equals("/")) {
      // List all products for admin
      List<Product> products = productDAO.getAllProducts();
      request.setAttribute("products", products);
      request.getRequestDispatcher("/admin/products.jsp").forward(request, response);
    } else if (action.equals("/edit")) {
      // Show edit product form for admin
      try {
        int id = Integer.parseInt(request.getParameter("id"));
        Product product = productDAO.getProductById(id);
        if (product != null) {
          request.setAttribute("product", product);
          request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
        } else {
          response.sendError(HttpServletResponse.SC_NOT_FOUND, "Product not found for editing");
        }
      } catch (NumberFormatException e) {
        response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid product ID for editing");
      }
    } else if (action.equals("/add")) {
      // Show add new product form for admin
      request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
    }
  }

  @Override
  protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    String action = request.getPathInfo();

    if (action != null) {
      switch (action) {
        case "/create":
          addProduct(request, response);
          break;
        case "/update":
          updateProduct(request, response);
          break;
        case "/delete":
          deleteProduct(request, response);
          break;
        default:
          response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Unknown action");
      }
    } else {
      response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Action is required");
    }
  }

  private void addProduct(HttpServletRequest request, HttpServletResponse response)
      throws ServletException, IOException {
    Product product = new Product();
    product.setName(request.getParameter("name"));
    product.setCategory(request.getParameter("category"));
    product.setPrice(Double.parseDouble(request.getParameter("price")));
    product.setStock(Integer.parseInt(request.getParameter("stock")));
    product.setStatus(request.getParameter("status"));
    product.setDescription(request.getParameter("description"));

    String imageUrl = uploadFile(request);
    product.setImageUrl(imageUrl);

    productDAO.addProduct(product);
    response.sendRedirect(request.getContextPath() + "/admin/products");
  }

  private void updateProduct(HttpServletRequest request, HttpServletResponse response)
      throws ServletException, IOException {
    Product product = new Product();
    product.setId(Integer.parseInt(request.getParameter("id")));
    product.setName(request.getParameter("name"));
    product.setCategory(request.getParameter("category"));
    product.setPrice(Double.parseDouble(request.getParameter("price")));
    product.setStock(Integer.parseInt(request.getParameter("stock")));
    product.setStatus(request.getParameter("status"));
    product.setDescription(request.getParameter("description"));

    String imageUrl = request.getParameter("existingImageUrl");
    Part filePart = request.getPart("productImage");
    if (filePart != null && filePart.getSize() > 0) {
      imageUrl = uploadFile(request);
    } else if (imageUrl == null || imageUrl.isEmpty()) {
      // If no new file and no existing image URL, set to null or a default image path
      imageUrl = null; // Or path to a default image
    }
    product.setImageUrl(imageUrl);

    productDAO.updateProduct(product);
    response.sendRedirect(request.getContextPath() + "/admin/products");
  }

  private void deleteProduct(HttpServletRequest request, HttpServletResponse response) throws IOException {
    int id = Integer.parseInt(request.getParameter("id"));
    productDAO.deleteProduct(id);
    response.sendRedirect(request.getContextPath() + "/admin/products");
  }

  private String uploadFile(HttpServletRequest request) throws IOException, ServletException {
    String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIRECTORY;
    File uploadDir = new File(uploadPath);
    if (!uploadDir.exists()) {
      uploadDir.mkdir();
    }

    String fileName = null;
    try {
      for (Part part : request.getParts()) {
        // Check if the part is the file input named "productImage"
        if (part.getName().equals("productImage") && part.getSize() > 0) {
          fileName = UUID.randomUUID().toString() + "-" + part.getSubmittedFileName();
          part.write(uploadPath + File.separator + fileName);
          break; // Assuming only one file upload field for the image
        }
      }
    } catch (Exception e) {
      e.printStackTrace();
      // Handle file upload error
      return null; // Or return a path to an error image
    }
    return request.getContextPath() + "/" + UPLOAD_DIRECTORY + "/" + fileName;
  }
} 