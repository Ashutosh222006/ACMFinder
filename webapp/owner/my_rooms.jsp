<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.*"%>
<%@ page import="acmfinder.beans.*"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Rooms</title>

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
	box-shadow: 0px 5px 10px gray;
	border-radius: 10px;
}

.card-body {
	padding: 20px;
}
</style>

</head>

<body class="bg-image">

<%
String owner=(String)session.getAttribute("sessionEmail");
String role=(String)session.getAttribute("role");

if(owner==null)
{
	request.setAttribute("errorMessage","Unauthorized Access");

	RequestDispatcher rd=request.getRequestDispatcher("/owner/owner_login.jsp");

	rd.forward(request,response);

	return;
}

if(!role.equals("Owner"))
{
	request.setAttribute("errorMessage","Wrong Access");

	RequestDispatcher rd=request.getRequestDispatcher("/owner/owner_login.jsp");

	rd.forward(request,response);

	return;
}

ArrayList<Room> roomList=(ArrayList<Room>)request.getAttribute("roomList");
%>

<%@ include file="/owner/owner_header1.html"%>

<div class="container main-div">

<h2 class="text-center mb-5">My Rooms</h2>

<div class="row">

<%
if(roomList!=null && roomList.size()>0)
{
	for(Room r : roomList)
	{
%>

<div class="col-md-4 mb-4">

<div class="card">

<div class="card-body">

<h5 class="card-title">
Room ID : <%=r.getRoomId()%>
</h5>

<hr>

<p>
<b>Hostel ID :</b>
<%=r.getId()%>
</p>

<p>
<b>Room Type :</b>
<%=r.getRoomType()%>
</p>

<p>
<b>Charges :</b>
₹ <%=r.getCharges()%>
</p>

<p>
<b>Facilities :</b>
<%=r.getRoomFacilities()%>
</p>

<p>
<b>Room Video :</b>
<%=r.getRoomVideo()%>
</p>

<div class="d-flex justify-content-between">

<a href="/ACMFinder/EditRoom?roomId=<%=r.getRoomId()%>"
	class="btn btn-warning btn-sm">

Edit

</a>

<a href="/ACMFinder/DeleteRoom?roomId=<%=r.getRoomId()%>"
	class="btn btn-danger btn-sm"
	onclick="return confirm('Delete this Room ?')">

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

<div class="col-12">

<h3 class="text-center text-danger">

No Room Found

</h3>

</div>

<%
}
%>

</div>

</div>

<%@ include file="/common/footer.html"%>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

<script src="/ACMFinder/javascript/custom_validation.js"></script>

</body>
</html>