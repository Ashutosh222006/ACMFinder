package acmfinder.database;

import java.sql.*;

public class DBConnection {

	private static Connection con;

	public static Connection createConnection() {

		try {

			if (con == null || con.isClosed()) {

				Class.forName("com.mysql.cj.jdbc.Driver");

				con = DriverManager.getConnection(
						"jdbc:mysql://localhost:3306/acmfinder_db",
						"root",
						"root");

				System.out.println("Database Connected Successfully...");
			}

		} catch (Exception e) {

			e.printStackTrace();
		}

		return con;
	}

	public static void main(String[] args) {

		Connection con = createConnection();

		System.out.println(con);
	}
}