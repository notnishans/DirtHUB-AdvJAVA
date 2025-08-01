<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
      <!DOCTYPE html>
      <html>

      <head>
        <meta charset="UTF-8">
        <title>Orders Management - Liquor Shop</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
        <style>
          .search-container {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
          }

          .order-card {
            transition: transform 0.2s;
            margin-bottom: 15px;
          }

          .order-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
          }

          .status-badge {
            padding: 5px 10px;
            border-radius: 15px;
            font-size: 0.8em;
          }

          .status-pending {
            background-color: #ffeeba;
            color: #856404;
          }

          .status-processing {
            background-color: #b8daff;
            color: #004085;
          }

          .status-completed {
            background-color: #c3e6cb;
            color: #155724;
          }

          .status-cancelled {
            background-color: #f5c6cb;
            color: #721c24;
          }
        </style>
      </head>

      <body>

        <div class="container-fluid">
          <div class="row">
            <!-- Sidebar -->
            <nav class="col-md-3 col-lg-2 d-md-block bg-dark sidebar collapse">
              <div class="position-sticky pt-3">
                <ul class="nav flex-column">
                  <li class="nav-item">
                    <a class="nav-link text-white" href="${pageContext.request.contextPath}/admin/dashboard">
                      <i class="fas fa-chart-line me-2"></i>Dashboard
                    </a>
                  </li>
                  <li class="nav-item">
                    <a class="nav-link text-white" href="${pageContext.request.contextPath}/admin/products">
                      <i class="fas fa-wine-bottle me-2"></i>Products
                    </a>
                  </li>
                  <li class="nav-item">
                    <a class="nav-link active text-white" href="${pageContext.request.contextPath}/admin/orders">
                      <i class="fas fa-shopping-cart me-2"></i>Orders
                    </a>
                  </li>
                  <li class="nav-item">
                    <a class="nav-link text-white" href="${pageContext.request.contextPath}/admin/users">
                      <i class="fas fa-users me-2"></i>Users
                    </a>
                  </li>
                  <li class="nav-item">
                    <a class="nav-link text-white" href="${pageContext.request.contextPath}/logout">
                      <i class="fas fa-sign-out-alt me-2"></i>Logout
                    </a>
                  </li>
                </ul>
              </div>
            </nav>

            <!-- Main content -->
            <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
              <div
                class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                <h1 class="h2">Orders Management</h1>
              </div>

              <!-- Search Section -->
              <div class="search-container">
                <div class="row">
                  <div class="col-md-4">
                    <input type="text" id="searchInput" class="form-control" placeholder="Search orders...">
                  </div>
                  <div class="col-md-3">
                    <select id="statusFilter" class="form-select">
                      <option value="All Status">All Status</option>
                      <option value="Pending">Pending</option>
                      <option value="Processing">Processing</option>
                      <option value="Completed">Completed</option>
                      <option value="Cancelled">Cancelled</option>
                    </select>
                  </div>
                  <div class="col-md-3">
                    <input type="date" id="dateFilter" class="form-control">
                  </div>
                  <div class="col-md-2">
                    <button onclick="searchOrders()" class="btn btn-primary w-100">
                      <i class="fas fa-search me-2"></i>Search
                    </button>
                  </div>
                </div>
              </div>

              <!-- Orders List -->
              <div id="ordersList">
                <c:forEach items="${orders}" var="order">
                  <div class="card order-card">
                    <div class="card-body">
                      <div class="row align-items-center">
                        <div class="col-md-2">
                          <h6 class="mb-0">Order #${order.id}</h6>
                          <small class="text-muted">
                            <fmt:formatDate value="${order.orderDate}" pattern="MMM dd, yyyy" />
                          </small>
                        </div>
                        <div class="col-md-3">
                          <strong>${order.userId}</strong>
                        </div>
                        <div class="col-md-2">
                          <span class="badge status-badge status-${order.status.toLowerCase()}">
                            ${order.status}
                          </span>
                        </div>
                        <div class="col-md-2">
                          <%-- Assuming payment status is part of the Order object --%>
                            <span class="badge status-badge status-pending">
                              Payment Status (Placeholder)
                            </span>
                        </div>
                        <div class="col-md-2">
                          <h6 class="mb-0">$${order.totalAmount}</h6>
                        </div>
                        <div class="col-md-1">
                          <button onclick="deleteOrder('${order.id}')" class="btn btn-danger btn-sm">
                            <i class="fas fa-trash"></i>
                          </button>
                        </div>
                      </div>
                    </div>
                  </div>
                </c:forEach>
              </div>
            </main>
          </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script>
          function searchOrders() {
            const searchTerm = document.getElementById('searchInput').value;
            const status = document.getElementById('statusFilter').value;
            const date = document.getElementById('dateFilter').value;

            fetch(`${window.location.origin}${window.location.pathname}?action=search&search=${encodeURIComponent(searchTerm)}&status=${encodeURIComponent(status)}&date=${encodeURIComponent(date)}`)
              .then(response => response.json())
              .then(orders => {
                const ordersList = document.getElementById('ordersList');
                ordersList.innerHTML = orders.map(order => `
                <div class="card order-card">
                  <div class="card-body">
                    <div class="row align-items-center">
                      <div class="col-md-2">
                        <h6 class="mb-0">Order #${order.id}</h6>
                        <small class="text-muted">${new Date(order.orderDate).toLocaleDateString()}</small>
                      </div>
                      <div class="col-md-3">
                        <strong>${order.userId}</strong>
                      </div>
                      <div class="col-md-2">
                        <span class="badge status-badge status-${order.status.toLowerCase()}">
                          ${order.status}
                        </span>
                      </div>
                      <div class="col-md-2">
                        <span class="badge status-badge status-${order.paymentStatus ? order.paymentStatus.toLowerCase() : 'unknown'}">
                          ${order.paymentStatus || 'N/A'}
                        </span>
                      </div>
                      <div class="col-md-2">
                        <h6 class="mb-0">$${order.totalAmount}</h6>
                      </div>
                      <div class="col-md-1">
                        <button onclick="deleteOrder('${order.id}')" class="btn btn-danger btn-sm">
                          <i class="fas fa-trash"></i>
                        </button>
                      </div>
                    </div>
                  </div>
                </div>
              `).join('');
              })
              .catch(error => console.error('Error:', error));
          }

          function deleteOrder(orderId) {
            if (confirm('Are you sure you want to delete this order?')) {
              fetch(`${window.location.origin}${window.location.pathname}?action=delete&id=${orderId}`, {
                method: 'POST' // Use POST for actions that change state
              })
                .then(response => response.json())
                .then(data => {
                  if (data.success) {
                    searchOrders(); // Refresh the list
                  } else {
                    alert('Error deleting order: ' + data.message);
                  }
                })
                .catch(error => console.error('Error:', error));
            }
          }

          // Add event listeners for search
          document.getElementById('searchInput').addEventListener('keyup', function (event) {
            if (event.key === 'Enter') {
              searchOrders();
            }
          });

          document.getElementById('statusFilter').addEventListener('change', searchOrders);
          document.getElementById('dateFilter').addEventListener('change', searchOrders);

          // Initial load of orders
          document.addEventListener('DOMContentLoaded', searchOrders);

        </script>
      </body>

      </html>