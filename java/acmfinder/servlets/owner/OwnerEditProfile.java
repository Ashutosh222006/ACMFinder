package acmfinder.servlets.owner;

import java.io.*;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

import acmfinder.beans.*;
import acmfinder.dao.*;

@WebServlet("/OwnerEditProfile")
public class OwnerEditProfile extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		String email = (String) session.getAttribute("owner");

		Owner owner = new Owner();

		owner.setEmail(email);
		owner.setName(request.getParameter("name"));
		owner.setPhone(request.getParameter("phone"));
		owner.setCity(request.getParameter("city"));
		owner.setProfilePic(request.getParameter("profilePic"));

		int status = OwnerDao.updateProfile(owner);

		if (status > 0) {

			response.sendRedirect(request.getContextPath()
					+ "/owner/owner_profile.jsp?success=Profile Updated Successfully");

		}

		else {

			request.setAttribute("error", "Unable to update profile.");

			RequestDispatcher rd = request.getRequestDispatcher("/owner/edit_profile.jsp");
			rd.forward(request, response);

		}

	}

}