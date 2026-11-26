package acmfinder.dao;

import java.sql.*;
import java.sql.Date;
import java.util.*;

import acmfinder.beans.*;
import acmfinder.database.*;

public class ContactDao {

	// ---------------- Save Contact ----------------

	public static int saveContact(Contact contact) {

		int rowStatus = 0;

		String insertQuery = "insert into contact(name,email,phone,question,date) values(?,?,?,?,?)";

		try {

			Connection con = DBConnection.createConnection();

			PreparedStatement ps = con.prepareStatement(insertQuery);

			ps.setString(1, contact.getName());
			ps.setString(2, contact.getEmail());
			ps.setString(3, contact.getPhone());
			ps.setString(4, contact.getQuestion());
			ps.setDate(5, new Date(System.currentTimeMillis()));

			rowStatus = ps.executeUpdate();

			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return rowStatus;
	}

	// ---------------- Get All Contacts ----------------

	public static List<Contact> getAllContacts() {

		List<Contact> contactList = new ArrayList<>();

		String selectQuery = "select * from contact order by date desc";

		try {

			Connection con = DBConnection.createConnection();

			PreparedStatement ps = con.prepareStatement(selectQuery);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

			    Contact contact = new Contact();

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
	public static int getTotalContacts() {

		int count = 0;

		try {

			Connection con = DBConnection.createConnection();

			PreparedStatement ps = con.prepareStatement(
					"select count(*) from contact");

			ResultSet rs = ps.executeQuery();

			if(rs.next()){

				count = rs.getInt(1);

			}

			rs.close();
			ps.close();

		}

		catch(SQLException e){

			e.printStackTrace();

		}

		return count;

	}
}