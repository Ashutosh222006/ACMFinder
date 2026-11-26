package acmfinder.servlets.owner;

import java.io.*;
import java.util.*;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

import acmfinder.beans.*;
import acmfinder.dao.*;

@WebServlet("/ViewMyHostels")
public class ViewMyHostels extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		String ownerEmail = (String) session.getAttribute("owner");

		List<HostelPG> hostelList = HostelDao.getOwnerHostels(ownerEmail);

		request.setAttribute("hostelList", hostelList);

		RequestDispatcher rd = request.getRequestDispatcher("/owner/my_hostels.jsp");

		rd.forward(request, response);

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		doGet(request, response);

	}

}