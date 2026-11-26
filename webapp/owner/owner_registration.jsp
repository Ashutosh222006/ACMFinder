<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Owner Registration</title>

<%@ include file="/common/common_css.html"%>

<style>
.bg-image {
	background-image: url("/ACMFinder/images/bg4.png");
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
	background: rgba(255, 255, 255, 0.20);
	backdrop-filter: blur(10px);
	border: 1px solid rgba(255, 255, 255, 0.3);
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.25);
}

.btn-login {
	background: #2C3E50;
	color: white;
	border: none;
	width: 150px;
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

			<h3 class="text-center mb-4 fw-bold">Owner Registration</h3>

			<form action="/ACMFinder/OwnerRegistration"
				method="post"
				class="needs-validation"
				novalidate>

				<div class="mb-3">

					<label class="form-label">Full Name</label>

					<input type="text"
						name="name"
						class="form-control"
						required>

					<div class="invalid-feedback">
						Name is mandatory.
					</div>

				</div>

				<div class="row">

					<div class="col-md-6 mb-3">

						<label class="form-label">Email</label>

						<input type="email"
							name="email"
							class="form-control"
							required>

						<div class="invalid-feedback">
							Email is mandatory.
						</div>

					</div>

					<div class="col-md-6 mb-3">

						<label class="form-label">Password</label>

						<input type="password"
							name="password"
							class="form-control"
							required>

						<div class="invalid-feedback">
							Password is mandatory.
						</div>

					</div>

				</div>

				<div class="mb-3">

					<label class="form-label">Phone Number</label>

					<input type="text"
						name="phone"
						class="form-control"
						required>

					<div class="invalid-feedback">
						Phone Number is mandatory.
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
							City is mandatory.
						</div>

					</div>

					<div class="col-md-6 mb-3">

						<label class="form-label">State</label>

						<select name="State"
							class="form-select"
							required>

							<option value="">Choose...</option>

							<option>Andhra Pradesh</option>
							<option>Arunachal Pradesh</option>
							<option>Assam</option>
							<option>Bihar</option>
							<option>Chhattisgarh</option>
							<option>Goa</option>
							<option>Gujarat</option>
							<option>Haryana</option>
							<option>Himachal Pradesh</option>
							<option>Jharkhand</option>
							<option>Karnataka</option>
							<option>Kerala</option>
							<option>Madhya Pradesh</option>
							<option>Maharashtra</option>
							<option>Manipur</option>
							<option>Meghalaya</option>
							<option>Mizoram</option>
							<option>Nagaland</option>
							<option>Odisha</option>
							<option>Punjab</option>
							<option>Rajasthan</option>
							<option>Sikkim</option>
							<option>Tamil Nadu</option>
							<option>Telangana</option>
							<option>Tripura</option>
							<option>Uttar Pradesh</option>
							<option>Uttarakhand</option>
							<option>West Bengal</option>
							<option>Andaman and Nicobar Islands</option>
							<option>Chandigarh</option>
							<option>Dadra and Nagar Haveli and Daman and Diu</option>
							<option>Delhi</option>
							<option>Jammu and Kashmir</option>
							<option>Ladakh</option>
							<option>Lakshadweep</option>
							<option>Puducherry</option>

						</select>

						<div class="invalid-feedback">
							State is mandatory.
						</div>

					</div>

				</div>

				<div class="text-center mt-4">

					<button type="submit"
						class="btn btn-login">

						Register

					</button>

				</div>

				<div class="text-center mt-3">

					Already have an account?

					<a href="/ACMFinder/owner/owner_login.jsp">
						Login Here
					</a>

				</div>

			</form>

		</div>

	</div>

	<%@ include file="/common/footer.html"%>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

	<script src="/ACMFinder/javascript/custom_validation.js"></script>

</body>
</html>