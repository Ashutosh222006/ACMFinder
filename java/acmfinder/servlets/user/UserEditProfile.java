package acmfinder.servlets.user;

import java.io.*;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

import acmfinder.beans.*;
import acmfinder.dao.*;

@WebServlet("/UserEditProfile")
public class UserEditProfile extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		String email = (String) session.getAttribute("user");

		User user = new User();

		user.setEmail(email);
		user.setName(request.getParameter("name"));
		user.setPhone(request.getParameter("phone"));

		int status = UserDao.updateProfile(user);

		if (status > 0) {

			response.sendRedirect(request.getContextPath()
					+ "/user/user_profile.jsp?success=Profile Updated Successfully");

		}

		else {

			request.setAttribute("error", "Unable to update profile.");

			RequestDispatcher rd = request.getRequestDispatcher("/user/edit_profile.jsp");

			rd.forward(request, response);

		}

	}

}