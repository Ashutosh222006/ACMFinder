<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<style>
.values-section {
	padding: 90px 0;
	background: #F8F9FA;
}

.values-title {
	font-size: 40px;
	font-weight: 700;
	color: #0A0F18;
	text-align: center;
	margin-bottom: 15px;
}

.values-title span {
	color: #D4AF37;
}

.values-subtitle {
	max-width: 760px;
	margin: 0 auto 60px;
	text-align: center;
	font-size: 17px;
	line-height: 1.8;
	color: #6B7280;
}

.value-card {
	background: #FFFFFF;
	border: 1px solid #ECECEC;
	border-radius: 20px;
	padding: 40px 25px;
	text-align: center;
	height: 100%;
	box-shadow: 0 10px 25px rgba(0, 0, 0, .08);
	transition: .35s;
}

.value-card:hover {
	transform: translateY(-8px);
	border-color: #D4AF37;
	box-shadow: 0 15px 35px rgba(212, 175, 55, .25);
}

.value-icon {
	width: 90px;
	height: 90px;
	margin: 0 auto 25px;
	border-radius: 50%;
	background: #FFF8E7;
	color: #D4AF37;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 38px;
	transition: .3s;
}

.value-card:hover .value-icon {
	background: #D4AF37;
	color: #FFFFFF;
}

.value-card h4 {
	font-size: 24px;
	font-weight: 700;
	color: #0A0F18;
	margin-bottom: 15px;
}

.value-card p {
	font-size: 15px;
	line-height: 1.8;
	color: #6B7280;
	margin: 0;
}

@media ( max-width :768px) {
	.values-title {
		font-size: 32px;
	}
	.values-subtitle {
		font-size: 15px;
	}
	.value-card {
		margin-bottom: 25px;
	}
}
</style>

<section class="values-section">

	<div class="container">

		<h2 class="values-title">

			Our <span>Values</span>

		</h2>

		<p class="values-subtitle">At ACM Finder, our values define
			everything we do. We are committed to providing a reliable,
			transparent and user-friendly platform that connects accommodation
			seekers with trusted property owners.</p>

		<div class="row g-4">

			<div class="col-md-6 col-lg-3">

				<div class="value-card">

					<div class="value-icon">

						<i class="fa-solid fa-handshake"></i>

					</div>

					<h4>Trust</h4>

					<p>We believe trust is the foundation of every successful
						accommodation experience. Every listing is carefully reviewed
						before publication.</p>

				</div>

			</div>

			<div class="col-md-6 col-lg-3">

				<div class="value-card">

					<div class="value-icon">

						<i class="fa-solid fa-eye"></i>

					</div>

					<h4>Transparency</h4>

					<p>We promote honest property information, helping users make
						informed decisions without hidden surprises.</p>

				</div>

			</div>

			<div class="col-md-6 col-lg-3">

				<div class="value-card">

					<div class="value-icon">

						<i class="fa-solid fa-shield-halved"></i>

					</div>

					<h4>Security</h4>

					<p>User safety and verified accommodations remain our highest
						priority while maintaining a secure browsing experience.</p>

				</div>

			</div>

			<div class="col-md-6 col-lg-3">

				<div class="value-card">

					<div class="value-icon">

						<i class="fa-solid fa-star"></i>

					</div>

					<h4>Quality</h4>

					<p>We continuously improve our platform to deliver a premium
						experience for students, professionals and property owners.</p>

				</div>

			</div>

		</div>

	</div>

</section>