<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>About Us | ACM Finder</title>

<%@ include file="/common/common_css.html"%>

<style>

.main-div{

	background:#FFFFFF;

}

</style>

</head>

<body>

	<!-- Top Header -->

	<%@ include file="/common/top_header.html"%>

	<!-- Header -->

	<%@ include file="/common/header.html"%>

	<!-- ================= ABOUT PAGE ================= -->

	<div class="main-div">

		<!-- Hero Section -->

		<%@ include file="/about_section/about_hero.jsp"%>

		<%@ include file="/common/section_divider.jsp"%>

		<!-- About Company -->

		<%@ include file="/about_section/about_company.jsp"%>

		<%@ include file="/common/section_divider.jsp"%>

		<!-- Mission & Vision -->

		<%@ include file="/about_section/mission_vision.jsp"%>

		<%@ include file="/common/section_divider.jsp"%>

		<!-- How It Works -->

		<%@ include file="/about_section/how_it_works.jsp"%>

		<%@ include file="/common/section_divider.jsp"%>

		<!-- Our Values -->

		<%@ include file="/about_section/our_values.jsp"%>

		<%@ include file="/common/section_divider.jsp"%>

		<!-- Who Can Use -->

		<%@ include file="/about_section/who_can_use.jsp"%>

		<%@ include file="/common/section_divider.jsp"%>

		<!-- Statistics -->

		<%@ include file="/about_section/statistics.jsp"%>

		<%@ include file="/common/section_divider.jsp"%>

		<!-- About CTA -->

		<%@ include file="/about_section/about_cta.jsp"%>

	</div>

	<!-- Footer -->

	<%@ include file="/common/footer.html"%>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
		crossorigin="anonymous">
	</script>

	<script src="/ACMFinder/javascript/custom_validation.js"></script>

</body>

</html>