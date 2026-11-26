package acmfinder.servlets.admin;

import java.io.IOException;
import java.util.List;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import acmfinder.beans.Query;
import acmfinder.dao.QueryDao;

@WebServlet("/ViewQueries")
public class ViewQueries extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request,
			HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null
				|| session.getAttribute("sessionEmail") == null
				|| !"Admin".equals(session.getAttribute("role"))) {

			response.sendRedirect(request.getContextPath()
					+ "/admin/admin_login.jsp");
			return;
		}

		List<Query> queryList = QueryDao.getAllQueries();

		request.setAttribute("queryList", queryList);

		RequestDispatcher rd =
				request.getRequestDispatcher("/admin/all_queries.jsp");

		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request,
			HttpServletResponse response)
			throws ServletException, IOException {

		doGet(request, response);
	}
}