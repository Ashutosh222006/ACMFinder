<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Owner Login</title>

<%@ include file="/common/common_css.html"%>

<style>
.bg-image {
	background-image: url("/ACMFinder/images/bg.png");
	background-size: cover;
	background-repeat: no-repeat;
}

.main-div {
	padding-top: 50px;
	padding-bottom: 50px;
}

.form-div {
	width: 35%;
	margin: auto;
	border-radius: 10px;
	padding: 20px;
	background: rgba(255, 255, 255, 0.20);
	backdrop-filter: blur(10px);
	border: 1px solid rgba(255, 255, 255, 0.3);
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.25);
}

.btn-login {
	background: #2C3E50;
	color: white;
	border: none;
	width: 120px;
}

.btn-login:hover {
	background: #34495E;
	color: white;
}
</style>

</head>

<body class="bg-image">

	<%@ include file="/common/top_header.html"%>

	<%@ include file="/common/header.html"%>

	<%
	String successMsg = (String) request.getAttribute("successMsg");

	if (successMsg != null) {
	%>

	<div
		class="alert alert-success alert-dismissible fade show w-50 mx-auto mt-4"
		role="alert">

		<strong><%=successMsg%></strong>

		<button type="button" class="btn-close"
			data-bs-dismiss="alert"></button>

	</div>

	<%
	}

	String errorMessage = (String) request.getAttribute("errorMessage");

	if (errorMessage != null) {
	%>

	<div
		class="alert alert-danger alert-dismissible fade show w-50 mx-auto mt-4"
		role="alert">

		<strong><%=errorMessage%></strong>

		<button type="button" class="btn-close"
			data-bs-dismiss="alert"></button>

	</div>

	<%
	}
	%>

	<div class="main-div">

		<div class="form-div">

			<h3 class="text-center mb-4 fw-bold">Owner Login</h3>

			<form action="/ACMFinder/OwnerLogin"
				method="post"
				class="needs-validation"
				novalidate>

				<div class="form-floating mb-3">

					<input type="email"
						name="email"
						class="form-control"
						placeholder="Email"
						required>

					<label>Email Address</label>

					<div class="invalid-feedback">
						Email is mandatory.
					</div>

				</div>

				<div class="form-floating mb-3">

					<input type="password"
						name="password"
						class="form-control"
						placeholder="Password"
						required>

					<label>Password</label>

					<div class="invalid-feedback">
						Password is mandatory.
					</div>

				</div>

				<div class="text-center">

					<button type="submit"
						class="btn btn-login">

						Login

					</button>

				</div>

				<div class="text-center mt-3">

					Don't have an account?

					<a href="/ACMFinder/owner/owner_registration.jsp">
						Register Here
					</a>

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