package acmfinder.servlets.user;

import java.io.*;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

import acmfinder.beans.*;
import acmfinder.dao.*;

@WebServlet("/UserFeedback")
public class UserFeedback extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null) {

			request.setAttribute("errorMessage", "Please Login First");

			RequestDispatcher rd = request.getRequestDispatcher("/user/user_login.jsp");
			rd.forward(request, response);

			return;
		}

		String userEmail = (String) session.getAttribute("sessionEmail");

		Feedback feedback = new Feedback();

		feedback.setName(request.getParameter("name"));
		feedback.setUserEmail(userEmail);
		feedback.setRating(Integer.parseInt(request.getParameter("rating")));
		feedback.setRemark(request.getParameter("remark"));
		int status = FeedbackDao.saveFeedback(feedback);

		if (status > 0) {

			request.setAttribute("successMsg", "Thank You For Your Feedback.");

		} else {

			request.setAttribute("errorMessage", "Unable To Submit Feedback.");

		}

		RequestDispatcher rd = request.getRequestDispatcher("/user/user_feedback.jsp");
		rd.forward(request, response);

	}

}