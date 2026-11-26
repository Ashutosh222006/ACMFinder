<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Contact Us</title>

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

	<!-- Top Header -->

	<%@ include file="/common/top_header.html"%>

	<!-- Header -->

	<%@ include file="/common/header.html"%>

	<%
	String successMsg = (String) request.getAttribute("successMsg");

	if (successMsg != null) {
	%>

	<div class="alert alert-success alert-dismissible fade show w-50 mx-auto mt-4"
		role="alert">

		<strong><%=successMsg%></strong>

		<button type="button" class="btn-close" data-bs-dismiss="alert"></button>

	</div>

	<%
	}

	String errorMessage = (String) request.getAttribute("errorMessage");

	if (errorMessage != null) {
	%>

	<div class="alert alert-danger alert-dismissible fade show w-50 mx-auto mt-4"
		role="alert">

		<strong><%=errorMessage%></strong>

		<button type="button" class="btn-close" data-bs-dismiss="alert"></button>

	</div>

	<%
	}
	%>

	<div class="main-div">

		<div class="form-div">

			<h3 class="text-center mb-4 fw-bold">Feel Free To Contact Us!</h3>

			<form action="/ACMFinder/ContactUs"
				method="post"
				class="needs-validation"
				novalidate>

				<div class="form-floating mb-3">

					<input type="text"
						name="name"
						class="form-control"
						placeholder="Enter Name"
						required>

					<label>Enter Your Name</label>

					<div class="invalid-feedback">
						Name is mandatory.
					</div>

				</div>

				<div class="form-floating mb-3">

					<input type="text"
						name="phone"
						class="form-control"
						placeholder="Enter Phone"
						required>

					<label>Enter Your Phone Number</label>

					<div class="invalid-feedback">
						Phone Number is mandatory.
					</div>

				</div>

				<div class="form-floating mb-3">

					<input type="email"
						name="email"
						class="form-control"
						placeholder="Enter Email"
						required>

					<label>Email Address</label>

					<div class="invalid-feedback">
						Email is mandatory.
					</div>

				</div>

				<div class="form-floating mb-3">

					<textarea name="question"
						class="form-control"
						style="height:120px"
						placeholder="Enter Question"
						required></textarea>

					<label>Enter Your Question</label>

					<div class="invalid-feedback">
						Question is mandatory.
					</div>

				</div>

				<div class="text-center">

					<button type="submit" class="btn btn-login">
						Submit
					</button>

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