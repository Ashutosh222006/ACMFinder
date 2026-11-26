package acmfinder.servlets.owner;

import java.io.*;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

import acmfinder.dao.*;

@WebServlet("/DeleteRoom")
public class DeleteRoom extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int roomId = Integer.parseInt(request.getParameter("roomId"));

		int status = RoomDao.deleteRoom(roomId);

		if (status > 0) {

			response.sendRedirect(request.getContextPath() + "/ViewRooms");

		}

		else {

			request.setAttribute("error", "Unable to delete room.");

			RequestDispatcher rd = request.getRequestDispatcher("/owner/my_rooms.jsp");
			rd.forward(request, response);

		}

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		doGet(request, response);

	}

}