package acmfinder.servlets.owner;

import java.io.IOException;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/OwnerLogOut")
public class OwnerLogOut extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		doPost(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession hs = request.getSession(false);

		if (hs != null) {

			hs.removeAttribute("sessionEmail");
			hs.removeAttribute("role");

			hs.invalidate();
		}

		request.setAttribute("errorMessage", "Logout Successfully");

		RequestDispatcher rd = request.getRequestDispatcher("/owner/owner_login.jsp");
		rd.forward(request, response);
	}
}