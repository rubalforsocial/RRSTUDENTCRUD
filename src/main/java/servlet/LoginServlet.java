package servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.userDao;
import model.user;

public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		user user = new user(request.getParameter("username"), request.getParameter("password"));
		boolean isValidUser = userDao.validate(user.getUsername(), user.getPassword());
		if (isValidUser) {
			response.sendRedirect("home.jsp");
			HttpSession session = request.getSession();
			//session.setAttribute("username", user.getUsername());
		} else {
			RequestDispatcher dispatcher = request.getRequestDispatcher("login.jsp");
			dispatcher = request.getRequestDispatcher("wronguser.jsp");
			dispatcher.include(request, response);
		}
	}
}
