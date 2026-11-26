package acmfinder.dao;

import java.sql.*;

import acmfinder.beans.*;
import acmfinder.database.*;

public class CommonDao {

	private static Connection con = DBConnection.createConnection();

	// ---------------- Save Contact ----------------

	public static int saveContact(Contact contact) {

		int rowStatus = 0;

		String insertQuery = "insert into contact(name,email,phone,question,date) values(?,?,?,?,?)";

		try {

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

}