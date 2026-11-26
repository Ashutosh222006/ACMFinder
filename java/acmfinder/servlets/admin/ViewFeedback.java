package acmfinder.servlets.admin;

import java.io.IOException;
import java.util.List;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import acmfinder.beans.Feedback;
import acmfinder.dao.FeedbackDao;

@WebServlet("/ViewFeedback")
public class ViewFeedback extends HttpServlet {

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

        List<Feedback> feedbackList = FeedbackDao.getAllFeedback();

        request.setAttribute("feedbackList", feedbackList);

        RequestDispatcher rd =
                request.getRequestDispatcher("/admin/all_feedback.jsp");

        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}