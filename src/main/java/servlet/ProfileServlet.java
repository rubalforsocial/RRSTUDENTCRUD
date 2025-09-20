package servlet;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class ProfileServlet extends HttpServlet {
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get session
        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");
        
        // Check if user is logged in
        if (username == null) {
            // User not logged in - redirect to login page
            response.sendRedirect("login.jsp?error=Please login first to view profile");
            return;
        }
        
        // User is logged in - set some profile data
        request.setAttribute("username", username);
        request.setAttribute("firstName", "John"); // You can get this from database later
        request.setAttribute("lastName", "Doe");
        request.setAttribute("email", "john.doe@example.com");
        request.setAttribute("role", session.getAttribute("userRole"));
        request.setAttribute("joinDate", "2025-01-15");
        
        // Forward to profile JSP page
        RequestDispatcher dispatcher = request.getRequestDispatcher("profile.jsp");
        dispatcher.forward(request, response);
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Handle profile updates here in future
        doGet(request, response);
    }
}