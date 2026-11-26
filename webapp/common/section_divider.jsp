<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<style>

.section-divider{

	display:flex;
	align-items:center;
	justify-content:center;

	width:100%;

	margin:20px auto;

}

.section-divider::before,
.section-divider::after{

	content:"";

	flex:1;

	height:1px;

	background:rgba(212,175,55,.35);

}

.section-divider span{

	width:60px;
	height:60px;

	background:#0A0F18;

	border-radius:50%;

	display:flex;
	align-items:center;
	justify-content:center;

	margin:0 20px;

	color:#D4AF37;

	font-size:22px;

	box-shadow:0 10px 25px rgba(0,0,0,.18);

	border:2px solid rgba(212,175,55,.35);

	transition:.35s;

}

.section-divider span:hover{

	background:#D4AF37;

	color:#FFFFFF;

	transform:rotate(360deg);

}

</style>

<div class="section-divider">

	<span>

		<i class="fa-solid fa-house"></i>

	</span>

</div>