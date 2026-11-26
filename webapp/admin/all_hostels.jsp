<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.*"%>
<%@ page import="acmfinder.beans.*"%>
<%@ page import="javax.servlet.*"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Hostels</title>

<%@ include file="/common/common_css.html"%>

<style>
.bg-image {
	background-image: url("/ACMFinder/images/bg.png");
	background-size: cover;
	background-repeat: no-repeat;
	min-height: 100vh;
}

.table-container {
	margin-top: 40px;
	background: white;
	padding: 20px;
	border-radius: 10px;
	box-shadow: 0 0 10px rgba(0, 0, 0, .15);
}
</style>

</head>

<body class="bg-image">

	<%
	String emailId = (String) session.getAttribute("sessionEmail");
	String role = (String) session.getAttribute("role");

	if (emailId == null || role == null || !"Admin".equals(role)) {

		request.setAttribute("errorMessage", "👿👿 UnAuthorized Access 👿👿");

		RequestDispatcher rd = request.getRequestDispatcher("/admin/admin_login.jsp");

		rd.forward(request, response);
		return;
	}

	List<HostelPG> hostelList = (List<HostelPG>) request.getAttribute("hostelList");
	%>

	<%@ include file="/common/top_header.html"%>

	<%@ include file="/common/header.html"%>

	<div class="container">

		<div class="table-container">

			<h2 class="text-center mb-4">All Hostels / PG</h2>

			<table class="table table-bordered table-hover">

				<thead class="table-dark">

					<tr>

						<th>ID</th>
						<th>Owner Email</th>
						<th>Name</th>
						<th>Phone</th>
						<th>City</th>
						<th>Type</th>
						<th>Status</th>
						<th>Date</th>

					</tr>

				</thead>

				<tbody>

					<%
					if (hostelList != null && !hostelList.isEmpty()) {

						for (HostelPG h : hostelList) {
					%>

					<tr>

						<td><%=h.getId()%></td>

						<td><%=h.getOwnerEmail()%></td>

						<td><%=h.getName()%></td>

						<td><%=h.getPhone()%></td>

						<td><%=h.getCity()%></td>

						<td><%=h.getType()%></td>

						<td><%=h.getStatus()%></td>

						<td><%=h.getDate()%></td>

					</tr>

					<%
					}

					} else {
					%>

					<tr>

						<td colspan="8" class="text-center text-danger">No Hostel
							Found</td>

					</tr>

					<%
					}
					%>

				</tbody>

			</table>

		</div>

	</div>

	<%@ include file="/common/footer.html"%>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

	<script src="/ACMFinder/javascript/custom_validation.js"></script>

</body>
</html>