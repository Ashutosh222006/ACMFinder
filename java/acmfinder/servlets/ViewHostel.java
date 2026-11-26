package acmfinder.servlets;

import java.io.*;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

import acmfinder.beans.*;
import acmfinder.dao.*;

@WebServlet("/ViewHostel")
public class ViewHostel extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int id = Integer.parseInt(request.getParameter("id"));

		HostelPG hostel = HostelDao.getHostelById(id);

		if (hostel != null) {

			request.setAttribute("hostel", hostel);

			RequestDispatcher rd = request.getRequestDispatcher("user/hostel_details.jsp");
			rd.forward(request, response);

		} else {

			request.setAttribute("error", "Hostel not found.");

			RequestDispatcher rd = request.getRequestDispatcher("user/search.jsp");
			rd.forward(request, response);

		}

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		doGet(request, response);

	}

}