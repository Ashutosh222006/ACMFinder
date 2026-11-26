<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<style>
.facility-section {
	padding: 80px 0;
	background: #F8F9FA;
}

.facility-heading {
	font-size: 38px;
	font-weight: 700;
	color: #0A0F18;
	text-align: center;
}

.facility-heading i {
	color: #D4AF37;
	margin-right: 10px;
}

.facility-subheading {
	font-size: 17px;
	color: #6B7280;
	max-width: 760px;
	margin: 15px auto 55px;
	line-height: 1.8;
	text-align: center;
}

.facility-box {
	background: #FFFFFF;
	border-radius: 18px;
	padding: 35px 20px;
	text-align: center;
	height: 100%;
	border: 1px solid #ECECEC;
	box-shadow: 0 10px 25px rgba(0, 0, 0, .08);
	transition: .35s;
}

.facility-box:hover {
	transform: translateY(-8px);
	border-color: #D4AF37;
	box-shadow: 0 15px 35px rgba(212, 175, 55, .25);
}

.facility-icon {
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

.facility-box:hover .facility-icon {
	background: #D4AF37;
	color: #FFFFFF;
}

.facility-box h5 {
	font-weight: 700;
	color: #0A0F18;
	margin-bottom: 12px;
}

.facility-box p {
	color: #6B7280;
	font-size: 15px;
	line-height: 1.7;
	margin: 0;
}

@media ( max-width :768px) {
	.facility-heading {
		font-size: 30px;
	}
	.facility-subheading {
		font-size: 15px;
	}
}
</style>

<section class="facility-section">

	<div class="container">

		<h2 class="facility-heading">

			<i class="fa-solid fa-star"></i> Popular Facilities

		</h2>

		<p class="facility-subheading">Experience modern amenities
			designed to provide a safe, comfortable and convenient stay in our
			verified Hostels and PG accommodations.</p>

		<div class="row g-4">

			<div class="col-md-6 col-lg-3">

				<div class="facility-box">

					<div class="facility-icon">

						<i class="fa-solid fa-wifi"></i>

					</div>

					<h5>High-Speed WiFi</h5>

					<p>Stay connected with reliable internet access for study, work
						and entertainment.</p>

				</div>

			</div>

			<div class="col-md-6 col-lg-3">

				<div class="facility-box">

					<div class="facility-icon">

						<i class="fa-solid fa-utensils"></i>

					</div>

					<h5>Healthy Food</h5>

					<p>Fresh, hygienic and nutritious meals served daily for all
						residents.</p>

				</div>

			</div>

			<div class="col-md-6 col-lg-3">

				<div class="facility-box">

					<div class="facility-icon">

						<i class="fa-solid fa-square-parking"></i>

					</div>

					<h5>Parking</h5>

					<p>Dedicated parking space for two-wheelers and four-wheelers.

					</p>

				</div>

			</div>

			<div class="col-md-6 col-lg-3">

				<div class="facility-box">

					<div class="facility-icon">

						<i class="fa-solid fa-shirt"></i>

					</div>

					<h5>Laundry</h5>

					<p>Convenient laundry services to make your daily life easier.

					</p>

				</div>

			</div>

			<div class="col-md-6 col-lg-3">

				<div class="facility-box">

					<div class="facility-icon">

						<i class="fa-solid fa-video"></i>

					</div>

					<h5>24×7 CCTV</h5>

					<p>Continuous CCTV surveillance for enhanced safety and
						security.</p>

				</div>

			</div>

			<div class="col-md-6 col-lg-3">

				<div class="facility-box">

					<div class="facility-icon">

						<i class="fa-solid fa-bolt"></i>

					</div>

					<h5>Power Backup</h5>

					<p>Reliable power backup ensures uninterrupted electricity
						supply.</p>

				</div>

			</div>

			<div class="col-md-6 col-lg-3">

				<div class="facility-box">

					<div class="facility-icon">

						<i class="fa-solid fa-book-open"></i>

					</div>

					<h5>Study Area</h5>

					<p>Dedicated quiet spaces designed for focused study and
						learning.</p>

				</div>

			</div>

			<div class="col-md-6 col-lg-3">

				<div class="facility-box">

					<div class="facility-icon">

						<i class="fa-solid fa-broom"></i>

					</div>

					<h5>Housekeeping</h5>

					<p>Regular housekeeping services help maintain a clean
						environment.</p>

				</div>

			</div>

		</div>

	</div>

</section>