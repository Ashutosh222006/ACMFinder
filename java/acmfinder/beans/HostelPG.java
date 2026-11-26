package acmfinder.beans;

import java.sql.*;

public class HostelPG {

	private int id;
	private String ownerEmail;
	private String name;
	private String phone;
	private String city;
	private String address;
	private String type;
	private String pic;
	private String facilities;
	private String aboutRooms;
	private String status;
	private Date date;
	private int charges;

	public int getCharges() {
		return charges;
	}

	public void setCharges(int charges) {
		this.charges = charges;
	}
	// Default Constructor

	public HostelPG() {

	}

	// Parameterized Constructor

	public HostelPG(int id, String ownerEmail, String name, String phone, String city, String address, String type,
			String pic, String facilities, String aboutRooms, String status, Date date) {

		this.id = id;
		this.ownerEmail = ownerEmail;
		this.name = name;
		this.phone = phone;
		this.city = city;
		this.address = address;
		this.type = type;
		this.pic = pic;
		this.facilities = facilities;
		this.aboutRooms = aboutRooms;
		this.status = status;
		this.date = date;
	}

	// Getters

	public int getId() {
		return id;
	}

	public String getOwnerEmail() {
		return ownerEmail;
	}

	public String getName() {
		return name;
	}

	public String getPhone() {
		return phone;
	}

	public String getCity() {
		return city;
	}

	public String getAddress() {
		return address;
	}

	public String getType() {
		return type;
	}

	public String getPic() {
		return pic;
	}

	public String getFacilities() {
		return facilities;
	}

	public String getAboutRooms() {
		return aboutRooms;
	}

	public String getStatus() {
		return status;
	}

	public Date getDate() {
		return date;
	}

	// Setters

	public void setId(int id) {
		this.id = id;
	}

	public void setOwnerEmail(String ownerEmail) {
		this.ownerEmail = ownerEmail;
	}

	public void setName(String name) {
		this.name = name;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public void setCity(String city) {
		this.city = city;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public void setType(String type) {
		this.type = type;
	}

	public void setPic(String pic) {
		this.pic = pic;
	}

	public void setFacilities(String facilities) {
		this.facilities = facilities;
	}

	public void setAboutRooms(String aboutRooms) {
		this.aboutRooms = aboutRooms;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public void setDate(Date date) {
		this.date = date;
	}

}