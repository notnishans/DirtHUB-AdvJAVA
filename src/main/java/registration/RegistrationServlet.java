package registration;

import dao.UserDAO;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import models.User;

import java.io.IOException;
import java.sql.SQLException;

@SuppressWarnings("unused")
@WebServlet("/register")
public class RegistrationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("re_pass");
        String contact = request.getParameter("contact");

        System.out.println("Registration attempt with username: " + username);

        UserDAO userDao = null;
		try {
			userDao = new UserDAO();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

        // Check for empty fields
        if (username == null || username.trim().isEmpty() ||
                email == null || email.trim().isEmpty() ||
                password == null || password.trim().isEmpty() ||
                confirmPassword == null || confirmPassword.trim().isEmpty()) {

            request.setAttribute("error", "All fields are required");
            request.getRequestDispatcher("/pages/registration.jsp").forward(request, response);
            return;
        }

        // Password validation
        if(!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match.");
            request.getRequestDispatcher("/registration.jsp").forward(request, response);

            return;
        }
        //user validation

        if(userDao.isUsernameTaken(username)) {
            request.setAttribute("error", "Username already exists");
            request.getRequestDispatcher("/registration.jsp").forward(request, response);
            return;
        }

        if(userDao.isEmailTaken(email)) {
            request.setAttribute("error", "Email already exists");
            request.getRequestDispatcher("/registration.jsp").forward(request, response);
            return;
        }

        // Create user object with plain password - UserDAO will handle the hashing
        User user = new User(username, email, password, contact);

        boolean registrationSuccess = userDao.registerUser(user);

        System.out.println("Registration result: " + (registrationSuccess ? "Success" : "Failure"));

        if(registrationSuccess) {
            // Set the status attribute for the sweet alert
            request.setAttribute("status", "success");
            request.getRequestDispatcher("/login.jsp?registration=success").forward(request, response);
        } else {
            request.setAttribute("error", "Registration failed. Please try again!");
            request.getRequestDispatcher("/registration.jsp").forward(request, response);
        }
    }
}