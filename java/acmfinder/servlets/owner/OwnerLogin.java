package acmfinder.servlets.owner;

import java.io.*;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

import acmfinder.dao.*;

@WebServlet("/OwnerLogin")
public class OwnerLogin extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String email = request.getParameter("email");
		String password = request.getParameter("password");

		boolean status = OwnerDao.ownerLogin(email, password);

		if (status) {

			HttpSession session = request.getSession();

			session.setAttribute("sessionEmail", email);
			session.setAttribute("role", "Owner");

			response.sendRedirect(request.getContextPath() + "/owner/owner_home.jsp");

		} else {

			request.setAttribute("errorMessage", "Invalid Email or Password");

			RequestDispatcher rd = request.getRequestDispatcher("/owner/owner_login.jsp");
			rd.forward(request, response);
		}
	}
}