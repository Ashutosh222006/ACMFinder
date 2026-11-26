<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<style>
.mission-section {
	padding: 90px 0;
	background: #F8F9FA;
}

.mv-title {
	text-align: center;
	font-size: 40px;
	font-weight: 700;
	color: #0A0F18;
	margin-bottom: 15px;
}

.mv-title span {
	color: #D4AF37;
}

.mv-subtitle {
	text-align: center;
	max-width: 760px;
	margin: auto auto 60px;
	font-size: 17px;
	line-height: 1.8;
	color: #6B7280;
}

.mv-card {
	background: #FFFFFF;
	border: 1px solid #ECECEC;
	border-radius: 20px;
	padding: 45px 35px;
	height: 100%;
	box-shadow: 0 10px 25px rgba(0, 0, 0, .08);
	transition: .35s;
}

.mv-card:hover {
	transform: translateY(-8px);
	border-color: #D4AF37;
	box-shadow: 0 15px 35px rgba(212, 175, 55, .25);
}

.mv-icon {
	width: 90px;
	height: 90px;
	border-radius: 50%;
	background: #FFF8E7;
	color: #D4AF37;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 38px;
	margin-bottom: 25px;
	transition: .3s;
}

.mv-card:hover .mv-icon {
	background: #D4AF37;
	color: #FFFFFF;
}

.mv-card h3 {
	font-size: 28px;
	font-weight: 700;
	color: #0A0F18;
	margin-bottom: 18px;
}

.mv-card p {
	font-size: 16px;
	line-height: 1.9;
	color: #6B7280;
	text-align: justify;
}

@media ( max-width :768px) {
	.mv-title {
		font-size: 32px;
	}
	.mv-card {
		margin-bottom: 25px;
	}
}
</style>

<section class="mission-section">

	<div class="container">

		<h2 class="mv-title">

			Our <span>Mission & Vision</span>

		</h2>

		<p class="mv-subtitle">Driven by innovation, trust and
			transparency, ACM Finder is committed to making accommodation
			searching easier for everyone.</p>

		<div class="row g-4">

			<div class="col-lg-6">

				<div class="mv-card">

					<div class="mv-icon">

						<i class="fa-solid fa-bullseye"></i>

					</div>

					<h3>Our Mission</h3>

					<p>Our mission is to simplify the accommodation search process
						by providing a secure, transparent and user-friendly platform
						where students and working professionals can discover verified
						Hostels and PG accommodations. We aim to connect users with
						trusted property owners while ensuring a smooth and hassle-free
						experience.</p>

				</div>

			</div>

			<div class="col-lg-6">

				<div class="mv-card">

					<div class="mv-icon">

						<i class="fa-solid fa-eye"></i>

					</div>

					<h3>Our Vision</h3>

					<p>Our vision is to become one of India's most trusted
						accommodation platforms by building a reliable ecosystem that
						benefits both accommodation seekers and property owners. We strive
						to make finding quality living spaces faster, smarter and more
						accessible through modern technology.</p>

				</div>

			</div>

		</div>

	</div>

</section>