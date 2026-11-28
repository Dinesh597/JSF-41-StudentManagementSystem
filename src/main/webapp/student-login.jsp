
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Student Login | SMS</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
* {
	box-sizing: border-box;
}

body {
	background: linear-gradient(135deg, #dbeafe, #f8f9fa);
	min-height: 100vh;
	display: flex;
	align-items: center;
	justify-content: center;
	font-family: Arial, sans-serif;
	padding: 20px;
}

.login-card {
	width: 100%;
	max-width: 430px;
	background: white;
	padding: 35px;
	border-radius: 15px;
	box-shadow: 0 5px 25px rgba(0, 0, 0, 0.1);
}

.login-icon {
	font-size: 48px;
	color: #0d6efd;
}

.form-control {
	padding: 12px;
	border-radius: 7px;
}

.form-control:focus {
	box-shadow: 0 0 0 0.2rem rgba(13, 110, 253, 0.15);
}

.btn-login {
	padding: 12px;
	font-weight: bold;
	border-radius: 7px;
}

.login-footer {
	font-size: 14px;
}
</style>

</head>

<body>

	<div class="login-card">

		<!-- Login Header -->
		<div class="text-center mb-4">

			<div class="login-icon">🎓</div>

			<h3 class="fw-bold mt-2">Student Login</h3>

			<p class="text-muted">Student Management System</p>

		</div>

		<!-- Login Messages -->
		<%
		String error = request.getParameter("error");
		String message = request.getParameter("message");

		if ("invalid".equals(error)) {
		%>

		<div class="alert alert-danger">Invalid email or password.
			Please try again.</div>

		<%
		} else if ("required".equals(error)) {
		%>

		<div class="alert alert-warning">Please enter your email and
			password.</div>

		<%
		} else if ("created".equals(message)) {
		%>

		<div class="alert alert-success">Your student account was
			created successfully. You can now log in.</div>

		<%
		} else if ("logout".equals(message)) {
		%>

		<div class="alert alert-success">You have logged out
			successfully.</div>

		<%
		}
		%>

		<!-- Login Form -->
		<form action="<%=request.getContextPath()%>/studentLogin"
			method="post">

			<!-- Email -->
			<div class="mb-3">

				<label class="form-label fw-semibold"> Email Address </label> <input
					type="email" name="email" class="form-control"
					placeholder="Enter your registered email" autocomplete="username"
					maxlength="150" required>

			</div>

			<!-- Password -->
			<div class="mb-3">

				<label class="form-label fw-semibold"> Password </label> <input
					type="password" name="password" id="password" class="form-control"
					placeholder="Enter your password" autocomplete="current-password"
					required>

			</div>

			<!-- Show Password -->
			<div class="form-check mb-4">

				<input type="checkbox" class="form-check-input" id="showPassword"
					onclick="togglePassword()"> <label class="form-check-label"
					for="showPassword"> Show Password </label>

			</div>

			<!-- Login Button -->
			<button type="submit" class="btn btn-primary w-100 btn-login">

				Login</button>

		</form>

		<hr class="my-4">

		<!-- Footer Links -->
		<div class="text-center login-footer">

			<a href="<%=request.getContextPath()%>/index.jsp"
				class="text-decoration-none"> ← Back to Home </a>

			<p class="text-muted mt-3 mb-0">Student Management System</p>

			<small class="text-muted"> Secure Student Portal </small>

		</div>

	</div>

	<!-- JavaScript -->
	<script>
		function togglePassword() {

			var password = document.getElementById("password");

			if (password.type === "password") {
				password.type = "text";
			} else {
				password.type = "password";
			}

		}
	</script>

</body>
</html>

