<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<style>


.about-hero{

	height:500px;

	background:
	linear-gradient(rgba(10,15,24,.45),rgba(10,15,24,.60)),
	url("/ACMFinder/images/main.jpg");

	background-size:cover;
	background-position:center center;
	background-repeat:no-repeat;

	display:flex;
	align-items:center;
	justify-content:center;
	text-align:center;

	color:#FFFFFF;

	position:relative;

}

.about-hero .container{

	max-width:950px;

}

.about-hero h1{

	font-size:72px;
	font-weight:800;
	letter-spacing:-2px;
	line-height:1.1;

	margin-bottom:15px;

	text-shadow:0 4px 20px rgba(0,0,0,.45);

}

.about-hero h1 span{

	color:#D4AF37;

}

.about-hero p{

	max-width:800px;
	margin:auto;

	font-size:17px;
	line-height:1.5;

	color:#F3F4F6;

	margin-bottom:45px;

}

.breadcrumb-custom{

	display:inline-flex;
	align-items:center;
	gap:15px;

}

.breadcrumb-custom a{

	background:#D4AF37;
	color:#0A0F18;

	padding:12px 30px;

	border-radius:50px;

	text-decoration:none;

	font-weight:700;

	transition:.3s;

	box-shadow:0 8px 20px rgba(212,175,55,.35);

}

.breadcrumb-custom a:hover{

	background:#C29B28;
	color:#FFFFFF;

	transform:translateY(-3px);

}

.breadcrumb-custom span{

	font-size:17px;
	font-weight:600;
	color:#FFFFFF;

}

@media(max-width:991px){

.about-hero{

	height:560px;

}

.about-hero h1{

	font-size:56px;

}

.about-hero p{

	font-size:18px;

}

}

@media(max-width:768px){

.about-hero{

	height:480px;
	padding:20px;

}

.about-hero h1{

	font-size:38px;

}



.breadcrumb-custom{

	flex-direction:column;
	gap:12px;

}

.breadcrumb-custom a{

	padding:10px 24px;

}

}

.hero-brand{

	font-size:28px;
	font-weight:700;

	color:#D4AF37;

	letter-spacing:2px;

	text-transform:uppercase;

	margin-bottom:30px;

}
</style>

<section class="about-hero">

	<div class="container">

		<h1>About</h1>

<h3 class="hero-brand">

ACM Finder

</h3>
<div class="hero-line"></div>

		<p>

			ACM Finder is a modern accommodation platform designed to help
			students and working professionals discover verified Hostels and PG
			accommodations with complete confidence. We connect users with
			trusted property owners through a secure, transparent and
			user-friendly platform, making the accommodation search experience
			faster, easier and more reliable.

		</p>

		<div class="breadcrumb-custom">

			<a href="/ACMFinder/jsp/home.jsp">

				<i class="fa-solid fa-house me-2"></i>

				Home

			</a>

			<span>

				<i class="fa-solid fa-angle-right"></i>

				&nbsp; About Us

			</span>

		</div>

	</div>

</section>