package acmfinder.dao;

import java.sql.*;
import java.sql.Date;
import java.util.*;

import acmfinder.beans.*;
import acmfinder.database.*;

public class QueryDao {

	private static Connection con = DBConnection.createConnection();

	// ---------------- Save Query ----------------

	public static int saveQuery(Query query) {

		int rowStatus = 0;

		String insertQuery = "insert into query(user_email,owner_email,question,reply,date) values(?,?,?,?,?)";

		try {

			PreparedStatement ps = con.prepareStatement(insertQuery);

			ps.setString(1, query.getUserEmail());
			ps.setString(2, query.getOwnerEmail());
			ps.setString(3, query.getQuestion());
			ps.setString(4, query.getReply());
			ps.setDate(5, new Date(System.currentTimeMillis()));

			rowStatus = ps.executeUpdate();

			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return rowStatus;
	}

	// ---------------- Get All Queries ----------------

	public static List<Query> getAllQueries() {

		List<Query> queryList = new ArrayList<>();

		String selectQuery = "select * from query order by date desc";

		try {

			PreparedStatement ps = con.prepareStatement(selectQuery);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				Query query = new Query();

				query.setQueryId(rs.getInt("query_id"));
				query.setUserEmail(rs.getString("user_email"));
				query.setOwnerEmail(rs.getString("owner_email"));
				query.setQuestion(rs.getString("question"));
				query.setReply(rs.getString("reply"));
				query.setDate(rs.getDate("date"));

				queryList.add(query);
			}

			rs.close();
			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return queryList;
	}

	// ---------------- Reply Query ----------------

	public static int replyQuery(int queryId, String reply) {

		int rowStatus = 0;

		String updateQuery = "update query set reply=? where query_id=?";

		try {

			PreparedStatement ps = con.prepareStatement(updateQuery);

			ps.setString(1, reply);
			ps.setInt(2, queryId);

			rowStatus = ps.executeUpdate();

			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return rowStatus;
	}

	public static int getTotalQueries() {

		int count = 0;

		try {

			PreparedStatement ps = con.prepareStatement("select count(*) from query");

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {

				count = rs.getInt(1);

			}

			rs.close();
			ps.close();

		}

		catch (SQLException e) {

			e.printStackTrace();

		}

		return count;

	}
}