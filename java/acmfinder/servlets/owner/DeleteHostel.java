package acmfinder.servlets.owner;

import java.io.*;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

import acmfinder.dao.*;

@WebServlet("/owner/DeleteHostel")
public class DeleteHostel extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int id = Integer.parseInt(request.getParameter("id"));

		int status = HostelDao.deleteHostel(id);

		if (status > 0) {

			response.sendRedirect(request.getContextPath() + "/ViewMyHostels");

		}

		else {

			request.setAttribute("error", "Unable to delete hostel.");

			RequestDispatcher rd = request.getRequestDispatcher("/owner/my_hostels.jsp");
			rd.forward(request, response);

		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		doGet(request, response);

	}

}