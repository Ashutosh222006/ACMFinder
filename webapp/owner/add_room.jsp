<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Room</title>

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
	background: rgba(255, 255, 255, 0.20);
	backdrop-filter: blur(10px);
	border: 1px solid rgba(255, 255, 255, 0.3);
	box-shadow: 0 8px 20px rgba(0,0,0,.25);
}

.btn-save {
	background: #2C3E50;
	color: white;
	width: 150px;
}

.btn-save:hover {
	background: #34495E;
	color: white;
}
</style>

</head>

<body class="bg-image">

<%
String owner = (String)session.getAttribute("sessionEmail");

if(owner==null)
{
	request.setAttribute("errorMessage","Unauthorized Access");

	RequestDispatcher rd=request.getRequestDispatcher("/owner/owner_login.jsp");

	rd.forward(request,response);

	return;
}
%>

<%@ include file="/common/top_header.html"%>

<%@ include file="/common/header.html"%>

<%
String successMsg=(String)request.getAttribute("successMsg");

if(successMsg!=null)
{
%>

<div class="alert alert-success w-50 mx-auto mt-4">
	<%=successMsg%>
</div>

<%
}

String errorMessage=(String)request.getAttribute("errorMessage");

if(errorMessage!=null)
{
%>

<div class="alert alert-danger w-50 mx-auto mt-4">
	<%=errorMessage%>
</div>

<%
}
%>

<div class="main-div">

<div class="form-div">

<h3 class="text-center mb-4">Add Room</h3>

<form action="/ACMFinder/AddRoom"
	method="post"
	enctype="multipart/form-data"
	class="needs-validation"
	novalidate>

<div class="mb-3">

<label class="form-label">Hostel ID</label>

<input type="number"
	name="hostelId"
	class="form-control"
	required>

<div class="invalid-feedback">
Enter Hostel ID
</div>

</div>

<div class="row">

<div class="col-md-6 mb-3">

<label class="form-label">Room Type</label>

<select name="roomType"
	class="form-select"
	required>

<option value="">Select</option>
<option>Single</option>
<option>Double</option>
<option>Triple</option>
<option>Four Sharing</option>

</select>

<div class="invalid-feedback">
Select Room Type
</div>

</div>

<div class="col-md-6 mb-3">

<label class="form-label">Monthly Charges</label>

<input type="number"
	name="charges"
	class="form-control"
	required>

<div class="invalid-feedback">
Enter Monthly Charges
</div>

</div>

</div>

<div class="row">

<div class="col-md-6 mb-3">

<label class="form-label">Available Rooms</label>

<input type="number"
	name="availableRooms"
	class="form-control"
	required>

<div class="invalid-feedback">
Enter Available Rooms
</div>

</div>

<div class="col-md-6 mb-3">

<label class="form-label">Room Image</label>

<input type="file"
	name="roomPic"
	class="form-control"
	required>

<div class="invalid-feedback">
Choose Room Image
</div>

</div>

</div>

<div class="mb-3">

<label class="form-label">Room Description</label>

<textarea
	name="description"
	rows="4"
	class="form-control"
	required></textarea>

<div class="invalid-feedback">
Enter Room Description
</div>

</div>

<div class="text-center">

<button type="submit"
	class="btn btn-save">

Add Room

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