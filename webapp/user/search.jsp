<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@ page import="java.util.List"%>
<%@ page import="acmfinder.beans.HostelPG"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Hostel / PG</title>

<%@ include file="/common/common_css.html"%>

<style>
.bg-image {
	background-image: url("/ACMFinder/images/bg2.png");
	background-size: cover;
	background-repeat: no-repeat;
}

.main-div {
	padding-top: 60px;
	padding-bottom: 60px;
}

.search-div {
	width: 45%;
	margin: auto;
	padding: 25px;
	border-radius: 10px;
	background: rgba(255,255,255,.20);
	backdrop-filter: blur(10px);
	border: 1px solid rgba(255,255,255,.3);
	box-shadow: 0px 8px 20px rgba(0,0,0,.25);
}

.btn-search{
	background:#2C3E50;
	color:white;
	width:160px;
}

.btn-search:hover{
	background:#34495E;
	color:white;
}
</style>

</head>

<body class="bg-image">

<%@ include file="/common/top_header.html"%>

<%@ include file="/common/header.html"%>

<div class="main-div">

<div class="search-div">

<h3 class="text-center mb-4 fw-bold">
Search Hostel / PG
</h3>

<form action="/ACMFinder/SearchHostel"
	method="post"
	class="needs-validation"
	novalidate>

<div class="mb-3">

<label class="form-label">City</label>

<input
	type="text"
	name="city"
	class="form-control"
	placeholder="Enter City"
	required>

<div class="invalid-feedback">
City is mandatory.
</div>

</div>

<div class="mb-3">

<label class="form-label">Accommodation Type</label>

<select
	name="type"
	class="form-select"
	required>

<option value="">Choose...</option>
<option value="Hostel">Hostel</option>
<option value="PG">PG</option>

</select>

<div class="invalid-feedback">
Select Accommodation Type.
</div>

</div>

<div class="mb-3">

<label class="form-label">Keyword</label>

<input
	type="text"
	name="keyword"
	class="form-control"
	placeholder="Hostel Name / Area">

</div>

<div class="text-center">

<button
	type="submit"
	class="btn btn-search">

Search

</button>

</div>

</form>

</div>

</div>

<%
List<HostelPG> hostelList = (List<HostelPG>)request.getAttribute("hostelList");

if(hostelList!=null)
{
%>

<div class="container mb-5">

	<h3 class="text-center text-white mb-4">
		Search Results
	</h3>

	<div class="row">

	<%
	if(hostelList.size()>0)
	{
		for(HostelPG hostel : hostelList)
		{
	%>

	<div class="col-md-4 mb-4">

		<div class="card shadow h-100">

			<img src="/ACMFinder/uploads/hostels/<%=hostel.getPic()%>"
				class="card-img-top"
				style="height:220px;object-fit:cover;">

			<div class="card-body">

				<h5 class="card-title">
					<%=hostel.getName()%>
				</h5>

				<p>
					<b>City :</b>
					<%=hostel.getCity()%>
				</p>

				<p>
					<b>Type :</b>
					<%=hostel.getType()%>
				</p>

				<p>
					<b>Phone :</b>
					<%=hostel.getPhone()%>
				</p>

				<p>
					<b>Facilities :</b>
					<%=hostel.getFacilities()%>
				</p>

			</div>

			<div class="card-footer text-center">

				<a href="/ACMFinder/ViewHostel?id=<%=hostel.getId()%>"
					class="btn btn-primary">

					View Details

				</a>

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

		<div class="alert alert-warning text-center">

			No Hostel / PG Found

		</div>

	</div>

	<%
	}
	%>

	</div>

</div>

<%
}
%>
<%@ include file="/common/footer.html"%>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

<script src="/ACMFinder/javascript/custom_validation.js"></script>

</body>
</html>