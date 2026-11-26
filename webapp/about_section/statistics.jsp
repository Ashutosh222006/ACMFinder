<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<style>
.statistics-section {
	padding: 90px 0;
	background: linear-gradient(135deg, #0A0F18, #1A202C);
}

.statistics-title {
	font-size: 40px;
	font-weight: 700;
	color: #FFFFFF;
	text-align: center;
	margin-bottom: 15px;
}

.statistics-title span {
	color: #D4AF37;
}

.statistics-subtitle {
	max-width: 760px;
	margin: 0 auto 60px;
	text-align: center;
	font-size: 17px;
	line-height: 1.8;
	color: #D1D5DB;
}

.stat-card {
	background: rgba(255, 255, 255, .05);
	border: 1px solid rgba(212, 175, 55, .25);
	border-radius: 20px;
	padding: 40px 25px;
	text-align: center;
	height: 100%;
	transition: .35s;
}

.stat-card:hover {
	transform: translateY(-8px);
	background: #D4AF37;
}

.stat-icon {
	font-size: 42px;
	color: #D4AF37;
	margin-bottom: 20px;
	transition: .3s;
}

.stat-card:hover .stat-icon {
	color: #FFFFFF;
}

.stat-number {
	font-size: 42px;
	font-weight: 700;
	color: #FFFFFF;
	margin-bottom: 10px;
}

.stat-card:hover .stat-number {
	color: #FFFFFF;
}

.stat-title {
	font-size: 18px;
	font-weight: 600;
	color: #E5E7EB;
}

.stat-card:hover .stat-title {
	color: #FFFFFF;
}

@media ( max-width :768px) {
	.statistics-title {
		font-size: 32px;
	}
	.statistics-subtitle {
		font-size: 15px;
	}
	.stat-card {
		margin-bottom: 25px;
	}
}
</style>

<section class="statistics-section">

	<div class="container">

		<h2 class="statistics-title">

			Platform <span>Statistics</span>

		</h2>

		<p class="statistics-subtitle">ACM Finder continues to connect
			accommodation seekers with trusted property owners through a reliable
			and user-friendly platform.</p>

		<div class="row g-4">

			<div class="col-md-6 col-lg-3">

				<div class="stat-card">

					<div class="stat-icon">

						<i class="fa-solid fa-hotel"></i>

					</div>

					<div class="stat-number">100+</div>

					<div class="stat-title">Verified Hostels & PGs</div>

				</div>

			</div>

			<div class="col-md-6 col-lg-3">

				<div class="stat-card">

					<div class="stat-icon">

						<i class="fa-solid fa-users"></i>

					</div>

					<div class="stat-number">500+</div>

					<div class="stat-title">Registered Users</div>

				</div>

			</div>

			<div class="col-md-6 col-lg-3">

				<div class="stat-card">

					<div class="stat-icon">

						<i class="fa-solid fa-city"></i>

					</div>

					<div class="stat-number">25+</div>

					<div class="stat-title">Cities Covered</div>

				</div>

			</div>

			<div class="col-md-6 col-lg-3">

				<div class="stat-card">

					<div class="stat-icon">

						<i class="fa-solid fa-user-check"></i>

					</div>

					<div class="stat-number">50+</div>

					<div class="stat-title">Verified Owners</div>

				</div>

			</div>

		</div>

	</div>

</section>