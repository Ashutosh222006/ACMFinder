<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<style>
.owner-section{
	padding:100px 0;
	background:linear-gradient(135deg,#0A0F18,#1A202C);
	color:#F9FAFB;
	overflow:hidden;
}

.owner-title{
	font-size:48px;
	font-weight:700;
	line-height:1.2;
	margin-bottom:10px;
}

.owner-title span{
	color:#D4AF37;
}

.owner-subtitle{
	font-size:20px;
	font-weight:600;
	color:#D4AF37;
	margin-bottom:25px;
}

.owner-text{
	font-size:17px;
	line-height:1.9;
	color:#E5E7EB;
	margin-bottom:40px;
	max-width:95%;
}

.owner-feature{
	font-size:17px;
	margin-bottom:18px;
	font-weight:500;
}

.owner-feature i{
	color:#D4AF37;
	margin-right:12px;
	font-size:18px;
}

.owner-btn{
	display:inline-block;
	padding:15px 42px;
	background:#D4AF37;
	color:#0A0F18;
	text-decoration:none;
	font-size:17px;
	font-weight:700;
	border-radius:50px;
	transition:.35s;
	box-shadow:0 12px 30px rgba(212,175,55,.25);
}

.owner-btn:hover{
	background:#C29B28;
	color:#FFFFFF;
	transform:translateY(-4px);
	box-shadow:0 18px 40px rgba(212,175,55,.35);
}

.owner-image{
	width:100%;
	max-width:760px;
	border-radius:22px;
	box-shadow:0 25px 60px rgba(0,0,0,.40);
	transition:.4s ease;
}

.owner-image:hover{
	transform:translateY(-6px) scale(1.02);
}

@media(max-width:991px){

.owner-section{
	padding:70px 0;
}

.owner-title{
	font-size:36px;
	text-align:center;
}

.owner-subtitle{
	text-align:center;
	font-size:18px;
}

.owner-text{
	text-align:center;
	max-width:100%;
}

.owner-feature{
	font-size:16px;
}

.owner-btn{
	width:100%;
	text-align:center;
}

.owner-image{
	margin-top:50px;
	max-width:100%;
}

}
</style>

<section class="owner-section">

	<div class="container">

		<div class="row align-items-center">

			<!-- Left Content -->

			<div class="col-lg-5">

				<h2 class="owner-title">

					Grow Your <span>Hostel Business</span>

				</h2>

				<div class="owner-subtitle">

					List Your Property on ACM Finder

				</div>

				<p class="owner-text">

					Join ACM Finder and connect your Hostel or PG with thousands
					of students and working professionals searching for trusted
					accommodation. Manage your property, update room details,
					increase visibility and grow your business through one reliable
					platform.

				</p>

				<div class="owner-feature">

					<i class="fa-solid fa-circle-check"></i>

					List Your Property in Minutes

				</div>

				<div class="owner-feature">

					<i class="fa-solid fa-circle-check"></i>

					Reach More Students & Professionals

				</div>

				<div class="owner-feature">

					<i class="fa-solid fa-circle-check"></i>

					Manage Rooms & Pricing Easily

				</div>

				<div class="owner-feature">

					<i class="fa-solid fa-circle-check"></i>

					Increase Visibility & Bookings

				</div>

				<br>

				<a href="/ACMFinder/owner/owner_registration.jsp"
					class="owner-btn">

					<i class="fa-solid fa-user-plus me-2"></i>

					Become an Owner

				</a>

			</div>

			<!-- Right Image -->

			<div class="col-lg-7 text-center">

				<img
					src="/ACMFinder/images/indian_owner.jpg"
					class="img-fluid owner-image"
					alt="Indian Hostel Owner">

			</div>

		</div>

	</div>

</section>