package filters;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebFilter("/*")
public class AuthenticationFilter implements Filter {

    public void init(FilterConfig fConfig) throws ServletException {}

    public void doFilter(ServletRequest request, ServletResponse response,
                         FilterChain chain) throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);

        String loginURI = req.getContextPath() + "/login";
        String registerURI = req.getContextPath() + "/register";
        String loginPageURI = req.getContextPath() + "/login.jsp";
        String registrationPageURI = req.getContextPath() + "/registration.jsp";

        boolean loggedIn = session != null && session.getAttribute("user") != null;
        boolean loginRequest = req.getRequestURI().equals(loginURI)
                || req.getRequestURI().equals(loginPageURI);
        boolean registerRequest = req.getRequestURI().equals(registerURI)
                || req.getRequestURI().equals(registrationPageURI);

        // Allow access to resources
        boolean isResourceRequest = req.getRequestURI().endsWith(".css")
                || req.getRequestURI().endsWith(".js")
                || req.getRequestURI().endsWith(".png")
                || req.getRequestURI().endsWith(".jpg")
                || req.getRequestURI().endsWith(".jpeg")
                || req.getRequestURI().endsWith(".gif")
                || req.getRequestURI().contains("/fonts/")
                || req.getRequestURI().contains("/images/");

        if (loggedIn || loginRequest || registerRequest || isResourceRequest) {
            chain.doFilter(request, response);
        } else {
            res.sendRedirect(loginPageURI);
        }
    }

    public void destroy() {}
}