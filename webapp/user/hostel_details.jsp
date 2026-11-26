<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="acmfinder.beans.*"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Hostel Details</title>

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

.card {
	width: 70%;
	margin: auto;
	border-radius: 12px;
	box-shadow: 0px 5px 15px gray;
}

.hostel-img {
	width: 100%;
	height: 350px;
	object-fit: cover;
}
</style>

</head>

<body class="bg-image">

<%@ include file="/common/top_header.html"%>

<%@ include file="/common/header.html"%>

<%
HostelPG hostel=(HostelPG)request.getAttribute("hostel");
%>

<div class="container main-div">

<%
if(hostel!=null)
{
%>

<div class="card">

<img src="/ACMFinder/uploads/hostels/<%=hostel.getPic()%>"
	class="hostel-img">

<div class="card-body">

<h2 class="text-center mb-4">
<%=hostel.getName()%>
</h2>

<hr>

<p>
<b>Hostel ID :</b>
<%=hostel.getId()%>
</p>

<p>
<b>Owner Email :</b>
<%=hostel.getOwnerEmail()%>
</p>

<p>
<b>Phone :</b>
<%=hostel.getPhone()%>
</p>

<p>
<b>City :</b>
<%=hostel.getCity()%>
</p>

<p>
<b>Address :</b>
<%=hostel.getAddress()%>
</p>

<p>
<b>Accommodation Type :</b>
<%=hostel.getType()%>
</p>

<p>
<b>Facilities :</b>
<%=hostel.getFacilities()%>
</p>

<p>
<b>About Rooms :</b>
<%=hostel.getAboutRooms()%>
</p>

<p>
<b>Status :</b>
<%=hostel.getStatus()%>
</p>

<p>
<b>Added On :</b>
<%=hostel.getDate()%>
</p>

<div class="text-center mt-4">

<a href="/ACMFinder/SearchHostels"
	class="btn btn-primary">

Back

</a>

</div>

</div>

</div>

<%
}
else
{
%>

<h3 class="text-center text-danger">

Hostel Details Not Found

</h3>

<%
}
%>

</div>

<%@ include file="/common/footer.html"%>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>