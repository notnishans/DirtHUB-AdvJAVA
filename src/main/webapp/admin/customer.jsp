<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
      <!DOCTYPE html>
      <html lang="en">

      <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>User Management - Liquor Shop Admin</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
        <style>
          body {
            background-color: #f8f9fa;
            font-family: sans-serif;
          }

          .sidebar {
            min-height: 100vh;
            background: #343a40;
            color: white;
          }

          .sidebar .nav-link {
            color: rgba(255,255,255,.75);
          }

          .sidebar .nav-link:hover {
            color: rgba(255,255,255,1);
          }

          .sidebar .nav-link.active {
            color: white;
            background: rgba(255,255,255,.1);
          }

          .main-content {
            padding: 20px;
          }

          .card {
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
          }

          .card-title {
            color: #555;
          }

          .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            object-fit: cover;
          }

          .status-badge {
            padding: 5px 10px;
            border-radius: 15px;
            font-size: 0.8rem;
          }

          .status-active {
            background-color: #28a745;
            color: white;
          }

          .status-inactive {
            background-color: #dc3545;
            color: white;
          }

          .toast-container {
            position: fixed;
            top: 20px;
            right: 20px;
            z-index: 1050;
          }
        </style>
      </head>

      <body>
        <div class="container-fluid">
          <div class="row">
            <!-- Sidebar -->
            <div class="col-md-3 col-lg-2 px-0 sidebar">
              <div class="p-3">
                <h4>Liquor Shop</h4>
                <hr>
                <ul class="nav flex-column">
                  <li class="nav-item">
                    <a class="nav-link" href="dashboard.jsp">
                      <i class="fas fa-tachometer-alt me-2"></i>Dashboard
                    </a>
                  </li>
                  <li class="nav-item">
                    <a class="nav-link" href="products.jsp">
                      <i class="fas fa-wine-bottle me-2"></i>Products
                    </a>
                  </li>
                  <li class="nav-item">
                    <a class="nav-link active" href="customer.jsp">
                      <i class="fas fa-users me-2"></i>Users
                    </a>
                  </li>
                  <li class="nav-item">
                    <a class="nav-link" href="orders.jsp">
                      <i class="fas fa-shopping-cart me-2"></i>Orders
                    </a>
                  </li>
                  
                </ul>
              </div>
            </div>
            <!-- Main Content -->
            <div class="col-md-9 col-lg-10 main-content">
              <div class="d-flex justify-content-between align-items-center mb-4">
                <h2>User Management</h2>
                <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addUserModal">
                  <i class="fas fa-plus me-2"></i>Add New User
                </button>
              </div>
              <!-- Search and Filter Section -->
              <div class="card mb-4">
                <div class="card-body">
                  <form action="${pageContext.request.contextPath}/admin/customer" method="GET" class="row g-3">
                    <div class="col-md-4">
                      <input type="text" class="form-control" name="search" placeholder="Search users..." value="${param.search}">
                    </div>
                    <div class="col-md-3">
                      <select class="form-select" name="role">
                        <option value="">All Roles</option>
                        <option value="admin" ${param.role == 'admin' ? 'selected' : ''}>Admin</option>
                        <option value="user" ${param.role == 'user' ? 'selected' : ''}>User</option>
                      </select>
                    </div>
                    <div class="col-md-3">
                      <select class="form-select" name="status">
                        <option value="">All Status</option>
                        <option value="active" ${param.status == 'active' ? 'selected' : ''}>Active</option>
                        <option value="inactive" ${param.status == 'inactive' ? 'selected' : ''}>Inactive</option>
                      </select>
                    </div>
                    <div class="col-md-2">
                      <button type="submit" class="btn btn-primary w-100">Filter</button>
                    </div>
                  </form>
                </div>
              </div>
              <!-- Users Table -->
              <div class="card">
                <div class="card-body">
                  <div class="table-responsive">
                    <table class="table table-hover">
                      <thead>
                        <tr>
                          <th>ID</th>
                          <th>User</th>
                          <th>Email</th>
                          <th>Contact</th>
                          <th>Role</th>
                          <th>Status</th>
                          <th>Joined Date</th>
                          <th>Actions</th>
                        </tr>
                      </thead>
                      <tbody>
                        <c:forEach items="${users}" var="user">
                          <tr>
                            <td>${user.id}</td>
                            <td>
                              <div class="d-flex align-items-center">
                                <img src="${user.profilePicture != null ? user.profilePicture : 'https://via.placeholder.com/40'}" 
                                     class="user-avatar me-2" alt="${user.username}">
                                <span>${user.username}</span>
                              </div>
                            </td>
                            <td>${user.email}</td>
                            <td>${user.contact}</td>
                            <td>${user.role}</td>
                            <td>
                              <span class="status-badge ${user.status == 'active' ? 'status-active' : 'status-inactive'}">
                                ${user.status}
                              </span>
                            </td>
                            <td>${user.joinedDate}</td>
                            <td>
                              <div class="btn-group">
                                <a href="${pageContext.request.contextPath}/admin/users/edit?id=${user.id}" 
                                   class="btn btn-sm btn-info" title="Edit User">
                                  <i class="fas fa-edit"></i>
                                </a>
                                <form action="${pageContext.request.contextPath}/admin/users/delete" method="POST" style="display:inline;">
                                  <input type="hidden" name="id" value="${user.id}" />
                                  <button type="submit" class="btn btn-sm btn-danger" title="Delete User" 
                                          onclick="return confirm('Are you sure you want to delete this user?');">
                                    <i class="fas fa-trash"></i>
                                  </button>
                                </form>
                              </div>
                            </td>
                          </tr>
                        </c:forEach>
                      </tbody>
                    </table>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
        <!-- Add User Modal -->
        <div class="modal fade" id="addUserModal" tabindex="-1">
          <div class="modal-dialog">
            <div class="modal-content">
              <form action="${pageContext.request.contextPath}/admin/users/create" method="POST">
                <div class="modal-header">
                  <h5 class="modal-title">Add New User</h5>
                  <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                  <div class="mb-3">
                    <label for="username" class="form-label">Username</label>
                    <input type="text" class="form-control" id="username" name="username" required>
                  </div>
                  <div class="mb-3">
                    <label for="email" class="form-label">Email</label>
                    <input type="email" class="form-control" id="email" name="email" required>
                  </div>
                  <div class="mb-3">
                    <label for="contact" class="form-label">Contact</label>
                    <input type="tel" class="form-control" id="contact" name="contact">
                  </div>
                  <div class="mb-3">
                    <label for="password" class="form-label">Password</label>
                    <input type="password" class="form-control" id="password" name="password" required>
                  </div>
                  <div class="mb-3">
                    <label for="role" class="form-label">Role</label>
                    <select class="form-select" id="role" name="role">
                      <option value="user">User</option>
                      <option value="admin">Admin</option>
                    </select>
                  </div>
                </div>
                <div class="modal-footer">
                  <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                  <button type="submit" class="btn btn-primary">Add User</button>
                </div>
              </form>
            </div>
          </div>
        </div>
        <!-- Edit User Modal -->
        <c:if test="${not empty editUser}">
          <div class="modal fade show" id="editUserModal" tabindex="-1" style="display:block;" aria-modal="true" role="dialog">
            <div class="modal-dialog">
              <div class="modal-content">
                <form action="${pageContext.request.contextPath}/admin/users/update" method="POST">
                  <input type="hidden" name="id" value="${editUser.id}">
                  <div class="modal-header">
                    <h5 class="modal-title">Edit User</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                  </div>
                  <div class="modal-body">
                    <div class="mb-3">
                      <label for="editUsername" class="form-label">Username</label>
                      <input type="text" class="form-control" id="editUsername" name="username" 
                             value="${editUser.username}" required>
                    </div>
                    <div class="mb-3">
                      <label for="editEmail" class="form-label">Email</label>
                      <input type="email" class="form-control" id="editEmail" name="email" 
                             value="${editUser.email}" required>
                    </div>
                    <div class="mb-3">
                      <label for="editContact" class="form-label">Contact</label>
                      <input type="tel" class="form-control" id="editContact" name="contact" 
                             value="${editUser.contact}">
                    </div>
                    <div class="mb-3">
                      <label for="editPassword" class="form-label">New Password (leave blank to keep current)</label>
                      <input type="password" class="form-control" id="editPassword" name="password">
                    </div>
                    <div class="mb-3">
                      <label for="editRole" class="form-label">Role</label>
                      <select class="form-select" id="editRole" name="role">
                        <option value="user" ${editUser.role == 'user' ? 'selected' : ''}>User</option>
                        <option value="admin" ${editUser.role == 'admin' ? 'selected' : ''}>Admin</option>
                      </select>
                    </div>
                    <div class="mb-3">
                      <label for="editStatus" class="form-label">Status</label>
                      <select class="form-select" id="editStatus" name="status">
                        <option value="active" ${editUser.status == 'active' ? 'selected' : ''}>Active</option>
                        <option value="inactive" ${editUser.status == 'inactive' ? 'selected' : ''}>Inactive</option>
                      </select>
                    </div>
                  </div>
                  <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary">Update User</button>
                  </div>
                </form>
              </div>
            </div>
          </div>
        </c:if>
        <!-- Toast Container -->
        <div class="toast-container"></div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script>
          // Function to show toast notifications
          function showToast(message, type = 'success') {
            const toastContainer = document.querySelector('.toast-container');
            const toast = document.createElement('div');
            toast.className = `toast align-items-center text-white bg-${type} border-0`;
            toast.setAttribute('role', 'alert');
            toast.setAttribute('aria-live', 'assertive');
            toast.setAttribute('aria-atomic', 'true');
            
            toast.innerHTML = `
                <div class="d-flex">
                    <div class="toast-body">
                        ${message}
                    </div>
                    <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
                </div>
            `;
            
            toastContainer.appendChild(toast);
            const bsToast = new bootstrap.Toast(toast);
            bsToast.show();
            
            // Remove toast after it's hidden
            toast.addEventListener('hidden.bs.toast', () => {
              toast.remove();
            });
          }
          // Show success/error messages if they exist
          <c:if test="${not empty success}">
            showToast('${success}');
          </c:if>
          <c:if test="${not empty error}">
            showToast('${error}', 'danger');
          </c:if>
          // Handle form submissions
          document.querySelectorAll('form').forEach(form => {
            form.addEventListener('submit', function(e) {
              if (!this.checkValidity()) {
                e.preventDefault();
                e.stopPropagation();
              }
              this.classList.add('was-validated');
            });
          });
        </script>
      </body>

      </html>