package acmfinder.servlets.owner;

import java.io.*;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

import acmfinder.beans.*;
import acmfinder.dao.*;

@WebServlet("/AddRoom")
public class AddRoom extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int id = Integer.parseInt(request.getParameter("id"));

		Room room = new Room();

		room.setId(id);
		room.setRoomType(request.getParameter("roomType"));
		room.setCharges(Integer.parseInt(request.getParameter("charges")));
		room.setRoomFacilities(request.getParameter("roomFacilities"));
		room.setRoomVideo(request.getParameter("roomVideo"));

		int status = RoomDao.addRoom(room);

		if (status > 0) {

			response.sendRedirect(request.getContextPath()
					+ "/owner/add_room.jsp?success=Room Added Successfully");

		} else {

			request.setAttribute("error", "Unable to Add Room.");

			RequestDispatcher rd = request.getRequestDispatcher("/owner/add_room.jsp");
			rd.forward(request, response);

		}

	}

}