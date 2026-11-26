package acmfinder.dao;

import java.sql.*;

import acmfinder.beans.*;
import acmfinder.database.*;

public class OwnerDao {

	private static Connection con = DBConnection.createConnection();

	// ---------------- Owner Registration ----------------

	public static int register(Owner owner) {

		int rowStatus = 0;

		String insertQuery = "insert into owner(email,password,name,profile_pic,phone,city,date) values(?,?,?,?,?,?,?)";

		try {

			PreparedStatement ps = con.prepareStatement(insertQuery);

			ps.setString(1, owner.getEmail());
			ps.setString(2, owner.getPassword());
			ps.setString(3, owner.getName());
			ps.setString(4, owner.getProfilePic());
			ps.setString(5, owner.getPhone());
			ps.setString(6, owner.getCity());
			ps.setDate(7, new Date(System.currentTimeMillis()));

			rowStatus = ps.executeUpdate();

			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return rowStatus;
	}

	// ---------------- Owner Login ----------------

	public static boolean ownerLogin(String email, String password) {

		boolean status = false;

		String selectQuery = "select * from owner where email=? and password=?";

		try {

			PreparedStatement ps = con.prepareStatement(selectQuery);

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

	// ---------------- View Profile ----------------

	public static Owner viewProfile(String email) {

		Owner owner = null;

		String selectQuery = "select * from owner where email=?";

		try {

			PreparedStatement ps = con.prepareStatement(selectQuery);

			ps.setString(1, email);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {

				owner = new Owner();

				owner.setEmail(rs.getString("email"));
				owner.setPassword(rs.getString("password"));
				owner.setName(rs.getString("name"));
				owner.setProfilePic(rs.getString("profile_pic"));
				owner.setPhone(rs.getString("phone"));
				owner.setCity(rs.getString("city"));
				owner.setDate(rs.getDate("date"));
			}

			rs.close();
			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return owner;
	}

	// ---------------- Update Profile ----------------

	public static int updateProfile(Owner owner) {

		int rowStatus = 0;

		String updateQuery = "update owner set name=?,profile_pic=?,phone=?,city=? where email=?";

		try {

			PreparedStatement ps = con.prepareStatement(updateQuery);

			ps.setString(1, owner.getName());
			ps.setString(2, owner.getProfilePic());
			ps.setString(3, owner.getPhone());
			ps.setString(4, owner.getCity());
			ps.setString(5, owner.getEmail());

			rowStatus = ps.executeUpdate();

			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return rowStatus;
	}

}