<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.*"%>
<%@ page import="acmfinder.beans.*"%>
<%@ page import="javax.servlet.*"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Verify Hostels</title>

<%@ include file="/common/common_css.html"%>

<style>
.bg-image {
	background-image: url("/ACMFinder/images/bg.png");
	background-size: cover;
	background-repeat: no-repeat;
}

.main-div {
	padding-top: 50px;
}
</style>

</head>

<body class="bg-image">

<%
String emailId = (String) session.getAttribute("sessionEmail");
String role = (String) session.getAttribute("role");

if (emailId == null || role == null || !"Admin".equals(role))
{
    request.setAttribute("errorMessage","👿👿 UnAuthorized Access 👿👿");

    RequestDispatcher rd =
            request.getRequestDispatcher("/admin/admin_login.jsp");

    rd.forward(request,response);
    return;
}

ArrayList<HostelPG> hostelList =
(ArrayList<HostelPG>)request.getAttribute("hostelList");
%>

	<!-- Top Header -->

	<%@ include file="/common/top_header.html"%>

	<!-- Header -->

	<%@ include file="/common/header.html"%>

	<div class="container mt-5">

		<h2 class="text-center mb-4">Verify Hostels</h2>

		<table class="table table-bordered table-hover bg-white">

			<thead class="table-dark">

				<tr>

					<th>ID</th>

					<th>Name</th>

					<th>Owner</th>

					<th>Phone</th>

					<th>City</th>

					<th>Type</th>

					<th>Status</th>

					<th>Approve</th>

					<th>Reject</th>

				</tr>

			</thead>

			<tbody>

			<%
			if(hostelList!=null && hostelList.size()>0)
			{
				for(HostelPG h : hostelList)
				{
			%>

				<tr>

					<td><%=h.getId()%></td>

					<td><%=h.getName()%></td>

					<td><%=h.getOwnerEmail()%></td>

					<td><%=h.getPhone()%></td>

					<td><%=h.getCity()%></td>

					<td><%=h.getType()%></td>

					<td><%=h.getStatus()%></td>

					<td>

						<a href="/ACMFinder/VerifyHostel?id=<%=h.getId()%>&status=Approved"
						   class="btn btn-success btn-sm">
							Approve
						</a>

					</td>

					<td>

						<a href="/ACMFinder/VerifyHostel?id=<%=h.getId()%>&status=Rejected"
						   class="btn btn-danger btn-sm">
							Reject
						</a>

					</td>

				</tr>

			<%
				}
			}
			else
			{
			%>

				<tr>

					<td colspan="9" class="text-center text-danger">
						No Hostel Found
					</td>

				</tr>

			<%
			}
			%>

			</tbody>

		</table>

	</div>

	<%@ include file="/common/footer.html"%>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

	<script src="/ACMFinder/javascript/custom_validation.js"></script>

</body>
</html>