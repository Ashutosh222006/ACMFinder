<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<style>
.why-section {
	padding: 80px 0;
	background: #FFFFFF;
}

.why-title {
	font-size: 38px;
	font-weight: 700;
	color: #0A0F18;
	text-align: center;
}

.why-title i {
	color: #D4AF37;
	margin-right: 10px;
}

.why-subtitle {
	font-size: 17px;
	color: #6B7280;
	max-width: 760px;
	margin: 15px auto 55px;
	line-height: 1.8;
	text-align: center;
}

.why-card {
	background: #FFFFFF;
	border: 1px solid #ECECEC;
	border-radius: 18px;
	padding: 35px 25px;
	text-align: center;
	height: 100%;
	box-shadow: 0 10px 25px rgba(0, 0, 0, .08);
	transition: .35s;
}

.why-card:hover {
	transform: translateY(-8px);
	border-color: #D4AF37;
	box-shadow: 0 15px 35px rgba(212, 175, 55, .25);
}

.why-icon {
	width: 85px;
	height: 85px;
	border-radius: 50%;
	background: #FFF8E7;
	color: #D4AF37;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 34px;
	margin: 0 auto 22px;
	transition: .3s;
}

.why-card:hover .why-icon {
	background: #D4AF37;
	color: #FFFFFF;
}

.why-card h5 {
	font-size: 22px;
	font-weight: 700;
	color: #0A0F18;
	margin-bottom: 12px;
}

.why-card p {
	color: #6B7280;
	font-size: 15px;
	line-height: 1.7;
	margin: 0;
}

@media ( max-width :768px) {
	.why-title {
		font-size: 30px;
	}
	.why-subtitle {
		font-size: 15px;
	}
}
</style>

<section class="why-section">

	<div class="container">

		<h2 class="why-title">

			<i class="fa-solid fa-award"></i> Why Choose ACM Finder?

		</h2>

		<p class="why-subtitle">ACM Finder helps students and working
			professionals discover verified Hostels and PG accommodations with
			trusted owners, modern facilities and a seamless search experience.</p>

		<div class="row g-4">

			<div class="col-md-6 col-lg-4">

				<div class="why-card">

					<div class="why-icon">

						<i class="fa-solid fa-circle-check"></i>

					</div>

					<h5>Verified Listings</h5>

					<p>Every Hostel and PG is verified before being published to
						ensure authenticity and trust.</p>

				</div>

			</div>

			<div class="col-md-6 col-lg-4">

				<div class="why-card">

					<div class="why-icon">

						<i class="fa-solid fa-user-shield"></i>

					</div>

					<h5>Trusted Owners</h5>

					<p>Connect directly with genuine property owners without
						unnecessary intermediaries.</p>

				</div>

			</div>

			<div class="col-md-6 col-lg-4">

				<div class="why-card">

					<div class="why-icon">

						<i class="fa-solid fa-magnifying-glass"></i>

					</div>

					<h5>Easy Search</h5>

					<p>Search accommodations by city, accommodation type and
						available facilities within seconds.</p>

				</div>

			</div>

			<div class="col-md-6 col-lg-4">

				<div class="why-card">

					<div class="why-icon">

						<i class="fa-solid fa-wifi"></i>

					</div>

					<h5>Modern Facilities</h5>

					<p>Explore hostels offering WiFi, healthy food, laundry,
						parking and other essential amenities.</p>

				</div>

			</div>

			<div class="col-md-6 col-lg-4">

				<div class="why-card">

					<div class="why-icon">

						<i class="fa-solid fa-headset"></i>

					</div>

					<h5>Quick Support</h5>

					<p>Get in touch with property owners quickly and receive timely
						responses to your queries.</p>

				</div>

			</div>

			<div class="col-md-6 col-lg-4">

				<div class="why-card">

					<div class="why-icon">

						<i class="fa-solid fa-handshake"></i>

					</div>

					<h5>Reliable Platform</h5>

					<p>A secure and user-friendly platform designed to simplify
						your accommodation search journey.</p>

				</div>

			</div>

		</div>

	</div>

</section>