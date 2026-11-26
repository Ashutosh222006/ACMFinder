<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<style>
.quick-search-section {
	padding: 80px 0;
	background: #F8F9FA;
}

.quick-search-card {
	background: #FFFFFF;
	border: none;
	border-radius: 20px;
	box-shadow: 0 12px 30px rgba(0, 0, 0, .08);
	padding: 10px;
}

.quick-search-title {
	font-size: 38px;
	font-weight: 700;
	color: #0A0F18;
}

.quick-search-title i {
	color: #D4AF37;
	margin-right: 10px;
}

.quick-search-subtitle {
	font-size: 17px;
	color: #6B7280;
	max-width: 760px;
	margin: 15px auto 55px;
	line-height: 1.8;
}

.quick-search-card label {
	font-weight: 600;
	color: #0A0F18;
	margin-bottom: 10px;
}

.quick-search-card label i {
	color: #D4AF37;
	margin-right: 6px;
}

.quick-search-card .form-control,
.quick-search-card .form-select {
	height: 58px;
	border-radius: 12px;
	border: 1px solid #D1D5DB;
	font-size: 16px;
}

.quick-search-card .form-control:focus,
.quick-search-card .form-select:focus {
	border-color: #D4AF37;
	box-shadow: 0 0 0 .2rem rgba(212, 175, 55, .25);
}

.search-btn {
	background: #0A0F18;
	color: #FFFFFF;
	padding: 14px 45px;
	font-size: 18px;
	font-weight: 600;
	border: none;
	border-radius: 50px;
	transition: .3s;
}

.search-btn:hover {
	background: #D4AF37;
	color: #0A0F18;
	transform: translateY(-2px);
}

@media (max-width:768px) {

	.quick-search-title {
		font-size: 30px;
	}

	.quick-search-subtitle {
		font-size: 15px;
	}
}
</style>

<section class="quick-search-section">

	<div class="container">

		<div class="card quick-search-card">

			<div class="card-body p-5">

				<div class="text-center mb-5">

					<h2 class="quick-search-title">

						<i class="fa-solid fa-magnifying-glass-location"></i>
						Quick Accommodation Search

					</h2>

					<p class="quick-search-subtitle">

						Find verified Hostels and PG accommodations by selecting your
						preferred city and accommodation type in just a few clicks.

					</p>

				</div>

				<form action="/ACMFinder/SearchHostel"
					  method="post"
					  class="needs-validation"
					  novalidate>

					<div class="row g-4">

						<div class="col-lg-4">

							<label>

								<i class="fa-solid fa-location-dot"></i>

								City

							</label>

							<select class="form-select" name="city" required>

								<option value="">Select City</option>

								<option value="Lucknow">Lucknow</option>
								<option value="Kanpur">Kanpur</option>
								<option value="Prayagraj">Prayagraj</option>
								<option value="Varanasi">Varanasi</option>
								<option value="Delhi">Delhi</option>
								<option value="Noida">Noida</option>

							</select>

							<div class="invalid-feedback">

								Please select a city.

							</div>

						</div>

						<div class="col-lg-4">

							<label>

								<i class="fa-solid fa-building"></i>

								Accommodation Type

							</label>

							<select class="form-select" name="type" required>

								<option value="">Select Type</option>

								<option value="Hostel">Hostel</option>

								<option value="PG">PG</option>

							</select>

							<div class="invalid-feedback">

								Please select accommodation type.

							</div>

						</div>

						<div class="col-lg-4">

							<label>

								<i class="fa-solid fa-keyboard"></i>

								Keyword

							</label>

							<input
								type="text"
								class="form-control"
								name="keyword"
								placeholder="Hostel Name, Area, WiFi, AC...">

						</div>

					</div>

					<div class="text-center mt-5">

						<button type="submit" class="btn search-btn">

							<i class="fa-solid fa-magnifying-glass me-2"></i>

							Search Accommodation

						</button>

					</div>

				</form>

			</div>

		</div>

	</div>

</section>