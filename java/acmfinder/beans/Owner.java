package acmfinder.beans;

import java.sql.*;

public class Owner {

	private String email;
	private String password;
	private String name;
	private String profilePic;
	private String phone;
	private String city;
	private Date date;

	public Owner() {
	}

	public Owner(String email, String password, String name, String profilePic, String phone, String city, Date date) {
		this.email = email;
		this.password = password;
		this.name = name;
		this.profilePic = profilePic;
		this.phone = phone;
		this.city = city;
		this.date = date;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getProfilePic() {
		return profilePic;
	}

	public void setProfilePic(String profilePic) {
		this.profilePic = profilePic;
	}

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public String getCity() {
		return city;
	}

	public void setCity(String city) {
		this.city = city;
	}

	public Date getDate() {
		return date;
	}

	public void setDate(Date date) {
		this.date = date;
	}

}