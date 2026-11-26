package acmfinder.beans;

import java.sql.*;

public class User {

	private String email;
	private String password;
	private String name;
	private String phone;
	private Date date;

	// Default Constructor

	public User() {

	}

	// Parameterized Constructor

	public User(String email, String password, String name, String phone, Date date) {

		this.email = email;
		this.password = password;
		this.name = name;
		this.phone = phone;
		this.date = date;
	}

	// Getters

	public String getEmail() {
		return email;
	}

	public String getPassword() {
		return password;
	}

	public String getName() {
		return name;
	}

	public String getPhone() {
		return phone;
	}

	public Date getDate() {
		return date;
	}

	// Setters

	public void setEmail(String email) {
		this.email = email;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public void setName(String name) {
		this.name = name;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public void setDate(Date date) {
		this.date = date;
	}

}