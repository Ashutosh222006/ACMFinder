<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<style>
.work-section {
	padding: 90px 0;
	background: #FFFFFF;
}

.work-title {
	font-size: 40px;
	font-weight: 700;
	color: #0A0F18;
	text-align: center;
	margin-bottom: 15px;
}

.work-title span {
	color: #D4AF37;
}

.work-subtitle {
	max-width: 760px;
	margin: 0 auto 60px;
	text-align: center;
	font-size: 17px;
	line-height: 1.8;
	color: #6B7280;
}

.work-card {
	background: #FFFFFF;
	border: 1px solid #ECECEC;
	border-radius: 20px;
	padding: 35px 25px;
	text-align: center;
	height: 100%;
	position: relative;
	box-shadow: 0 10px 25px rgba(0, 0, 0, .08);
	transition: .35s;
}

.work-card:hover {
	transform: translateY(-8px);
	border-color: #D4AF37;
	box-shadow: 0 15px 35px rgba(212, 175, 55, .25);
}

.step-number {
	position: absolute;
	top: -18px;
	left: 50%;
	transform: translateX(-50%);
	width: 42px;
	height: 42px;
	border-radius: 50%;
	background: #D4AF37;
	color: #FFFFFF;
	font-weight: 700;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 18px;
}

.work-icon {
	width: 90px;
	height: 90px;
	margin: 20px auto;
	border-radius: 50%;
	background: #FFF8E7;
	color: #D4AF37;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 36px;
	transition: .3s;
}

.work-card:hover .work-icon {
	background: #D4AF37;
	color: #FFFFFF;
}

.work-card h5 {
	font-size: 22px;
	font-weight: 700;
	color: #0A0F18;
	margin-bottom: 15px;
}

.work-card p {
	color: #6B7280;
	font-size: 15px;
	line-height: 1.8;
	margin: 0;
}

@media ( max-width :768px) {
	.work-title {
		font-size: 32px;
	}
	.work-subtitle {
		font-size: 15px;
	}
	.work-card {
		margin-bottom: 30px;
	}
}
</style>

<section class="work-section">

	<div class="container">

		<h2 class="work-title">

			How <span>It Works</span>

		</h2>

		<p class="work-subtitle">Finding the perfect Hostel or PG with ACM
			Finder is simple, fast and hassle-free. Follow these four easy steps
			to get started.</p>

		<div class="row g-4">

			<div class="col-md-6 col-lg-3">

				<div class="work-card">

					<div class="step-number">1</div>

					<div class="work-icon">

						<i class="fa-solid fa-magnifying-glass"></i>

					</div>

					<h5>Search</h5>

					<p>Search verified Hostels and PG accommodations based on your
						preferred city and accommodation type.</p>

				</div>

			</div>

			<div class="col-md-6 col-lg-3">

				<div class="work-card">

					<div class="step-number">2</div>

					<div class="work-icon">

						<i class="fa-solid fa-building"></i>

					</div>

					<h5>Explore</h5>

					<p>View detailed property information including facilities,
						rooms, pricing and images before making a decision.</p>

				</div>

			</div>

			<div class="col-md-6 col-lg-3">

				<div class="work-card">

					<div class="step-number">3</div>

					<div class="work-icon">

						<i class="fa-solid fa-phone-volume"></i>

					</div>

					<h5>Contact Owner</h5>

					<p>Get in touch directly with the property owner to ask
						questions and discuss accommodation availability.</p>

				</div>

			</div>

			<div class="col-md-6 col-lg-3">

				<div class="work-card">

					<div class="step-number">4</div>

					<div class="work-icon">

						<i class="fa-solid fa-house-circle-check"></i>

					</div>

					<h5>Move In</h5>

					<p>Choose the best accommodation that fits your needs and enjoy
						a comfortable and secure stay.</p>

				</div>

			</div>

		</div>

	</div>

</section>