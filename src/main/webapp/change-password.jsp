
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
Integer studentId = (Integer) session.getAttribute("studentId");

if (studentId == null) {
	response.sendRedirect(request.getContextPath() + "/student-login.jsp");
	return;
}

String error = request.getParameter("error");
String message = request.getParameter("message");
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Change Password | Student Portal</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: #f4f7fb;
	font-family: Arial, sans-serif;
}

.password-card {
	max-width: 500px;
	margin: 60px auto;
	background: white;
	padding: 35px;
	border-radius: 15px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
}

.password-icon {
	font-size: 45px;
}
</style>
</head>

<body>

	<div class="container">

		<div class="password-card">

			<div class="text-center mb-4">
				<div class="password-icon">🔐</div>
				<h3 class="fw-bold">Change Password</h3>
				<p class="text-muted">Update your student account password</p>
			</div>

			<%
			if ("success".equals(message)) {
			%>
			<div class="alert alert-success">Password changed successfully!
			</div>
			<%
			} else if ("invalidCurrent".equals(error)) {
			%>
			<div class="alert alert-danger">Your current password is
				incorrect.</div>
			<%
			} else if ("mismatch".equals(error)) {
			%>
			<div class="alert alert-danger">New password and confirmation
				do not match.</div>
			<%
			} else if ("weak".equals(error)) {
			%>
			<div class="alert alert-warning">New password must contain at
				least 8 characters.</div>
			<%
			} else if ("required".equals(error)) {
			%>
			<div class="alert alert-warning">Please fill in all password
				fields.</div>
			<%
			} else if ("failed".equals(error)) {
			%>
			<div class="alert alert-danger">Unable to change password.
				Please try again.</div>
			<%
			}
			%>

			<form action="<%=request.getContextPath()%>/changePassword"
				method="post">

				<div class="mb-3">
					<label class="form-label">Current Password</label> <input
						type="password" name="currentPassword" class="form-control"
						autocomplete="current-password" required>
				</div>

				<div class="mb-3">
					<label class="form-label">New Password</label> <input
						type="password" name="newPassword" class="form-control"
						minlength="8" autocomplete="new-password" required>
				</div>

				<div class="mb-4">
					<label class="form-label">Confirm New Password</label> <input
						type="password" name="confirmPassword" class="form-control"
						minlength="8" autocomplete="new-password" required>
				</div>

				<button type="submit" class="btn btn-primary w-100">Update
					Password</button>

			</form>

			<hr>

			<div class="text-center">
				<a href="<%=request.getContextPath()%>/studentDashboard"
					class="btn btn-outline-secondary"> Back to Dashboard </a>
			</div>

		</div>

	</div>

</body>
</html>
