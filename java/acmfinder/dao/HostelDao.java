package acmfinder.dao;

import java.sql.*;
import java.sql.Date;
import java.util.*;

import acmfinder.beans.*;
import acmfinder.database.*;

public class HostelDao {

	private static Connection con = DBConnection.createConnection();

	// ---------------- Add Hostel ----------------

	public static int addHostel(HostelPG hostel) {

		int rowStatus = 0;

		String insertQuery = "insert into hostel_pg_details(owner_email,name,phone,city,address,type,pic,facilities,about_rooms,status,date) values(?,?,?,?,?,?,?,?,?,?,?)";

		try {

			PreparedStatement ps = con.prepareStatement(insertQuery);

			ps.setString(1, hostel.getOwnerEmail());
			ps.setString(2, hostel.getName());
			ps.setString(3, hostel.getPhone());
			ps.setString(4, hostel.getCity());
			ps.setString(5, hostel.getAddress());
			ps.setString(6, hostel.getType());
			ps.setString(7, hostel.getPic());
			ps.setString(8, hostel.getFacilities());
			ps.setString(9, hostel.getAboutRooms());
			ps.setString(10, hostel.getStatus());
			ps.setDate(11, new Date(System.currentTimeMillis()));

			rowStatus = ps.executeUpdate();

			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return rowStatus;
	}

	// ---------------- View Owner Hostels ----------------

	public static List<HostelPG> getOwnerHostels(String ownerEmail) {

		List<HostelPG> hostelList = new ArrayList<>();

		String selectQuery = "select * from hostel_pg_details where owner_email=? order by id desc";

		try {

			PreparedStatement ps = con.prepareStatement(selectQuery);

			ps.setString(1, ownerEmail);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				HostelPG hostel = new HostelPG();

				hostel.setId(rs.getInt("id"));
				hostel.setOwnerEmail(rs.getString("owner_email"));
				hostel.setName(rs.getString("name"));
				hostel.setPhone(rs.getString("phone"));
				hostel.setCity(rs.getString("city"));
				hostel.setAddress(rs.getString("address"));
				hostel.setType(rs.getString("type"));
				hostel.setPic(rs.getString("pic"));
				hostel.setFacilities(rs.getString("facilities"));
				hostel.setAboutRooms(rs.getString("about_rooms"));
				hostel.setStatus(rs.getString("status"));
				hostel.setDate(rs.getDate("date"));

				hostelList.add(hostel);
			}

			rs.close();
			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return hostelList;
	}

	// ---------------- Get Hostel By Id ----------------

	public static HostelPG getHostelById(int id) {

		HostelPG hostel = null;

		String selectQuery = "select * from hostel_pg_details where id=?";

		try {

			PreparedStatement ps = con.prepareStatement(selectQuery);

			ps.setInt(1, id);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {

				hostel = new HostelPG();

				hostel.setId(rs.getInt("id"));
				hostel.setOwnerEmail(rs.getString("owner_email"));
				hostel.setName(rs.getString("name"));
				hostel.setPhone(rs.getString("phone"));
				hostel.setCity(rs.getString("city"));
				hostel.setAddress(rs.getString("address"));
				hostel.setType(rs.getString("type"));
				hostel.setPic(rs.getString("pic"));
				hostel.setFacilities(rs.getString("facilities"));
				hostel.setAboutRooms(rs.getString("about_rooms"));
				hostel.setStatus(rs.getString("status"));
				hostel.setDate(rs.getDate("date"));
			}

			rs.close();
			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return hostel;
	}

	// ---------------- Update Hostel ----------------

	public static int updateHostel(HostelPG hostel) {

		int rowStatus = 0;

		String updateQuery = "update hostel_pg_details set name=?,phone=?,city=?,address=?,type=?,pic=?,facilities=?,about_rooms=?,status=? where id=?";

		try {

			PreparedStatement ps = con.prepareStatement(updateQuery);

			ps.setString(1, hostel.getName());
			ps.setString(2, hostel.getPhone());
			ps.setString(3, hostel.getCity());
			ps.setString(4, hostel.getAddress());
			ps.setString(5, hostel.getType());
			ps.setString(6, hostel.getPic());
			ps.setString(7, hostel.getFacilities());
			ps.setString(8, hostel.getAboutRooms());
			ps.setString(9, hostel.getStatus());
			ps.setInt(10, hostel.getId());

			rowStatus = ps.executeUpdate();

			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return rowStatus;
	}

	// ---------------- Delete Hostel ----------------

	public static int deleteHostel(int id) {

		int rowStatus = 0;

		String deleteQuery = "delete from hostel_pg_details where id=?";

		try {

			PreparedStatement ps = con.prepareStatement(deleteQuery);

			ps.setInt(1, id);

			rowStatus = ps.executeUpdate();

			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return rowStatus;
	}

	public static List<HostelPG> searchHostels(String city, String type, String keyword) {

		List<HostelPG> hostelList = new ArrayList<>();

		String selectQuery = "select * from hostel_pg_details "
				+ "where city like ? and type like ? "
				+ "and (name like ? or address like ? or facilities like ?) "
				+ "and status='Approved' order by id desc";

		try {

			PreparedStatement ps = con.prepareStatement(selectQuery);

			ps.setString(1, "%" + city + "%");
			ps.setString(2, "%" + type + "%");
			ps.setString(3, "%" + keyword + "%");
			ps.setString(4, "%" + keyword + "%");
			ps.setString(5, "%" + keyword + "%");

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				HostelPG hostel = new HostelPG();

				hostel.setId(rs.getInt("id"));
				hostel.setOwnerEmail(rs.getString("owner_email"));
				hostel.setName(rs.getString("name"));
				hostel.setPhone(rs.getString("phone"));
				hostel.setCity(rs.getString("city"));
				hostel.setAddress(rs.getString("address"));
				hostel.setType(rs.getString("type"));
				hostel.setPic(rs.getString("pic"));
				hostel.setFacilities(rs.getString("facilities"));
				hostel.setAboutRooms(rs.getString("about_rooms"));
				hostel.setStatus(rs.getString("status"));
				hostel.setDate(rs.getDate("date"));

				hostelList.add(hostel);
			}

			rs.close();
			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return hostelList;
	}

	// ---------------- Verify Hostel ----------------

	public static int verifyHostel(int id, String status) {

		int rowStatus = 0;

		String updateQuery = "update hostel_pg_details set status=? where id=?";

		try {

			PreparedStatement ps = con.prepareStatement(updateQuery);

			ps.setString(1, status);
			ps.setInt(2, id);

			rowStatus = ps.executeUpdate();

			ps.close();

		}

		catch (SQLException se) {
			se.printStackTrace();
		}

		return rowStatus;
	}



//---------------- Total Hostels ----------------

public static int getTotalHostels() {

	int count = 0;

	try {

		PreparedStatement ps = con.prepareStatement(
				"select count(*) from hostel_pg_details");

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

//---------------- Approved Hostels ----------------

public static int getApprovedHostels() {

	int count = 0;

	try {

		PreparedStatement ps = con.prepareStatement(
				"select count(*) from hostel_pg_details where status='Approved'");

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

public static List<HostelPG> getAllHostels() {

    List<HostelPG> hostelList = new ArrayList<>();

    String sql = "select * from hostel_pg_details order by id desc";

    try {

        PreparedStatement ps = con.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        while (rs.next()) {

            HostelPG hostel = new HostelPG();

            hostel.setId(rs.getInt("id"));
            hostel.setOwnerEmail(rs.getString("owner_email"));
            hostel.setName(rs.getString("name"));
            hostel.setPhone(rs.getString("phone"));
            hostel.setCity(rs.getString("city"));
            hostel.setAddress(rs.getString("address"));
            hostel.setType(rs.getString("type"));
            hostel.setPic(rs.getString("pic"));
            hostel.setFacilities(rs.getString("facilities"));
            hostel.setAboutRooms(rs.getString("about_rooms"));
            hostel.setStatus(rs.getString("status"));
            hostel.setDate(rs.getDate("date"));

            hostelList.add(hostel);
        }

        rs.close();
        ps.close();

    } catch (SQLException e) {

        e.printStackTrace();
    }

    return hostelList;
}

public static List<HostelPG> getPendingHostels() {

    List<HostelPG> hostelList = new ArrayList<>();

    String sql =
            "select * from hostel_pg_details where status='Pending' order by id desc";

    try {

        PreparedStatement ps = con.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        while (rs.next()) {

            HostelPG hostel = new HostelPG();

            hostel.setId(rs.getInt("id"));
            hostel.setOwnerEmail(rs.getString("owner_email"));
            hostel.setName(rs.getString("name"));
            hostel.setPhone(rs.getString("phone"));
            hostel.setCity(rs.getString("city"));
            hostel.setAddress(rs.getString("address"));
            hostel.setType(rs.getString("type"));
            hostel.setPic(rs.getString("pic"));
            hostel.setFacilities(rs.getString("facilities"));
            hostel.setAboutRooms(rs.getString("about_rooms"));
            hostel.setStatus(rs.getString("status"));
            hostel.setDate(rs.getDate("date"));

            hostelList.add(hostel);
        }

        rs.close();
        ps.close();

    } catch (SQLException e) {

        e.printStackTrace();
    }

    return hostelList;
}
}

