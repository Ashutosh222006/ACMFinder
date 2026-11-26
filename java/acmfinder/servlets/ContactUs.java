package acmfinder.servlets;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

import acmfinder.beans.*;
import acmfinder.dao.*;

@WebServlet("/ContactUs")
public class ContactUs extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		Contact contact = new Contact();

		contact.setName(request.getParameter("name"));
		contact.setEmail(request.getParameter("email"));
		contact.setPhone(request.getParameter("phone"));
		contact.setQuestion(request.getParameter("question"));

		int status = ContactDao.saveContact(contact);

		if (status > 0) {

			request.setAttribute("success", "Thank you for contacting us.");

		} else {

			request.setAttribute("error", "Something went wrong. Please try again.");

		}

		RequestDispatcher rd = request.getRequestDispatcher("jsp/contact_us.jsp");
		rd.forward(request, response);

	}

}