
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" import="com.model.Student"%>

<%!public String escapeHtml(String value) {
		if (value == null) {
			return "";
		}

		return value.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;")
				.replace("'", "&#39;");
	}%>

<%
Integer studentId = (Integer) session.getAttribute("studentId");

if (studentId == null) {
	response.sendRedirect(request.getContextPath() + "/student-login.jsp");
	return;
}

Student student = (Student) request.getAttribute("student");

if (student == null) {
	response.sendRedirect(request.getContextPath() + "/studentProfile");
	return;
}
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>My Profile | Student Portal</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: #f4f7fb;
	font-family: Arial, sans-serif;
}

.profile-card {
	background: white;
	border-radius: 15px;
	padding: 30px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
}

.profile-header {
	background: linear-gradient(135deg, #0d6efd, #174ea6);
	color: white;
	padding: 30px;
	border-radius: 12px;
	text-align: center;
}

.profile-icon {
	font-size: 55px;
	margin-bottom: 10px;
}

.info-box {
	background: #f8f9fa;
	padding: 18px;
	border-radius: 8px;
	height: 100%;
}

.info-label {
	color: #6c757d;
	font-size: 14px;
	margin-bottom: 7px;
}

.info-value {
	font-weight: bold;
	font-size: 16px;
	overflow-wrap: anywhere;
	color: #172b4d;
}

.profile-actions {
	display: flex;
	flex-wrap: wrap;
	gap: 10px;
}

@media ( max-width : 576px) {
	.profile-card {
		padding: 18px;
	}
	.profile-header {
		padding: 20px;
	}
}
</style>

</head>

<body>

	<div class="container py-5">

		<div class="row justify-content-center">

			<div class="col-lg-9">

				<div class="profile-card">

					<!-- Profile Header -->
					<div class="profile-header mb-4">

						<div class="profile-icon">👨‍🎓</div>

						<h3>
							<%=escapeHtml(student.getName())%>
						</h3>

						<p class="mb-0">Student Profile</p>

					</div>

					<!-- Personal Information -->
					<h4 class="mb-4">Personal Information</h4>

					<div class="row g-3">

						<!-- Student ID -->
						<div class="col-md-6">
							<div class="info-box">

								<div class="info-label">Student ID</div>

								<div class="info-value">
									<%=student.getId()%>
								</div>

							</div>
						</div>

						<!-- Name -->
						<div class="col-md-6">
							<div class="info-box">

								<div class="info-label">Full Name</div>

								<div class="info-value">
									<%=escapeHtml(student.getName())%>
								</div>

							</div>
						</div>

						<!-- Email -->
						<div class="col-md-6">
							<div class="info-box">

								<div class="info-label">Email Address</div>

								<div class="info-value">
									<%=escapeHtml(student.getEmail())%>
								</div>

							</div>
						</div>

						<!-- Phone -->
						<div class="col-md-6">
							<div class="info-box">

								<div class="info-label">Phone Number</div>

								<div class="info-value">
									<%=escapeHtml(student.getPhone())%>
								</div>

							</div>
						</div>

						<!-- Gender -->
						<div class="col-md-6">
							<div class="info-box">

								<div class="info-label">Gender</div>

								<div class="info-value">
									<%=escapeHtml(student.getGender())%>
								</div>

							</div>
						</div>

						<!-- Course -->
						<div class="col-md-6">
							<div class="info-box">

								<div class="info-label">Course</div>

								<div class="info-value">
									<%=escapeHtml(student.getCourse())%>
								</div>

							</div>
						</div>

						<!-- Address -->
						<div class="col-12">
							<div class="info-box">

								<div class="info-label">Address</div>

								<div class="info-value">
									<%=escapeHtml(student.getAddress())%>
								</div>

							</div>
						</div>

					</div>

					<hr class="my-4">

					<!-- Navigation Buttons -->
					<div class="profile-actions">

						<a href="<%=request.getContextPath()%>/studentDashboard"
							class="btn btn-primary"> 🏠 Dashboard </a> <a
							href="<%=request.getContextPath()%>/change-password.jsp"
							class="btn btn-warning"> 🔑 Change Password </a> <a
							href="<%=request.getContextPath()%>/studentLogout"
							class="btn btn-outline-danger"
							onclick="return confirm('Are you sure you want to logout?');">
							🚪 Logout </a>

					</div>

				</div>

			</div>

		</div>

	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
