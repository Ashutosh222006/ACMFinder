package acmfinder.dao;

import java.sql.*;

import acmfinder.beans.*;
import acmfinder.database.*;

public class UserDao {

	private static Connection con = DBConnection.createConnection();

	// ---------------- User Registration ----------------

	public static int register(User user) {

		int rowStatus = 0;

		String insertQuery = "insert into user(email,password,name,phone,date) values(?,?,?,?,?)";

		try {

			PreparedStatement ps = con.prepareStatement(insertQuery);

			ps.setString(1, user.getEmail());
			ps.setString(2, user.getPassword());
			ps.setString(3, user.getName());
			ps.setString(4, user.getPhone());
			ps.setDate(5, new Date(System.currentTimeMillis()));

			rowStatus = ps.executeUpdate();

			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return rowStatus;
	}

	// ---------------- User Login ----------------

	public static boolean userLogin(String email, String password) {

		boolean status = false;

		String selectQuery = "select * from user where email=? and password=?";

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

	public static User viewProfile(String email) {

		User user = null;

		String selectQuery = "select * from user where email=?";

		try {

			PreparedStatement ps = con.prepareStatement(selectQuery);

			ps.setString(1, email);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {

				user = new User();

				user.setEmail(rs.getString("email"));
				user.setPassword(rs.getString("password"));
				user.setName(rs.getString("name"));
				user.setPhone(rs.getString("phone"));
				user.setDate(rs.getDate("date"));

			}

			rs.close();
			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return user;
	}

	// ---------------- Update Profile ----------------

	public static int updateProfile(User user) {

		int rowStatus = 0;

		String updateQuery = "update user set name=?,phone=? where email=?";

		try {

			PreparedStatement ps = con.prepareStatement(updateQuery);

			ps.setString(1, user.getName());
			ps.setString(2, user.getPhone());
			ps.setString(3, user.getEmail());

			rowStatus = ps.executeUpdate();

			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return rowStatus;
	}

	// ---------------- Save Feedback ----------------

	public static int saveFeedback(Feedback feedback) {

		int rowStatus = 0;

		String insertQuery = "insert into user_feedback(user_email,rating,remark,date) values(?,?,?,?)";

		try {

			PreparedStatement ps = con.prepareStatement(insertQuery);

			ps.setString(1, feedback.getUserEmail());
			ps.setInt(2, feedback.getRating());
			ps.setString(3, feedback.getRemark());
			ps.setDate(4, new Date(System.currentTimeMillis()));

			rowStatus = ps.executeUpdate();

			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return rowStatus;
	}

}