<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<style>
.about-cta {
	padding: 90px 0;
	background: linear-gradient(135deg, #0A0F18, #1A202C);
	text-align: center;
}

.about-cta h2 {
	font-size: 42px;
	font-weight: 700;
	color: #FFFFFF;
	margin-bottom: 20px;
}

.about-cta h2 span {
	color: #D4AF37;
}

.about-cta p {
	max-width: 800px;
	margin: auto;
	font-size: 17px;
	line-height: 1.9;
	color: #D1D5DB;
	margin-bottom: 40px;
}

.cta-btn {
	display: inline-block;
	padding: 15px 38px;
	border-radius: 50px;
	text-decoration: none;
	font-size: 17px;
	font-weight: 600;
	margin: 10px;
	transition: .35s;
}

.btn-search {
	background: #D4AF37;
	color: #0A0F18;
	box-shadow: 0 10px 25px rgba(212, 175, 55, .25);
}

.btn-search:hover {
	background: #C29B28;
	color: #FFFFFF;
	transform: translateY(-3px);
}

.btn-owner {
	background: transparent;
	color: #FFFFFF;
	border: 2px solid #D4AF37;
}

.btn-owner:hover {
	background: #D4AF37;
	color: #0A0F18;
	transform: translateY(-3px);
}

@media ( max-width :768px) {
	.about-cta h2 {
		font-size: 32px;
	}
	.about-cta p {
		font-size: 15px;
	}
	.cta-btn {
		display: block;
		width: 100%;
		margin: 12px 0;
	}
}
</style>

<section class="about-cta">

	<div class="container">

		<h2>

			Ready to Find Your <span>Perfect Accommodation?</span>

		</h2>

		<p>Whether you're a student searching for a comfortable Hostel, a
			working professional looking for a convenient PG, or a property owner
			wanting to showcase your accommodation, ACM Finder is here to make
			the entire process simple, secure and hassle-free.</p>

		<a href="/ACMFinder/SearchHostel" class="cta-btn btn-search"> <i
			class="fa-solid fa-magnifying-glass me-2"></i> Search Accommodation

		</a> <a href="/ACMFinder/owner/owner_registration.jsp"
			class="cta-btn btn-owner"> <i class="fa-solid fa-user-plus me-2"></i>

			Become an Owner

		</a>

	</div>

</section>