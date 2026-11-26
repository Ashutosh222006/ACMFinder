package acmfinder.beans;

import java.sql.*;

public class Query {

	private int queryId;
	private String userEmail;
	private String ownerEmail;
	private String question;
	private String reply;
	private Date date;

	// Default Constructor

	public Query() {

	}

	// Parameterized Constructor

	public Query(int queryId, String userEmail, String ownerEmail, String question, String reply, Date date) {

		this.queryId = queryId;
		this.userEmail = userEmail;
		this.ownerEmail = ownerEmail;
		this.question = question;
		this.reply = reply;
		this.date = date;
	}

	// Getters

	public int getQueryId() {
		return queryId;
	}

	public String getUserEmail() {
		return userEmail;
	}

	public String getOwnerEmail() {
		return ownerEmail;
	}

	public String getQuestion() {
		return question;
	}

	public String getReply() {
		return reply;
	}

	public Date getDate() {
		return date;
	}

	// Setters

	public void setQueryId(int queryId) {
		this.queryId = queryId;
	}

	public void setUserEmail(String userEmail) {
		this.userEmail = userEmail;
	}

	public void setOwnerEmail(String ownerEmail) {
		this.ownerEmail = ownerEmail;
	}

	public void setQuestion(String question) {
		this.question = question;
	}

	public void setReply(String reply) {
		this.reply = reply;
	}

	public void setDate(Date date) {
		this.date = date;
	}

}