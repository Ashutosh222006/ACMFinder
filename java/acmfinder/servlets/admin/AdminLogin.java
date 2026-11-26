package acmfinder.servlets.admin;

import java.io.*;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

import acmfinder.dao.*;

@WebServlet("/AdminLogin")
public class AdminLogin extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String email = request.getParameter("email");
		String password = request.getParameter("password");

		if(email.equals("admin@gmail.com") && password.equals("0123"))
		{
		    HttpSession session = request.getSession();

		    session.setAttribute("sessionEmail", email);
		    session.setAttribute("role", "Admin");

		    response.sendRedirect(request.getContextPath()+"/admin/admin_home.jsp");
		}
		else
		{
		    request.setAttribute("errorMessage","Invalid Email or Password");

		    RequestDispatcher rd = request.getRequestDispatcher("/admin/admin_login.jsp");
		    rd.forward(request,response);
		}
	}
}