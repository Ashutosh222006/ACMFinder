<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="javax.servlet.RequestDispatcher"%>
<%@ page import="acmfinder.dao.HostelDao"%>
<%@ page import="acmfinder.dao.ContactDao"%>
<%@ page import="acmfinder.dao.FeedbackDao"%>
<%@ page import="acmfinder.dao.QueryDao"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Home</title>

<%@ include file="/common/common_css.html"%>

<style>
@import
	url('https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap')
	;

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

html, body {
	height: 100%;
	font-family: 'Outfit', sans-serif;
	margin: 0;
}

body {
	font-family: 'Outfit', sans-serif;
	background: linear-gradient(rgba(10, 15, 24, .72), rgba(10, 15, 24, .72)),
		url("/ACMFinder/images/bg.png");
	background-size: cover;
	background-position: center;
	background-repeat: no-repeat;
	background-attachment: fixed;
	display: flex;
	flex-direction: column;
	min-height: 100vh;
}

.main-div {
	flex: 1;
	padding: 35px 0 50px;
}

.welcome-title {
	font-size: 40px;
	font-weight: 800;
	color: #FFFFFF;
	letter-spacing: -1px;
	text-shadow: 0 8px 30px rgba(0, 0, 0, .45);
	margin-bottom: 25px;
}

.welcome-title i {
	color: #D4AF37;
	margin-right: 12px;
}

/* ================= PROFILE ================= */
.profile-card {
	background: rgba(255, 255, 255, .10);
	backdrop-filter: blur(18px);
	border: 1px solid rgba(255, 255, 255, .18);
	border-radius: 18px;
	padding: 22px;
	box-shadow: 0 20px 45px rgba(0, 0, 0, .30);
	height: 100%;
	transition: .35s;
}

.profile-card:hover {
	transform: translateY(-8px);
	box-shadow: 0 25px 55px rgba(0, 0, 0, .40);
}

.profile-card h3 {
	color: #FFFFFF;
	font-size: 24px;
	font-weight: 700;
	margin-bottom: 18px;
}

.profile-card h3 i {
	color: #D4AF37;
}

/* ================= INFO ================= */
.info-row {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 12px 0;
	border-bottom: 1px solid rgba(255, 255, 255, .15);
	color: #FFFFFF;
	font-size: 15px;
}

.info-row:last-child {
	border: none;
}

.info-label {
	font-weight: 600;
}

.info-label i {
	color: #D4AF37;
	width: 28px;
}

.info-value {
	font-weight: 700;
	color: #FFFFFF;
	word-break: break-word;
	text-align: right;
}

/* ================= DASHBOARD ================= */
.dashboard-box {
	background: rgba(255, 255, 255, .10);
	backdrop-filter: blur(18px);
	border: 1px solid rgba(255, 255, 255, .18);
	border-radius: 18px;
	padding: 18px;
	text-align: center;
	box-shadow: 0 15px 35px rgba(0, 0, 0, .28);
	height: 100%;
	transition: .35s;
	position: relative;
	overflow: hidden;
}

.dashboard-box::before {
	content: "";
	position: absolute;
	top: 0;
	left: 0;
	width: 100%;
	height: 5px;
	background: #D4AF37;
}

.dashboard-box:hover {
	transform: translateY(-10px);
	box-shadow: 0 25px 55px rgba(0, 0, 0, .45);
}

.dashboard-box i {
	font-size: 34px;
	color: #D4AF37;
	margin-bottom: 10px;
}

.dashboard-box h3 {
	font-size: 30px;
	font-weight: 800;
	color: #FFFFFF;
	margin-bottom: 3px;
}

.dashboard-box p {
	font-size: 15px;
	color: #E5E7EB;
	font-weight: 500;
}

/* ================= RESPONSIVE ================= */
@media ( max-width :991px) {
	.welcome-title {
		font-size: 42px;
	}
	.profile-card {
		margin-bottom: 25px;
	}
}

