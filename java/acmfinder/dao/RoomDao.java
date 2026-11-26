package acmfinder.dao;

import java.sql.*;
import java.util.*;

import acmfinder.beans.*;
import acmfinder.database.*;

public class RoomDao {

	private static Connection con = DBConnection.createConnection();

	// ---------------- Add Room ----------------

	public static int addRoom(Room room) {

		int rowStatus = 0;

		String insertQuery = "insert into room_details(id,room_type,charges,room_facilities,room_video) values(?,?,?,?,?)";

		try {

			PreparedStatement ps = con.prepareStatement(insertQuery);

			ps.setInt(1, room.getId());
			ps.setString(2, room.getRoomType());
			ps.setInt(3, room.getCharges());
			ps.setString(4, room.getRoomFacilities());
			ps.setString(5, room.getRoomVideo());

			rowStatus = ps.executeUpdate();

			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return rowStatus;
	}

	// ---------------- View Rooms ----------------

	public static List<Room> getRoomsByHostel(int id) {

		List<Room> roomList = new ArrayList<>();

		String selectQuery = "select * from room_details where id=? order by room_id desc";

		try {

			PreparedStatement ps = con.prepareStatement(selectQuery);

			ps.setInt(1, id);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				Room room = new Room();

				room.setRoomId(rs.getInt("room_id"));
				room.setId(rs.getInt("id"));
				room.setRoomType(rs.getString("room_type"));
				room.setCharges(rs.getInt("charges"));
				room.setRoomFacilities(rs.getString("room_facilities"));
				room.setRoomVideo(rs.getString("room_video"));

				roomList.add(room);
			}

			rs.close();
			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return roomList;
	}

	// ---------------- Get Room By Id ----------------

	public static Room getRoomById(int roomId) {

		Room room = null;

		String selectQuery = "select * from room_details where room_id=?";

		try {

			PreparedStatement ps = con.prepareStatement(selectQuery);

			ps.setInt(1, roomId);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {

				room = new Room();

				room.setRoomId(rs.getInt("room_id"));
				room.setId(rs.getInt("id"));
				room.setRoomType(rs.getString("room_type"));
				room.setCharges(rs.getInt("charges"));
				room.setRoomFacilities(rs.getString("room_facilities"));
				room.setRoomVideo(rs.getString("room_video"));
			}

			rs.close();
			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return room;
	}

	// ---------------- Update Room ----------------

	public static int updateRoom(Room room) {

		int rowStatus = 0;

		String updateQuery = "update room_details set room_type=?,charges=?,room_facilities=?,room_video=? where room_id=?";

		try {

			PreparedStatement ps = con.prepareStatement(updateQuery);

			ps.setString(1, room.getRoomType());
			ps.setInt(2, room.getCharges());
			ps.setString(3, room.getRoomFacilities());
			ps.setString(4, room.getRoomVideo());
			ps.setInt(5, room.getRoomId());

			rowStatus = ps.executeUpdate();

			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return rowStatus;
	}

	// ---------------- Delete Room ----------------

	public static int deleteRoom(int roomId) {

		int rowStatus = 0;

		String deleteQuery = "delete from room_details where room_id=?";

		try {

			PreparedStatement ps = con.prepareStatement(deleteQuery);

			ps.setInt(1, roomId);

			rowStatus = ps.executeUpdate();

			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return rowStatus;
	}

}