package acmfinder.dao;

import java.sql.*;
import java.util.*;

import acmfinder.beans.*;
import acmfinder.database.*;

public class AdminDao {

	private static Connection con = DBConnection.createConnection();

	// ------------------ Admin Login ------------------

	public static boolean login(String email, String password) {

		boolean status = false;

		String loginQuery = "select * from admin where email=? and password=?";

		try {

			PreparedStatement ps = con.prepareStatement(loginQuery);

			ps.setString(1, email);
			ps.setString(2, password);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				status = true;
			}

			rs.close();
			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return status;
	}

	// ------------------ Get All Contacts ------------------

	public static List<Contact> allContacts() {

		List<Contact> contactList = new ArrayList<>();

		String selectQuery = "select * from contact order by date desc";

		try {

			PreparedStatement ps = con.prepareStatement(selectQuery);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				Contact contact = new Contact();

				contact.setContactId(rs.getInt("contact_id"));
				contact.setName(rs.getString("name"));
				contact.setEmail(rs.getString("email"));
				contact.setPhone(rs.getString("phone"));
				contact.setQuestion(rs.getString("question"));
				contact.setDate(rs.getDate("date"));

				contactList.add(contact);
			}

			rs.close();
			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return contactList;
	}

}