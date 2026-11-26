package acmfinder.servlets.admin;

import java.io.*;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

import acmfinder.dao.*;

@WebServlet("/VerifyHostel")
public class VerifyHostel extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int id = Integer.parseInt(request.getParameter("id"));
		String status = request.getParameter("status");

		int rowStatus = HostelDao.verifyHostel(id, status);

		if (rowStatus > 0) {

			response.sendRedirect(request.getContextPath() + "/admin/verify_hostels.jsp");

		} else {

			request.setAttribute("error", "Unable to verify hostel.");

			RequestDispatcher rd = request.getRequestDispatcher("/admin/verify_hostels.jsp");
			rd.forward(request, response);

		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		doGet(request, response);

	}

}

//<a href="${pageContext.request.contextPath}/VerifyHostel?id=${hostel.id}&status=Approved">
//Approve
//</a>
//
//<a href="${pageContext.request.contextPath}/VerifyHostel?id=${hostel.id}&status=Rejected">
//Reject
//</a>
