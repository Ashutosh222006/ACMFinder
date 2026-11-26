package acmfinder.servlets.owner;

import java.io.*;
import java.util.*;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

import acmfinder.beans.*;
import acmfinder.dao.*;

@WebServlet("/ViewRooms")
public class ViewRooms extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int id = Integer.parseInt(request.getParameter("id"));

		List<Room> roomList = RoomDao.getRoomsByHostel(id);

		request.setAttribute("roomList", roomList);

		request.setAttribute("hostelId", id);

		RequestDispatcher rd = request.getRequestDispatcher("/owner/my_rooms.jsp");

		rd.forward(request, response);

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		doGet(request, response);

	}

}