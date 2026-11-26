<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.*"%>
<%@ page import="acmfinder.beans.*"%>
<%@ page import="javax.servlet.*"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Queries</title>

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
ArrayList<Query> queryList =
(ArrayList<Query>)request.getAttribute("queryList");
%>

	<!-- Top Header -->

	<%@ include file="/common/top_header.html"%>

	<!-- Header -->

	<%@ include file="/common/header.html"%>

	<div class="container mt-5">

		<h2 class="text-center mb-4">All Queries</h2>

		<table class="table table-bordered table-hover bg-white">

			<thead class="table-dark">

				<tr>

					<th>Query Id</th>

					<th>User Email</th>

					<th>Owner Email</th>

					<th>Question</th>

					<th>Reply</th>

					<th>Date</th>

				</tr>

			</thead>

			<tbody>

				<%
				if(queryList != null && queryList.size() > 0)
				{
					for(Query q : queryList)
					{
				%>

				<tr>

					<td><%=q.getQueryId()%></td>

					<td><%=q.getUserEmail()%></td>

					<td><%=q.getOwnerEmail()%></td>

					<td><%=q.getQuestion()%></td>

					<td><%=q.getReply()%></td>

					<td><%=q.getDate()%></td>

				</tr>

				<%
					}
				}
				else
				{
				%>

				<tr>

					<td colspan="6" class="text-center text-danger">
						No Queries Found
					</td>

				</tr>

				<%
				}
				%>

			</tbody>

		</table>

	</div>

	<%@ include file="/common/footer.html"%>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js">
	</script>

	<script src="/ACMFinder/javascript/custom_validation.js"></script>

</body>
</html>