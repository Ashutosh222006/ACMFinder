package acmfinder.servlets;

import java.io.*;
import java.util.*;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

import acmfinder.beans.*;
import acmfinder.dao.*;

@WebServlet("/SearchHostel")
public class SearchHostel extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String city = request.getParameter("city");
		String type = request.getParameter("type");
		String keyword = request.getParameter("keyword");

		List<HostelPG> hostelList = HostelDao.searchHostels(city, type, keyword);

		request.setAttribute("hostelList", hostelList);

		RequestDispatcher rd = request.getRequestDispatcher("user/search.jsp");
		rd.forward(request, response);

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		doGet(request, response);

	}

}