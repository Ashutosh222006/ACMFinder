package acmfinder.servlets.admin;
import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import acmfinder.beans.HostelPG;
import acmfinder.dao.HostelDao;

@WebServlet("/ViewVerifyHostels")
public class ViewVerifyHostels extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null
				|| session.getAttribute("sessionEmail") == null
				|| !"Admin".equals(session.getAttribute("role"))) {

			response.sendRedirect(request.getContextPath() + "/admin/admin_login.jsp");
			return;
		}

		List<HostelPG> hostelList = HostelDao.getPendingHostels();

		request.setAttribute("hostelList", hostelList);

		RequestDispatcher rd =
				request.getRequestDispatcher("/admin/verify_hostels.jsp");

		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		doGet(request, response);
	}
}