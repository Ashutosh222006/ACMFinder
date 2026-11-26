<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Post Query</title>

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
	width: 45%;
	margin: auto;
	border-radius: 10px;
	padding: 20px;
	background: rgba(255,255,255,.20);
	backdrop-filter: blur(10px);
	border: 1px solid rgba(255,255,255,.3);
	box-shadow: 0 8px 20px rgba(0,0,0,.25);
}

.btn-submit{
	background:#2C3E50;
	color:white;
	width:150px;
}

.btn-submit:hover{
	background:#34495E;
	color:white;
}
</style>

</head>

<body class="bg-image">

<%
String emailId=(String)session.getAttribute("sessionEmail");
String role=(String)session.getAttribute("role");

if(emailId==null)
{
	request.setAttribute("errorMessage","Unauthorized Access");
	RequestDispatcher rd=request.getRequestDispatcher("/user/user_login.jsp");
	rd.forward(request,response);
	return;
}

if(!role.equals("user"))
{
	request.setAttribute("errorMessage","Wrong Access");
	RequestDispatcher rd=request.getRequestDispatcher("/user/user_login.jsp");
	rd.forward(request,response);
	return;
}
%>

<%@ include file="/common/top_header.html"%>

<%@ include file="/common/header.html"%>

<%
String msg=(String)request.getAttribute("successMsg");

if(msg!=null){
%>

<div class="alert alert-success alert-dismissible fade show w-50 mx-auto mt-4">
	<strong><%=msg%></strong>
	<button type="button" class="btn-close"
		data-bs-dismiss="alert"></button>
</div>

<%
}
%>

<div class="main-div">

<div class="form-div">

<h3 class="text-center mb-4 fw-bold">Post Your Query</h3>

<form action="/ACMFinder/PostQuery"
	method="post"
	class="needs-validation"
	novalidate>

<div class="mb-3">

<label class="form-label">Your Email</label>

<input type="email"
	name="email"
	class="form-control"
	value="<%=emailId%>"
	readonly>

</div>

<div class="mb-3">

<label class="form-label">Query Subject</label>

<input type="text"
	name="subject"
	class="form-control"
	required>

<div class="invalid-feedback">
Subject is mandatory.
</div>

</div>

<div class="mb-3">

<label class="form-label">Your Query</label>

<textarea
	name="query"
	rows="6"
	class="form-control"
	required></textarea>

<div class="invalid-feedback">
Query is mandatory.
</div>

</div>

<div class="text-center">

<button
	type="submit"
	class="btn btn-submit">

Post Query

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