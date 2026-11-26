package acmfinder.servlets.owner;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import acmfinder.beans.HostelPG;
import acmfinder.dao.HostelDao;

@WebServlet("/AddHostel")
public class AddHostel extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		// Check Login
		if (session == null
				|| session.getAttribute("sessionEmail") == null
				|| !"Owner".equals(session.getAttribute("role"))) {

			response.sendRedirect(request.getContextPath() + "/owner/owner_login.jsp");
			return;
		}

		String ownerEmail = (String) session.getAttribute("sessionEmail");

		HostelPG hostel = new HostelPG();

		hostel.setOwnerEmail(ownerEmail);
		hostel.setName(request.getParameter("name"));
		hostel.setPhone(request.getParameter("phone"));
		hostel.setCity(request.getParameter("city"));
		hostel.setAddress(request.getParameter("address"));
		hostel.setType(request.getParameter("type"));
		hostel.setPic(request.getParameter("pic"));
		hostel.setFacilities(request.getParameter("facilities"));
		hostel.setAboutRooms(request.getParameter("aboutRooms"));
		hostel.setStatus("Pending");

		int status = HostelDao.addHostel(hostel);

		if (status > 0) {

			response.sendRedirect(
					request.getContextPath()
							+ "/owner/add_hostel.jsp?success=Hostel Added Successfully");

		} else {

			request.setAttribute("error", "Unable to Add Hostel.");

			RequestDispatcher rd =
					request.getRequestDispatcher("/owner/add_hostel.jsp");

			rd.forward(request, response);
		}
	}
}