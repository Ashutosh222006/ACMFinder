<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="acmfinder.dao.*"%>
<%@ page import="acmfinder.beans.*"%>
<%@ page import="javax.servlet.RequestDispatcher"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Owner Home</title>

<%@ include file="/common/common_css.html"%>

<style>
.bg-image {
	background-image: url("/ACMFinder/images/bg.png");
	background-size: cover;
	background-repeat: no-repeat;
}

.main-div {
	padding-top: 50px;
	padding-bottom: 50px;
}

.profile-div {
	width: 35%;
	margin: auto;
	padding: 25px;
	border-radius: 12px;
	background: rgba(255, 255, 255, 0.20);
	backdrop-filter: blur(10px);
	border: 1px solid rgba(255, 255, 255, .3);
	box-shadow: 0 8px 20px rgba(0, 0, 0, .25);
}
</style>

</head>

<body class="bg-image">

<%
String emailId = (String)session.getAttribute("sessionEmail");
String role = (String)session.getAttribute("role");

if(emailId == null)
{
	request.setAttribute("errorMessage","👿👿 UnAuthorized Access 👿👿");

	RequestDispatcher rd = request.getRequestDispatcher("/owner/owner_login.jsp");
	rd.forward(request,response);
	return;
}

if(!"Owner".equals(role))
{
	request.setAttribute("errorMessage","👿👿 Wrong Access for the Specific Role 👿👿");

	RequestDispatcher rd = request.getRequestDispatcher("/owner/owner_login.jsp");
	rd.forward(request,response);
	return;
}

OwnerDao dao = new OwnerDao();
Owner o = dao.viewProfile(emailId);
%>

<%@ include file="/owner/owner_header1.html"%>

<div class="main-div">

	<h2 class="text-center mb-4">
		Welcome <%=o.getName()%>
	</h2>

	<div class="profile-div">

		<h4 class="text-center mb-4">Owner Profile</h4>

		<hr>

		<p>
			<b>Name :</b>
			<%=o.getName()%>
		</p>

		<p>
			<b>Email :</b>
			<%=o.getEmail()%>
		</p>

		<p>
			<b>Phone :</b>
			<%=o.getPhone()%>
		</p>

		<p>
			<b>City :</b>
			<%=o.getCity()%>
		</p>

		<p>
			<b>Role :</b>
			<%=role%>
		</p>

		<div class="text-center mt-4">

			<a href="/ACMFinder/owner/add_hostel.jsp"
				class="btn btn-success me-2">
				Add Hostel
			</a>

			<a href="/ACMFinder/ViewMyHostels"
				class="btn btn-primary me-2">
				My Hostels
			</a>

			<a href="/ACMFinder/owner/add_room.jsp"
				class="btn btn-warning">
				Add Room
			</a>

		</div>

	</div>

</div>

<%@ include file="/common/footer.html"%>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

<script src="/ACMFinder/javascript/custom_validation.js"></script>

</body>
</html>