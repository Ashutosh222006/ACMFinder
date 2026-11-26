package acmfinder.dao;

import java.sql.*;
import java.sql.Date;
import java.util.*;

import acmfinder.beans.*;
import acmfinder.database.*;

public class FeedbackDao {

	private static Connection con = DBConnection.createConnection();

	// ---------------- Save Feedback ----------------

	public static int saveFeedback(Feedback feedback) {

		int rowStatus = 0;

		Connection con = DBConnection.createConnection();

		String insertQuery =
		"insert into user_feedback(name,email,date,remark,rating) values(?,?,?,?,?)";

		try {

			PreparedStatement ps = con.prepareStatement(insertQuery);

			ps.setString(1, feedback.getName());
			ps.setString(2, feedback.getUserEmail());
			ps.setDate(3, new java.sql.Date(System.currentTimeMillis()));
			ps.setString(4, feedback.getRemark());
			ps.setInt(5, feedback.getRating());

			rowStatus = ps.executeUpdate();

			ps.close();

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return rowStatus;
	}

	// ---------------- Get All Feedback ----------------

	public static List<Feedback> getAllFeedback() {

		List<Feedback> feedbackList = new ArrayList<>();

		String selectQuery = "select * from user_feedback order by date desc";

		try {

			PreparedStatement ps = con.prepareStatement(selectQuery);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

			    Feedback feedback = new Feedback();

			    feedback.setName(rs.getString("name"));
			    feedback.setUserEmail(rs.getString("email"));
			    feedback.setRemark(rs.getString("remark"));
			    feedback.setRating(rs.getInt("rating"));
			    feedback.setDate(rs.getDate("date"));

			    feedbackList.add(feedback);
			}

			rs.close();
			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return feedbackList;
	}
	public static int getTotalFeedbacks() {

		int count = 0;

		try {

			PreparedStatement ps = con.prepareStatement(
					"select count(*) from user_feedback");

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