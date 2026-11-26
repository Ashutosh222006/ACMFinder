<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home</title>

<%@ include file="/common/common_css.html"%>

<style>

.section-title {
	font-size: 38px;
	font-weight: 700;
	color: #0A0F18;
	margin-bottom: 15px;
	text-align: center;
}

.section-subtitle {
	font-size: 17px;
	color: #6c757d;
	text-align: center;
	margin-bottom: 45px;
}

.accordion {
	width: 75%;
	margin: auto;
	margin-bottom: 70px;
	border-radius: 15px;
	overflow: hidden;
}

.accordion-button {
	font-weight: 600;
}

.accordion-button:not(.collapsed) {
	background: #0A0F18;
	color: #FFFFFF;
}

.accordion-button:focus {
	box-shadow: none;
	border-color: #D4AF37;
}

.main-content {
	background: #FFFFFF;
}

.section-title {
	font-size: 40px;
	font-weight: 700;
	color: #0A0F18;
}

.section-title i {
	color: #D4AF37;
	margin-right: 10px;
}

.section-subtitle {
	max-width: 750px;
	margin: 15px auto 50px;
	line-height: 1.8;
	font-size: 17px;
	color: #6B7280;
}

@media ( max-width :768px) {
	.carousel-box {
		height: 280px;
		padding: 10px;
	}
	.accordion {
		width: 95%;
	}
	.section-title {
		font-size: 28px;
	}
}

/* ================= HERO VIDEO ================= */

.hero-video{
	position:relative;
	width:100%;
	height:100vh;
	overflow:hidden;
}

.hero-video video{
	position:absolute;
	top:50%;
	left:50%;
	width:100%;
	height:100%;
	object-fit:cover;
	transform:translate(-50%,-50%);
}

.hero-overlay{
	position:absolute;
	top:0;
	left:0;
	width:100%;
	height:100%;
	background:linear-gradient(rgba(10,15,24,.45),rgba(10,15,24,.65));
	display:flex;
	align-items:center;
	justify-content:center;
	text-align:center;
	color:#FFFFFF;
}

.hero-overlay .container{
	max-width:900px;
}

.hero-overlay h1{
	font-size:68px;
	font-weight:800;
	line-height:1.2;
	margin-bottom:20px;
}

.hero-overlay h1 span{
	color:#D4AF37;
}

.hero-overlay p{
	font-size:20px;
	line-height:1.8;
	max-width:760px;
	margin:0 auto 40px;
	color:#F3F4F6;
}

.hero-buttons{
	display:flex;
	justify-content:center;
	gap:20px;
	flex-wrap:wrap;
}

.btn-gold{
	background:#D4AF37;
	color:#0A0F18;
	padding:15px 38px;
	border-radius:50px;
	font-weight:600;
	text-decoration:none;
	transition:.3s;
}

.btn-gold:hover{
	background:#C29B28;
	color:#FFFFFF;
	transform:translateY(-3px);
}

.hero-buttons .btn-outline-light{
	padding:15px 38px;
	border-radius:50px;
	font-weight:600;
	border:2px solid #FFFFFF;
	text-decoration:none;
}

.hero-buttons .btn-outline-light:hover{
	background:#FFFFFF;
	color:#0A0F18;
}

@media(max-width:768px){

.hero-video{
	height:75vh;
}

.hero-overlay h1{
	font-size:38px;
}

.hero-overlay p{
	font-size:16px;
	padding:0 20px;
}

.hero-buttons{
	flex-direction:column;
	align-items:center;
}

.btn-gold,
.hero-buttons .btn-outline-light{
	width:260px;
}

}
</style>

</head>

<body>

	<!-- Top Header -->

	<%@ include file="/common/top_header.html"%>

	<!-- Header -->

	<%@ include file="/common/header.html"%>

	<div class="main-div">


		<!-- ================= HERO VIDEO ================= -->

		<!-- ================= HERO VIDEO ================= -->

<section class="hero-video">

	<video autoplay muted loop playsinline preload="auto">

    <source
        src="${pageContext.request.contextPath}/vedio/make_vedio_Bhai_agar_AI_se_vid (1).mp4"
        type="video/mp4">

    Your browser does not support the video tag.

</video>

	<div class="hero-overlay">

		<div class="container">

			<h1>

				Find Your Perfect
				<span>Hostel & PG</span>

			</h1>

			<p>

				Discover verified Hostels and PG accommodations with trusted
				property owners, modern amenities and a seamless search
				experience across multiple cities.

			</p>

			<div class="hero-buttons">

				<a href="${pageContext.request.contextPath}/SearchHostel"
					class="btn btn-gold">

					<i class="fa-solid fa-magnifying-glass me-2"></i>

					Search Accommodation

				</a>

				<a href="${pageContext.request.contextPath}/owner/owner_registration.jsp"
					class="btn btn-outline-light">

					<i class="fa-solid fa-user-plus me-2"></i>

					Become an Owner

				</a>

			</div>

		</div>

	</div>

