package acmfinder.servlets.owner;

import java.io.*;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

import acmfinder.beans.*;
import acmfinder.dao.*;

@WebServlet("/EditRoom")
public class EditRoom extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int roomId = Integer.parseInt(request.getParameter("roomId"));

		Room room = RoomDao.getRoomById(roomId);

		if (room != null) {

			request.setAttribute("room", room);

			RequestDispatcher rd = request.getRequestDispatcher("/owner/edit_room.jsp");
			rd.forward(request, response);

		}

		else {

			request.setAttribute("error", "Room not found.");

			RequestDispatcher rd = request.getRequestDispatcher("/ViewRooms");
			rd.forward(request, response);

		}

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		doGet(request, response);

	}

}