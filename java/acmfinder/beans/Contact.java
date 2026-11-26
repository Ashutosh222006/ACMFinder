package acmfinder.beans;

import java.sql.*;

public class Contact {

	private int contactId;
	private String name;
	private String email;
	private String phone;
	private String question;
	private Date date;

	// Default Constructor

	public Contact() {

	}

	// Parameterized Constructor

	public Contact(int contactId, String name, String email, String phone, String question, Date date) {
		this.contactId = contactId;
		this.name = name;
		this.email = email;
		this.phone = phone;
		this.question = question;
		this.date = date;
	}

	// Getters

	public int getContactId() {
		return contactId;
	}

	public String getName() {
		return name;
	}

	public String getEmail() {
		return email;
	}

	public String getPhone() {
		return phone;
	}

	public String getQuestion() {
		return question;
	}

	public Date getDate() {
		return date;
	}

	// Setters

	public void setContactId(int contactId) {
		this.contactId = contactId;
	}

	public void setName(String name) {
		this.name = name;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public void setQuestion(String question) {
		this.question = question;
	}

	public void setDate(Date date) {
		this.date = date;
	}

}