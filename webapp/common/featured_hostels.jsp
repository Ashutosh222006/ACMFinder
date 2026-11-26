<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<style>
.featured-section {
	padding: 80px 0;
	background: #F8F9FA;
}

.featured-heading {
	font-size: 38px;
	font-weight: 700;
	color: #0A0F18;
}

.featured-heading i {
	color: #D4AF37;
	margin-right: 10px;
}

.featured-subtitle {
	max-width: 760px;
	margin: 15px auto 55px;
	color: #6B7280;
	font-size: 17px;
	line-height: 1.8;
}

.hostel-card {
	background: #fff;
	border-radius: 18px;
	overflow: hidden;
	border: 1px solid #ECECEC;
	box-shadow: 0 10px 25px rgba(0, 0, 0, .08);
	transition: .35s;
}

.hostel-card:hover {
	transform: translateY(-8px);
	box-shadow: 0 18px 35px rgba(212, 175, 55, .20);
}

.hostel-card img {
	width: 100%;
	height: 230px;
	object-fit: cover;
}

.hostel-content {
	padding: 22px;
}

.hostel-title {
	font-size: 22px;
	font-weight: 700;
	color: #0A0F18;
}

.hostel-info {
	color: #6B7280;
	font-size: 15px;
	margin: 8px 0;
}

.hostel-price {
	font-size: 22px;
	font-weight: 700;
	color: #D4AF37;
}

.view-btn {
	background: #0A0F18;
	color: #fff;
	border-radius: 50px;
	padding: 10px 28px;
	text-decoration: none;
	font-weight: 600;
	display: inline-block;
	margin-top: 15px;
	transition: .3s;
}

.view-btn:hover {
	background: #D4AF37;
	color: #0A0F18;
}

.star {
	color: #FFC107;
}
</style>

<section class="featured-section">

	<div class="container">

		<div class="text-center">

			<h2 class="featured-heading">

				<i class="fa-solid fa-building"></i> Featured Hostels & PGs

			</h2>

			<p class="featured-subtitle">Explore our most popular verified
				Hostels and PG accommodations offering modern facilities,
				comfortable living and affordable pricing.</p>

		</div>

		<div class="row g-4">

			<!-- Card 1 -->

			<div class="col-lg-4">

				<div class="hostel-card">

					<img src="/ACMFinder/images/boys_hostel.jpg">

					<div class="hostel-content">

						<h4 class="hostel-title">Sunrise Boys Hostel</h4>

						<p class="hostel-info">

							<i class="fa-solid fa-location-dot text-warning"></i> Lucknow

						</p>

						<p class="hostel-info">

							<i class="fa-solid fa-building text-warning"></i> Boys Hostel

						</p>

						<p class="hostel-info">

							<span class="star"> ★★★★★ </span> (4.9)

						</p>

						<div class="hostel-price">₹6,500 / Month</div>

						<a href="#" class="view-btn"> View Details </a>

					</div>

				</div>

			</div>

			<!-- Card 2 -->

			<div class="col-lg-4">

				<div class="hostel-card">

					<img src="/ACMFinder/images/girls_hostel.jpg">

					<div class="hostel-content">

						<h4 class="hostel-title">Royal Girls PG</h4>

						<p class="hostel-info">

							<i class="fa-solid fa-location-dot text-warning"></i> Kanpur

						</p>

						<p class="hostel-info">

							<i class="fa-solid fa-building text-warning"></i> Girls PG

						</p>

						<p class="hostel-info">

							<span class="star"> ★★★★★ </span> (4.8)

						</p>

						<div class="hostel-price">₹7,200 / Month</div>

						<a href="#" class="view-btn"> View Details </a>

					</div>

				</div>

			</div>

			<!-- Card 3 -->

			<div class="col-lg-4">

				<div class="hostel-card">

					<img src="/ACMFinder/images/twins.jpg">

					<div class="hostel-content">

						<h4 class="hostel-title">Comfort Stay PG</h4>

						<p class="hostel-info">

							<i class="fa-solid fa-location-dot text-warning"></i> Prayagraj

						</p>

						<p class="hostel-info">

							<i class="fa-solid fa-building text-warning"></i> Boys PG

						</p>

						<p class="hostel-info">

							<span class="star"> ★★★★★ </span> (4.7)

						</p>

						<div class="hostel-price">₹5,800 / Month</div>

						<a href="#" class="view-btn"> View Details </a>

					</div>

				</div>

			</div>

		</div>

	</div>

</section>