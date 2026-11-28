
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
if (session.getAttribute("adminId") == null) {
	response.sendRedirect(request.getContextPath() + "/login");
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

<title>Create Student Account</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: #f4f7fb;
	font-family: Arial, sans-serif;
}

.account-card {
	max-width: 550px;
	margin: 60px auto;
	padding: 30px;
	background: white;
	border-radius: 12px;
	box-shadow: 0 3px 15px rgba(0, 0, 0, 0.08);
}

h2 {
	color: #172b4d;
	font-weight: bold;
}

.form-label {
	font-weight: 600;
}
</style>
</head>

<body>

	<div class="container">

		<div class="account-card">

			<h2 class="text-center mb-2">Create Student Account</h2>

			<p class="text-muted text-center mb-4">Assign an initial password
				to an existing student.</p>

			<%
			if ("required".equals(error)) {
			%>
			<div class="alert alert-danger">Please fill in all fields.</div>
			<%
			} else if ("invalidId".equals(error)) {
			%>
			<div class="alert alert-danger">Please enter a valid student
				ID.</div>
			<%
			} else if ("weak".equals(error)) {
			%>
			<div class="alert alert-danger">Password must contain at least
				8 characters.</div>
			<%
			} else if ("mismatch".equals(error)) {
			%>
			<div class="alert alert-danger">Passwords do not match.</div>
			<%
			} else if ("exists".equals(error)) {
			%>
			<div class="alert alert-warning">This student already has a
				login account.</div>
			<%
			} else if ("notfound".equals(error)) {
			%>
			<div class="alert alert-danger">Student ID was not found or the
				account could not be created.</div>
			<%
			}
			%>

			<%
			if ("success".equals(message)) {
			%>
			<div class="alert alert-success">Student login account created
				successfully!</div>
			<%
			}
			%>

			<form action="<%=request.getContextPath()%>/createStudentAccount"
				method="post">

				<div class="mb-3">
					<label class="form-label">Student ID</label> <input type="number"
						name="studentId" class="form-control" min="1" required
						placeholder="Enter existing student ID">
				</div>

				<div class="mb-3">
					<label class="form-label">Initial Password</label> <input
						type="password" name="initialPassword" class="form-control"
						minlength="8" required placeholder="Enter initial password">
				</div>

				<div class="mb-3">
					<label class="form-label">Confirm Password</label> <input
						type="password" name="confirmPassword" class="form-control"
						minlength="8" required placeholder="Confirm initial password">
				</div>

				<button type="submit" class="btn btn-primary w-100">Create
					Student Account</button>

			</form>

			<div class="text-center mt-3">
				<a href="<%=request.getContextPath()%>/view-students.jsp"
					class="text-decoration-none"> Back to View Students </a>
			</div>

		</div>

	</div>

</body>
</html>
