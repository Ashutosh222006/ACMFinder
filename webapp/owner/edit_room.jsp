<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="acmfinder.beans.*"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Room</title>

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
	width: 55%;
	margin: auto;
	border-radius: 10px;
	padding: 25px;
	background: rgba(255,255,255,.20);
	backdrop-filter: blur(10px);
	border: 1px solid rgba(255,255,255,.3);
	box-shadow: 0 8px 20px rgba(0,0,0,.25);
}

.btn-update{
	background:#2C3E50;
	color:white;
	width:170px;
}

.btn-update:hover{
	background:#34495E;
	color:white;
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

Room room=(Room)request.getAttribute("room");
%>

<%@ include file="/common/top_header.html"%>

<%@ include file="/common/header.html"%>

<div class="main-div">

<div class="form-div">

<h3 class="text-center mb-4">Edit Room</h3>

<form action="/ACMFinder/EditRoom"
	method="post"
	class="needs-validation"
	novalidate>

<input type="hidden"
	name="roomId"
	value="<%=room.getRoomId()%>">

<input type="hidden"
	name="id"
	value="<%=room.getId()%>">

<div class="mb-3">

<label class="form-label">Room Type</label>

<select name="roomType"
	class="form-select"
	required>

<option value="Single"
<%=room.getRoomType().equals("Single")?"selected":""%>>
Single
</option>

<option value="Double"
<%=room.getRoomType().equals("Double")?"selected":""%>>
Double
</option>

<option value="Triple"
<%=room.getRoomType().equals("Triple")?"selected":""%>>
Triple
</option>

<option value="Four Sharing"
<%=room.getRoomType().equals("Four Sharing")?"selected":""%>>
Four Sharing
</option>

</select>

</div>

<div class="mb-3">

<label class="form-label">Monthly Charges</label>

<input
	type="number"
	name="charges"
	class="form-control"
	value="<%=room.getCharges()%>"
	required>

</div>

<div class="mb-3">

<label class="form-label">Room Facilities</label>

<textarea
	name="roomFacilities"
	class="form-control"
	rows="4"
	required><%=room.getRoomFacilities()%></textarea>

</div>

<div class="mb-3">

<label class="form-label">Room Video</label>

<input
	type="text"
	name="roomVideo"
	class="form-control"
	value="<%=room.getRoomVideo()%>">

</div>

<div class="text-center">

<button
	type="submit"
	class="btn btn-update">

	Update Room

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