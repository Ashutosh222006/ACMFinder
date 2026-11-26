<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.*"%>
<%@ page import="acmfinder.beans.*"%>
<%@ page import="javax.servlet.*"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Hostels</title>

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

.card {
	box-shadow: 0 4px 10px rgba(0,0,0,.2);
	border-radius: 10px;
}

.card img{
	height:220px;
	object-fit:cover;
}
</style>

</head>

<body class="bg-image">

<%
String owner=(String)session.getAttribute("sessionEmail");

if(owner==null)
{
	request.setAttribute("errorMessage","Unauthorized Access");

	RequestDispatcher rd=request.getRequestDispatcher("/owner/owner_login.jsp");

	rd.forward(request,response);

	return;
}

ArrayList<HostelPG> hostelList=(ArrayList<HostelPG>)request.getAttribute("hostelList");
%>

<%@ include file="/common/top_header.html"%>

<%@ include file="/common/header.html"%>

<div class="container main-div">

<h2 class="text-center mb-5">My Hostels / PG</h2>

<div class="row">

<%
if(hostelList!=null && hostelList.size()>0)
{
	for(HostelPG h : hostelList)
	{
%>

<div class="col-md-4 mb-4">

<div class="card">

<img src="/ACMFinder/uploads/hostels/<%=h.getPic()%>"
	class="card-img-top">

<div class="card-body">

<h5 class="card-title"><%=h.getName()%></h5>

<p><b>City :</b> <%=h.getCity()%></p>

<p><b>Phone :</b> <%=h.getPhone()%></p>

<p><b>Type :</b> <%=h.getType()%></p>

<p><b>Status :</b> <%=h.getStatus()%></p>

<div class="d-flex justify-content-between">

<a href="/ACMFinder/ViewRooms?id=<%=h.getId()%>"
	class="btn btn-primary btn-sm">
	View Rooms
</a>

<a href="/ACMFinder/EditHostel?id=<%=h.getId()%>"
	class="btn btn-warning btn-sm">
	Edit
</a>

<a href="/ACMFinder/DeleteHostel?id=<%=h.getId()%>"
	class="btn btn-danger btn-sm"
	onclick="return confirm('Delete this Hostel?')">
	Delete
</a>

</div>

</div>

</div>

</div>

<%
	}
}
else
{
%>

<h3 class="text-center text-danger">
No Hostel Found
</h3>

<%
}
%>

</div>

</div>

<%@ include file="/common/footer.html"%>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>