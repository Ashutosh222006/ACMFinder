package acmfinder.servlets.owner;

import java.io.*;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

import acmfinder.beans.*;
import acmfinder.dao.*;

@WebServlet("/OwnerRegistration")
public class OwnerRegistration extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		Owner owner = new Owner();

		owner.setName(request.getParameter("name"));
		owner.setEmail(request.getParameter("email"));
		owner.setPassword(request.getParameter("password"));
		owner.setPhone(request.getParameter("phone"));
		owner.setCity(request.getParameter("city"));

		// Default profile picture
		owner.setProfilePic("default.png");

		int status = OwnerDao.register(owner);

		if (status > 0) {

			request.setAttribute("success", "Registration Successful.");

		}

		else {

			request.setAttribute("error", "Registration Failed.");

		}

		RequestDispatcher rd = request.getRequestDispatcher("/owner/owner_registration.jsp");

		rd.forward(request, response);

	}

}