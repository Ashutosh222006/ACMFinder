<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<style>
.about-company {
	padding: 100px 0;
	background: #FFFFFF;
	overflow: hidden;
}

/* ================= IMAGE ================= */
.about-image {
	position: relative;
	border-radius: 25px;
	overflow: hidden;
}

.about-image::before {
	content: "";
	position: absolute;
	width: 180px;
	height: 180px;
	background: #D4AF37;
	opacity: .12;
	border-radius: 50%;
	left: -45px;
	top: -45px;
	z-index: 0;
}

.about-image img {
	position: relative;
	z-index: 1;
	width: 100%;
	border-radius: 25px;
	box-shadow: 0 20px 45px rgba(0, 0, 0, .15);
	transition: .5s ease;
}

.about-image:hover img {
	transform: scale(1.05);
}

/* ================= CONTENT ================= */
.about-content {
	padding-left: 25px;
}

.about-tag {
	display: inline-block;
	color: #D4AF37;
	font-size: 14px;
	font-weight: 700;
	letter-spacing: 3px;
	text-transform: uppercase;
	margin-bottom: 18px;
}

.about-content h2 {
	font-size: 54px;
	font-weight: 800;
	line-height: 1.1;
	color: #0A0F18;
	margin-bottom: 25px;
}

.about-content h2 span {
	color: #D4AF37;
	position: relative;
}

.about-content h2 span::after {
	content: "";
	position: absolute;
	left: 0;
	bottom: -8px;
	width: 70%;
	height: 4px;
	background: #D4AF37;
	border-radius: 30px;
}

.about-content p {
	font-size: 17px;
	line-height: 1.9;
	color: #6B7280;
	text-align: justify;
	margin-bottom: 20px;
}

/* ================= FEATURES ================= */
.about-feature {
	margin-top: 40px;
}

.about-feature .item {
	display: flex;
	align-items: flex-start;
	padding: 18px;
	border-radius: 18px;
	margin-bottom: 18px;
	transition: .35s;
}

.about-feature .item:hover {
	background: #FAFAFA;
	transform: translateX(10px);
	box-shadow: 0 12px 25px rgba(0, 0, 0, .06);
}

.about-feature i {
	width: 65px;
	height: 65px;
	background: #FFF8E7;
	color: #D4AF37;
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 24px;
	margin-right: 18px;
	flex-shrink: 0;
	box-shadow: 0 8px 22px rgba(212, 175, 55, .22);
	transition: .35s;
}

.about-feature .item:hover i {
	background: #D4AF37;
	color: #FFFFFF;
	transform: rotate(10deg) scale(1.1);
}

.about-feature h5 {
	font-size: 22px;
	font-weight: 700;
	color: #0A0F18;
	margin-bottom: 8px;
}

.about-feature p {
	margin: 0;
	font-size: 15px;
	color: #6B7280;
	line-height: 1.7;
}

/* ================= RESPONSIVE ================= */
@media ( max-width :991px) {
	.about-company {
		padding: 80px 0;
	}
	.about-content {
		padding-left: 0;
		margin-top: 50px;
	}
	.about-tag {
		display: block;
		text-align: center;
	}
	.about-content h2 {
		font-size: 40px;
		text-align: center;
	}
	.about-content p {
		text-align: left;
	}
}

@media ( max-width :768px) {
	.about-company {
		padding: 70px 0;
	}
	.about-content h2 {
		font-size: 34px;
	}
	.about-feature .item {
		padding: 12px;
	}
	.about-feature i {
		width: 55px;
		height: 55px;
		font-size: 20px;
	}
	.about-feature h5 {
		font-size: 18px;
	}
}
</style>

<section class="about-company">

	<div class="container">

		<div class="row align-items-center g-5">

			<div class="col-lg-6">

				<div class="about-image">

					<img src="/ACMFinder/images/waw.jpg" class="img-fluid"
						alt="About ACM Finder">

				</div>

			</div>

			<div class="col-lg-6">

				<div class="about-content">
					<p class="about-tag">ABOUT ACM FINDER</p>
					<h2>

						Who We <span>Are</span>

					</h2>

					<p>ACM Finder is a modern web-based accommodation platform
						developed to simplify the process of finding safe, verified and
						affordable Hostels and PG accommodations. Our platform connects
						students and working professionals with trusted property owners
						through a secure and user-friendly experience.</p>

					<p>Instead of spending hours searching through multiple
						websites or unreliable advertisements, users can easily explore
						verified accommodations, compare facilities and directly connect
						with property owners. Our goal is to make the accommodation search
						process faster, more transparent and completely hassle-free.</p>

					<div class="about-feature">

						<div class="item">

							<i class="fa-solid fa-circle-check"></i>

							<div>

								<h5>Verified Properties</h5>

								<p>Every Hostel and PG listed on ACM Finder is reviewed
									before being displayed on the platform.</p>

							</div>

						</div>

						<div class="item">

							<i class="fa-solid fa-users"></i>

							<div>

								<h5>Trusted Community</h5>

								<p>Helping students, working professionals and property
									owners connect through one reliable platform.</p>

							</div>

						</div>

						<div class="item">

							<i class="fa-solid fa-shield-halved"></i>

							<div>

								<h5>Secure Experience</h5>

								<p>Designed with transparency, simplicity and trust to
									provide a better accommodation search experience.</p>

							</div>

						</div>

					</div>

				</div>

			</div>

		</div>

	</div>

</section>