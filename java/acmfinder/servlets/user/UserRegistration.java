package acmfinder.servlets.user;

import java.io.*;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

import acmfinder.beans.*;
import acmfinder.dao.*;

@WebServlet("/UserRegistration")
public class UserRegistration extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		User user = new User();

		user.setName(request.getParameter("name"));
		user.setPhone(request.getParameter("phone"));
		user.setEmail(request.getParameter("email"));
		user.setPassword(request.getParameter("password"));

		int status = UserDao.register(user);

		if (status > 0) {

			request.setAttribute("success", "Registration Successful.");

		}

		else {

			request.setAttribute("error", "Registration Failed.");

		}

		RequestDispatcher rd = request.getRequestDispatcher("/user/user_registration.jsp");

		rd.forward(request, response);

	}

}