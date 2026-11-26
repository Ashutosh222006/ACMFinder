<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Feedback</title>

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
	width: 40%;
	margin: auto;
	border-radius: 10px;
	padding: 20px;
	background: rgba(255, 255, 255, .20);
	backdrop-filter: blur(10px);
	border: 1px solid rgba(255, 255, 255, .3);
	box-shadow: 0 8px 20px rgba(0, 0, 0, .25);
}

.btn-submit {
	background: #2C3E50;
	color: white;
	width: 150px;
	border: none;
}

.btn-submit:hover {
	background: #34495E;
	color: white;
}
</style>

</head>

<body class="bg-image">

	<%
	String emailId = (String) session.getAttribute("sessionEmail");
	String role = (String) session.getAttribute("role");

	if (emailId == null) {
		request.setAttribute("errorMessage", "👿👿 Unauthorized Access 👿👿");

		RequestDispatcher rd = request.getRequestDispatcher("/user/user_login.jsp");

		rd.forward(request, response);

		return;
	}

	if (!"User".equals(role)) {
		request.setAttribute("errorMessage", "👿👿 Wrong Access 👿👿");

		RequestDispatcher rd = request.getRequestDispatcher("/user/user_login.jsp");

		rd.forward(request, response);

		return;
	}
	%>

	<%@ include file="/common/top_header.html"%>

	<%@ include file="/common/header.html"%>

	<%
	String successMsg = (String) request.getAttribute("successMsg");

	if (successMsg != null) {
	%>

	<div
		class="alert alert-success alert-dismissible fade show w-50 mx-auto mt-4">

		<strong><%=successMsg%></strong>

		<button type="button" class="btn-close" data-bs-dismiss="alert"></button>

	</div>

	<%
	}

	String errorMessage = (String) request.getAttribute("errorMessage");

	if (errorMessage != null) {
	%>

	<div
		class="alert alert-danger alert-dismissible fade show w-50 mx-auto mt-4">

		<strong><%=errorMessage%></strong>

		<button type="button" class="btn-close" data-bs-dismiss="alert"></button>

	</div>

	<%
	}
	%>

	<div class="main-div">

		<div class="form-div">

			<h3 class="text-center mb-4 fw-bold">Feedback Form</h3>

			<form action="/ACMFinder/UserFeedback" method="post"
				class="needs-validation" novalidate>

				<div class="mb-3">

					<label class="form-label">Name</label> <input type="text"
						name="name" class="form-control" required>

					<div class="invalid-feedback">Name is mandatory.</div>

				</div>

				<div class="mb-3">

					<label class="form-label">Email</label> <input type="email"
						name="email" class="form-control" value="<%=emailId%>" readonly>

				</div>

				<div class="mb-3">

					<label class="form-label">Rating</label> <select name="rating"
						class="form-select" required>

						<option value="">Select Rating</option>
						<option value="5">★★★★★ Excellent</option>
						<option value="4">★★★★ Very Good</option>
						<option value="3">★★★ Good</option>
						<option value="2">★★ Average</option>
						<option value="1">★ Poor</option>

					</select>

					<div class="invalid-feedback">Please Select Rating.</div>

				</div>

				<div class="mb-3">

					<label class="form-label">Remark</label>

					<textarea name="remark" rows="5" class="form-control" required></textarea>

					<div class="invalid-feedback">Remark is mandatory.</div>

				</div>

				<div class="text-center">

					<button type="submit" class="btn btn-submit">Submit
						Feedback</button>

				</div>

			</form>

		</div>

	</div>

	<%@ include file="/common/footer.html"%>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

	<script src="/ACMFinder/javascript/custom_validation.js"></script>

</body>
</html>