@media ( max-width :768px) {
	.main-div {
		padding: 40px 15px;
	}
	.welcome-title {
		font-size: 32px;
	}
	.profile-card, .dashboard-box {
		padding: 25px;
	}
	.dashboard-box h3 {
		font-size: 34px;
	}
	.info-row {
		flex-direction: column;
		align-items: flex-start;
		gap: 8px;
	}
	.info-value {
		text-align: left;
	}
}
</style>

</head>

<body class="bg-image">

	<%
	String emailId = (String) session.getAttribute("sessionEmail");
	String role = (String) session.getAttribute("role");

	if (emailId == null) {
		request.setAttribute("errorMessage", "👿👿 Unauthorized Access 👿👿");

		RequestDispatcher rd = request.getRequestDispatcher("/admin/admin_login.jsp");
		rd.forward(request, response);

		return;
	}

	if (role == null || !"Admin".equals(role)) {
		request.setAttribute("errorMessage", "👿👿 Wrong Access 👿👿");

		RequestDispatcher rd = request.getRequestDispatcher("/admin/admin_login.jsp");
		rd.forward(request, response);

		return;
	}
	%>
	<%
	int totalHostels = HostelDao.getTotalHostels();

	int approvedHostels = HostelDao.getApprovedHostels();

	int totalContacts = ContactDao.getTotalContacts();

	int totalFeedbacks = FeedbackDao.getTotalFeedbacks();

	int totalQueries = QueryDao.getTotalQueries();
	%>

	<%@ include file="/admin/admin_header1.html"%>

	<div class="container main-div">

		<h1 class="welcome-title text-center">

			<i class="fa-solid fa-user-shield"></i> Welcome Administrator

		</h1>

		<div class="row g-4 align-items-stretch">

			<!-- ================= PROFILE ================= -->

			<div class="col-lg-3">

				<div class="profile-card">

					<h3>

						<i class="fa-solid fa-user-shield"></i> Admin Profile

					</h3>

					<div class="info-row">

						<div class="info-label">

							<i class="fa-solid fa-envelope"></i> Email

						</div>

						<div class="info-value">

							<%=emailId%>

						</div>

					</div>

					<div class="info-row">

						<div class="info-label">

							<i class="fa-solid fa-user-tag"></i> Role

						</div>

						<div class="info-value">

							<%=role%>

						</div>

					</div>

					<div class="info-row">

						<div class="info-label">

							<i class="fa-solid fa-calendar-days"></i> Status

						</div>

						<div class="info-value">Online</div>

					</div>

				</div>

			</div>

			<!-- ================= DASHBOARD ================= -->

			<div class="col-lg-8">

				<div class="row g-3">

					<div class="col-md-6">

						<div class="dashboard-box">

							<i class="fa-solid fa-building"></i>

							<h3><%=totalHostels%></h3>

							<p>Total Hostels</p>

						</div>

					</div>

					<div class="col-md-6">

						<div class="dashboard-box">

							<i class="fa-solid fa-circle-check"></i>

							<h3><%=approvedHostels%></h3>

							<p>Approved Hostels</p>

						</div>

					</div>

					<div class="col-md-6">

						<div class="dashboard-box">

							<i class="fa-solid fa-address-book"></i>

							<h3><%=totalContacts%></h3>

							<p>Total Contacts</p>

						</div>

					</div>

					<div class="col-md-6">

						<div class="dashboard-box">

							<i class="fa-solid fa-comments"></i>

							<h3><%=totalFeedbacks%></h3>

							<p>Total Feedbacks</p>

						</div>

					</div>

					<div class="col-md-12">

						<div class="dashboard-box">

							<i class="fa-solid fa-circle-question"></i>

							<h3><%=totalQueries%></h3>

							<p>Total User Queries</p>

						</div>

					</div>

				</div>

			</div>

		</div>

	</div>

	<%@ include file="/common/footer.html"%>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

	<script src="/ACMFinder/javascript/custom_validation.js"></script>
</body>
</html>