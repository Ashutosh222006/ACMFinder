<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>

<%@ include file="/common/common_css.html"%>

<style>
.bg-image{
	background:
	linear-gradient(rgba(10,15,24,.55), rgba(10,15,24,.55)),
	url("/ACMFinder/images/bg.png");

	background-size: cover;
	background-position: center center;
	background-repeat: no-repeat;
	background-attachment: fixed;

	min-height: 100vh;

	display: flex;
	flex-direction: column;
}

.main-div{
	flex:1;
	display:flex;
	align-items:center;
	justify-content:center;
	padding:60px 20px;
}

.form-div {
	width: 420px;
	margin: auto;
	background: #FFFFFF;
	padding: 35px;
	border-radius: 18px;
	box-shadow: 0 20px 45px rgba(0, 0, 0, .18);
	border-top: 5px solid #D4AF37;
	position:relative;
	z-index:2;
}

.login-icon {
	width: 80px;
	height: 80px;
	margin: auto;
	border-radius: 50%;
	background: #FFF8E7;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 34px;
	color: #D4AF37;
	margin-bottom: 18px;
}

.form-div h3 {
	font-weight: 700;
	color: #0A0F18;
	margin-bottom: 25px;
}

.form-control {
	height: 55px;
	border-radius: 10px;
}

.form-control:focus {
	border-color: #D4AF37;
	box-shadow: 0 0 0 .15rem rgba(212, 175, 55, .25);
}

.btn-login {
	width: 100%;
	height: 50px;
	background: #D4AF37;
	color: #0A0F18;
	border: none;
	border-radius: 10px;
	font-weight: 600;
	font-size: 17px;
	transition: .3s;
}

.btn-login:hover {
	background: #C29B28;
	color: #FFFFFF;
	transform: translateY(-2px);
}

@media ( max-width :576px) {
	.form-div {
		width: 95%;
		padding: 25px;
	}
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
			<div class="login-icon">

				<i class="fa-solid fa-user-shield"></i>

			</div>
			<h3 class="text-center mb-4 fw-bold">Admin Login</h3>

			<form action="/ACMFinder/AdminLogin" method="post"
				class="needs-validation" novalidate>

				<div class="form-floating mb-3">

					<input type="email" name="email" class="form-control" required>

					<label>Email Address</label>

					<div class="invalid-feedback">Email is mandatory.</div>

				</div>

				<div class="form-floating mb-3">

					<input type="password" name="password" class="form-control"
						required> <label>Password</label>

					<div class="invalid-feedback">Password is mandatory.</div>

				</div>

				<div class="text-center">

					<button type="submit" class="btn btn-login">Login</button>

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