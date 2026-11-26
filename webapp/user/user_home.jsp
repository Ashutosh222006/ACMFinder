<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="acmfinder.dao.*"%>
<%@ page import="acmfinder.beans.*"%>
<%@ page import="javax.servlet.RequestDispatcher"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Home</title>

<%@ include file="/common/common_css.html"%>

<style>
.bg-image {
	background-image: url("/ACMFinder/images/bg.png");
	background-size: cover;
	background-repeat: no-repeat;
	min-height: 100vh;
}

.main-div {
	padding: 50px 0;
}

.profile-div {
	width: 40%;
	margin: auto;
	padding: 25px;
	border-radius: 12px;
	background: rgba(255, 255, 255, .20);
	backdrop-filter: blur(10px);
	border: 1px solid rgba(255, 255, 255, .3);
	box-shadow: 0 8px 20px rgba(0, 0, 0, .25);
}

.profile-div p {
	font-size: 18px;
	margin-bottom: 15px;
}

.profile-div hr {
	border: 1px solid white;
}

.btn-custom {
	width: 170px;
}
</style>

</head>

<body class="bg-image">

	<%
	String emailId = (String) session.getAttribute("sessionEmail");
	String role = (String) session.getAttribute("role");

	if (emailId == null) {
		request.setAttribute("errorMessage", "👿👿 UnAuthorized Access 👿👿");

		RequestDispatcher rd = request.getRequestDispatcher("/user/user_login.jsp");

		rd.forward(request, response);

		return;
	}

	if (role == null || !"User".equals(role)) {
		request.setAttribute("errorMessage", "👿👿 Wrong Access for the Specific Role 👿👿");

		RequestDispatcher rd = request.getRequestDispatcher("/user/user_login.jsp");

		rd.forward(request, response);

		return;
	}

	UserDao dao = new UserDao();

	User u = dao.viewProfile(emailId);

	if (u == null) {
		session.invalidate();

		request.setAttribute("errorMessage", "User Not Found");

		RequestDispatcher rd = request.getRequestDispatcher("/user/user_login.jsp");

		rd.forward(request, response);

		return;
	}
	%>

	<%@ include file="/user/user_header1.html"%>

	<div class="main-div">

		<h2 class="text-center text-white fw-bold mb-4">

			Welcome
			<%=u.getName()%>

		</h2>

		<div class="profile-div">

			<h3 class="text-center mb-4">

				<i class="fa-solid fa-user"></i> User Profile

			</h3>

			<hr>

			<p>

				<b> <i class="fa-solid fa-user"></i> Name :
				</b>

				<%=u.getName()%>

			</p>

			<p>

				<b> <i class="fa-solid fa-envelope"></i> Email :
				</b>

				<%=u.getEmail()%>

			</p>

			<p>

				<b> <i class="fa-solid fa-phone"></i> Phone :
				</b>

				<%=u.getPhone()%>

			</p>

			<p>

				<b> <i class="fa-solid fa-user-tag"></i> Role :
				</b>

				<%=role%>

			</p>

			<hr>

			<div class="text-center">

				<a href="/ACMFinder/user/search.jsp"
					class="btn btn-success btn-custom mb-2"> <i
					class="fa-solid fa-magnifying-glass"></i> Search Hostel

				</a> <br> <a href="/ACMFinder/user/post_query.jsp"
					class="btn btn-primary btn-custom mb-2"> <i
					class="fa-solid fa-circle-question"></i> Post Query

				</a> <br> <a href="/ACMFinder/user/user_feedback.jsp"
					class="btn btn-warning btn-custom"> <i
					class="fa-solid fa-comment"></i> Feedback

				</a>

			</div>

		</div>

	</div>

	<%@ include file="/common/footer.html"%>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

	<script src="/ACMFinder/javascript/custom_validation.js"></script>

</body>
</html>