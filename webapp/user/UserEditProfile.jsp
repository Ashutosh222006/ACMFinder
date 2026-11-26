<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="acmfinder.dao.*"%>
<%@ page import="acmfinder.beans.*"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Edit Profile</title>

<%@ include file="/common/common_css.html"%>

<style>
.bg-image {
	background-image: url("/ACMFinder/images/bg2.png");
	background-size: cover;
	background-repeat: no-repeat;
}

.main-div {
	padding-top: 50px;
	padding-bottom: 50px;
}

.form-div {
	width: 35%;
	margin: auto;
	border-radius: 10px;
	padding: 20px;
	background: rgba(255,255,255,0.20);
	backdrop-filter: blur(10px);
	border: 1px solid rgba(255,255,255,.3);
	box-shadow: 0 8px 20px rgba(0,0,0,.25);
}

.btn-update {
	background: #2C3E50;
	color: white;
	width: 150px;
	border: none;
}

.btn-update:hover {
	background: #34495E;
	color: white;
}
</style>

</head>

<body class="bg-image">

<%
String emailId = (String) session.getAttribute("sessionEmail");
String role = (String) session.getAttribute("role");

if (emailId == null || role == null || !"User".equals(role))
{
	request.setAttribute("errorMessage", "👿👿 Wrong Access 👿👿");

	RequestDispatcher rd =
			request.getRequestDispatcher("/user/user_login.jsp");

	rd.forward(request, response);
	return;
}

UserDao dao = new UserDao();
User u = dao.viewProfile(emailId);
%>

<%@ include file="/user/user_header1.html"%>

<%
String successMsg=(String)request.getAttribute("successMsg");

if(successMsg!=null){
%>

<div class="alert alert-success alert-dismissible fade show w-50 mx-auto mt-4">

<strong><%=successMsg%></strong>

<button type="button"
	class="btn-close"
	data-bs-dismiss="alert"></button>

</div>

<%
}

String errorMessage=(String)request.getAttribute("errorMessage");

if(errorMessage!=null){
%>

<div class="alert alert-danger alert-dismissible fade show w-50 mx-auto mt-4">

<strong><%=errorMessage%></strong>

<button type="button"
	class="btn-close"
	data-bs-dismiss="alert"></button>

</div>

<%
}
%>

<div class="main-div">

<div class="form-div">

<h3 class="text-center mb-4 fw-bold">

Edit Profile

</h3>

<form action="/ACMFinder/UserEditProfile"
	method="post"
	class="needs-validation"
	novalidate>

<div class="mb-3">

<label class="form-label">Email</label>

<input
	type="email"
	class="form-control"
	value="<%=u.getEmail()%>"
	readonly>

</div>

<div class="mb-3">

<label class="form-label">Name</label>

<input
	type="text"
	name="name"
	class="form-control"
	value="<%=u.getName()%>"
	required>

<div class="invalid-feedback">

Name is mandatory.

</div>

</div>

<div class="mb-3">

<label class="form-label">Phone</label>

<input
	type="text"
	name="phone"
	class="form-control"
	value="<%=u.getPhone()%>"
	required>

<div class="invalid-feedback">

Phone Number is mandatory.

</div>

</div>

<div class="text-center">

<button
	type="submit"
	class="btn btn-update">

Update Profile

</button>

</div>

</form>

</div>

</div>

<%@ include file="/common/footer.html"%>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

<script src="/ACMFinder/javascript/custom_validation.js"></script>

</body>
</html>