</section>

		<div class="main-content">

			<%@ include file="/common/quick_search.jsp"%>

			<%@ include file="/common/section_divider.jsp"%>

			<%@ include file="/common/why_choose.jsp"%>

			<%@ include file="/common/section_divider.jsp"%>

			<%@ include file="/common/popular_facilities.jsp"%>

			<%@ include file="/common/section_divider.jsp"%>

			<%@ include file="/common/featured_hostels.jsp"%>

			<%@ include file="/common/section_divider.jsp"%>

			<%@ include file="/common/owner_cta.jsp"%>

			<%@ include file="/common/section_divider.jsp"%>

		</div>
	</div>

	<div class="container mt-5">

		<h2 class="section-title" class="text-center fw-bold mb-4"
			style="color: #0A0F18; margin-top: 80px;">

			<i class="fa-solid fa-circle-question" style="color: #D4AF37;"></i>

			Frequently Asked Questions

		</h2>

		<p class="section-subtitle">Find answers to the most commonly
			asked questions about searching accommodations, owner registration,
			hostel verification and platform services.</p>

	</div>

	<div class="accordion" id="accordionExample">

		<div class="accordion-item">

			<h2 class="accordion-header">

				<button class="accordion-button" type="button"
					data-bs-toggle="collapse" data-bs-target="#collapseOne">

					How can I search for accommodation?</button>

			</h2>

			<div id="collapseOne" class="accordion-collapse collapse show"
				data-bs-parent="#accordionExample">

				<div class="accordion-body">Users can search Hostels and PG
					accommodations by city, type and available facilities.</div>

			</div>

		</div>

		<div class="accordion-item">

			<h2 class="accordion-header">

				<button class="accordion-button collapsed" type="button"
					data-bs-toggle="collapse" data-bs-target="#collapseTwo">

					Is registration mandatory?</button>

			</h2>

			<div id="collapseTwo" class="accordion-collapse collapse"
				data-bs-parent="#accordionExample">

				<div class="accordion-body">Yes. Registration is required for
					users and owners.</div>

			</div>

		</div>

		<div class="accordion-item">

			<h2 class="accordion-header">

				<button class="accordion-button collapsed" type="button"
					data-bs-toggle="collapse" data-bs-target="#collapseThree">

					Can owners update hostel details?</button>

			</h2>

			<div id="collapseThree" class="accordion-collapse collapse"
				data-bs-parent="#accordionExample">

				<div class="accordion-body">Yes. Owners can update hostel,
					room and facility details anytime.</div>

			</div>

		</div>

		<div class="accordion-item">

			<h2 class="accordion-header">

				<button class="accordion-button collapsed" type="button"
					data-bs-toggle="collapse" data-bs-target="#collapseFour">

					Are hostels verified?</button>

			</h2>

			<div id="collapseFour" class="accordion-collapse collapse"
				data-bs-parent="#accordionExample">

				<div class="accordion-body">Yes. Every hostel is verified by
					the Admin before listing.</div>

			</div>

		</div>

		<div class="accordion-item">

			<h2 class="accordion-header">

				<button class="accordion-button collapsed" type="button"
					data-bs-toggle="collapse" data-bs-target="#collapseFive">

					Can users contact owners?</button>

			</h2>

			<div id="collapseFive" class="accordion-collapse collapse"
				data-bs-parent="#accordionExample">

				<div class="accordion-body">Yes. Users can contact owners and
					post queries.</div>

			</div>

		</div>

		<div class="accordion-item">

			<h2 class="accordion-header">

				<button class="accordion-button collapsed" type="button"
					data-bs-toggle="collapse" data-bs-target="#collapseSix">

					Is online booking available?</button>

			</h2>

			<div id="collapseSix" class="accordion-collapse collapse"
				data-bs-parent="#accordionExample">

				<div class="accordion-body">Currently online booking is not
					available.</div>

			</div>

		</div>

		<div class="accordion-item">

			<h2 class="accordion-header">

				<button class="accordion-button collapsed" type="button"
					data-bs-toggle="collapse" data-bs-target="#collapseSeven">

					Can users submit feedback?</button>

			</h2>

			<div id="collapseSeven" class="accordion-collapse collapse"
				data-bs-parent="#accordionExample">

				<div class="accordion-body">Yes. Registered users can submit
					feedback.</div>

			</div>

		</div>

		<div class="accordion-item">

			<h2 class="accordion-header">

				<button class="accordion-button collapsed" type="button"
					data-bs-toggle="collapse" data-bs-target="#collapseEight">

					Is Accommodation Finder free?</button>

			</h2>

			<div id="collapseEight" class="accordion-collapse collapse"
				data-bs-parent="#accordionExample">

				<div class="accordion-body">Yes. It is completely free for
					accommodation seekers.</div>

			</div>

		</div>

	</div>

	<%@ include file="/common/footer.html"%>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>