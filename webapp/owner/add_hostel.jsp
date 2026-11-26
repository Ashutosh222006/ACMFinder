<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Hostel / PG</title>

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

<h3 class="text-center mb-4">Add Hostel / PG</h3>

<form action="/ACMFinder/AddHostel"
	method="post"
	enctype="multipart/form-data"
	class="needs-validation"
	novalidate>

<div class="row">

<div class="col-md-6 mb-3">

<label class="form-label">Hostel / PG Name</label>

<input type="text"
	name="name"
	class="form-control"
	required>

<div class="invalid-feedback">
Enter Hostel Name
</div>

</div>

<div class="col-md-6 mb-3">

<label class="form-label">Phone Number</label>

<input type="text"
	name="phone"
	class="form-control"
	required>

<div class="invalid-feedback">
Enter Phone Number
</div>

</div>

</div>

<div class="row">

<div class="col-md-6 mb-3">

<label class="form-label">City</label>

<input type="text"
	name="city"
	class="form-control"
	required>

<div class="invalid-feedback">
Enter City
</div>

</div>

<div class="col-md-6 mb-3">

<label class="form-label">Type</label>

<select name="type"
	class="form-select"
	required>

<option value="">Select</option>
<option>Hostel</option>
<option>PG</option>

</select>

<div class="invalid-feedback">
Select Type
</div>

</div>

</div>

<div class="mb-3">

<label class="form-label">Address</label>

<textarea
	name="address"
	class="form-control"
	rows="3"
	required></textarea>

<div class="invalid-feedback">
Enter Address
</div>

</div>

<div class="mb-3">

<label class="form-label">Facilities</label>

<textarea
	name="facilities"
	class="form-control"
	rows="3"
	required></textarea>

<div class="invalid-feedback">
Enter Facilities
</div>

</div>

<div class="mb-3">

<label class="form-label">About Rooms</label>

<textarea
	name="aboutRooms"
	class="form-control"
	rows="3"
	required></textarea>

<div class="invalid-feedback">
Enter Room Details
</div>

</div>

<div class="mb-4">

<label class="form-label">Hostel Image</label>

<input type="file"
	name="pic"
	class="form-control"
	required>

<div class="invalid-feedback">
Choose Image
</div>

</div>

<div class="text-center">

<button type="submit"
	class="btn btn-save">

Add Hostel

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