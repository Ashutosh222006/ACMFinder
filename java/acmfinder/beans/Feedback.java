package acmfinder.beans;

import java.sql.*;

public class Feedback {

	private int feedbackId;
	private String userEmail;
	private int rating;
	private String remark;
	private Date date;
	private String name;

	public String getName() {
	    return name;
	}

	public void setName(String name) {
	    this.name = name;
	}
	// Default Constructor

	public Feedback() {

	}

	// Parameterized Constructor

	public Feedback(int feedbackId, String userEmail, int rating, String remark, Date date) {
		this.feedbackId = feedbackId;
		this.userEmail = userEmail;
		this.rating = rating;
		this.remark = remark;
		this.date = date;
	}

	// Getters

	public int getFeedbackId() {
		return feedbackId;
	}

	public String getUserEmail() {
		return userEmail;
	}

	public int getRating() {
		return rating;
	}

	public String getRemark() {
		return remark;
	}

	public Date getDate() {
		return date;
	}

	// Setters

	public void setFeedbackId(int feedbackId) {
		this.feedbackId = feedbackId;
	}

	public void setUserEmail(String userEmail) {
		this.userEmail = userEmail;
	}

	public void setRating(int rating) {
		this.rating = rating;
	}

	public void setRemark(String remark) {
		this.remark = remark;
	}

	public void setDate(Date date) {
		this.date = date;
	}

}