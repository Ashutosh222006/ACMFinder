package acmfinder.servlets.user;

import java.io.*;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

import acmfinder.beans.*;
import acmfinder.dao.*;

@WebServlet("/PostQuery")
public class PostQuery extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		String userEmail = (String) session.getAttribute("user");

		Query query = new Query();

		query.setUserEmail(userEmail);
		query.setOwnerEmail(request.getParameter("ownerEmail"));
		query.setQuestion(request.getParameter("question"));
		query.setReply("");

		int status = QueryDao.saveQuery(query);

		if (status > 0) {

			request.setAttribute("success", "Query Submitted Successfully.");

		}

		else {

			request.setAttribute("error", "Unable to submit query.");

		}

		RequestDispatcher rd = request.getRequestDispatcher("/user/hostel_details.jsp");

		rd.forward(request, response);

	}

}