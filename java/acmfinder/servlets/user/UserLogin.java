package acmfinder.servlets.user;

import java.io.*;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

import acmfinder.dao.*;

@WebServlet("/UserLogin")
public class UserLogin extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String email = request.getParameter("email");
		String password = request.getParameter("password");

		boolean status = UserDao.userLogin(email, password);

		if (status) {

			HttpSession session = request.getSession();

			session.setAttribute("sessionEmail", email);
			session.setAttribute("role", "User");

			response.sendRedirect(request.getContextPath() + "/user/user_home.jsp");

		} else {

			request.setAttribute("errorMessage", "Invalid Email or Password");

			RequestDispatcher rd = request.getRequestDispatcher("/user/user_login.jsp");
			rd.forward(request, response);
		}
	}
}