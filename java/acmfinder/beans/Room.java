package acmfinder.beans;

import java.sql.*;

public class Room {

	private int roomId;
	private int id;
	private String roomType;
	private int charges;
	private String roomFacilities;
	private String roomVideo;

	// Default Constructor

	public Room() {

	}

	// Parameterized Constructor

	public Room(int roomId, int id, String roomType, int charges, String roomFacilities, String roomVideo) {

		this.roomId = roomId;
		this.id = id;
		this.roomType = roomType;
		this.charges = charges;
		this.roomFacilities = roomFacilities;
		this.roomVideo = roomVideo;
	}

	// Getters

	public int getRoomId() {
		return roomId;
	}

	public int getId() {
		return id;
	}

	public String getRoomType() {
		return roomType;
	}

	public int getCharges() {
		return charges;
	}

	public String getRoomFacilities() {
		return roomFacilities;
	}

	public String getRoomVideo() {
		return roomVideo;
	}

	// Setters

	public void setRoomId(int roomId) {
		this.roomId = roomId;
	}

	public void setId(int id) {
		this.id = id;
	}

	public void setRoomType(String roomType) {
		this.roomType = roomType;
	}

	public void setCharges(int charges) {
		this.charges = charges;
	}

	public void setRoomFacilities(String roomFacilities) {
		this.roomFacilities = roomFacilities;
	}

	public void setRoomVideo(String roomVideo) {
		this.roomVideo = roomVideo;
	}

}