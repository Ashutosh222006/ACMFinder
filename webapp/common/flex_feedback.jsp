<style>
.feedback-flex {
    display: flex;
    width: 85%;
    margin: 50px auto;
    align-items: center;
    gap: 40px;
}

.image-div {
    width: 50%;
}

.image-div img {
    width: 100%;
    height: 420px;
    object-fit: cover;
    border-radius: 10px;
    box-shadow: 0px 5px 15px rgba(0, 0, 0, 0.4);
}

.form-div {
    width: 50%;
    padding: 40px;
    background: #FFFFFF;
    border-radius: 10px;
    box-shadow: 0px 5px 15px rgba(0, 0, 0, 0.1);
}

.feedback-title {
    font-size: 26px;
    font-weight: 700;
    color: #0A0F18;
    margin-bottom: 8px;
}

.feedback-subtitle {
    color: #6B7280;
    margin-bottom: 25px;
    font-size: 15px;
}

.input-group-text {
    background-color: #F9FAFB;
    border: 1px solid #D1D5DB;
    color: #C28B36;
}

.form-control, .form-select {
    border: 1px solid #D1D5DB;
    color: #111827;
}

.form-control:focus, .form-select:focus {
    border-color: #C28B36;
    box-shadow: 0 0 0 0.2rem rgba(194, 139, 54, 0.25);
}

.btn-feedback {
    background-color: #0A0F18;
    color: #FFFFFF;
    font-weight: 600;
    padding: 10px;
    border-radius: 6px;
    border: none;
    transition: 0.3s;
}

.btn-feedback:hover {
    background-color: #C28B36;
    color: #FFFFFF;
}
</style>

<%
	String msg = (String) request.getAttribute("successMsg");

	if (msg != null) {
	%>
	<div class="alert alert-success alert-dismissible fade show w-50 mx-auto mt-5" role="alert">
  <strong style="margin-left:35%"><%=msg %></strong> 
  <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
</div>
	<%
	}
	%>

<div class="feedback-flex">

    <div class="image-div">
        <img src="/ACMFinder/images/feedback.jpg" alt="Feedback">
    </div>

    <div class="form-div">

        <h3 class="feedback-title">Share Your Feedback</h3>

        <p class="feedback-subtitle">Help us improve your accommodation experience.</p>

        <form method="post" action="/ACMFinder/UserFeedback" novalidate="novalidate" class="needs-validation">

            <div class="input-group mb-3">
                <span class="input-group-text"> <i class="fa-regular fa-user"></i> </span> 
                <input type="text" name="name" required class="form-control" placeholder="Username">
            </div>

            <div class="input-group mb-3">
                <span class="input-group-text"> <i class="fa-regular fa-envelope"></i> </span> 
                <input type="email" name="email" required class="form-control" placeholder="Enter your email">
            </div>

            <div class="input-group mb-3">
                <span class="input-group-text"> <i class="fa-solid fa-pen-to-square"></i> </span>
                <textarea name="remark" required class="form-control" placeholder="Enter your feedback"></textarea>
            </div>

            <div class="mb-3">
                <select name="rating" class="form-select" required>
                    <option value="">Give Rating</option>
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>
                    <option value="5">5</option>
                </select>
            </div>

            <div class="text-center mt-4">
                <button class="btn btn-feedback w-100">Submit Feedback</button>
            </div>

        </form>

    </div>

</div>