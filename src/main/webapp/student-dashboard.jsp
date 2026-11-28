
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%!public String escapeHtml(String value) {
		if (value == null) {
			return "";
		}

		return value.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;")
				.replace("'", "&#39;");
	}%>

<%
Integer studentId = (Integer) session.getAttribute("studentId");

String studentName = (String) session.getAttribute("studentName");
String studentEmail = (String) session.getAttribute("studentEmail");

if (studentId == null) {
	response.sendRedirect(request.getContextPath() + "/student-login.jsp");
	return;
}

String safeName = escapeHtml(studentName);
String safeEmail = escapeHtml(studentEmail);
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Student Dashboard</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: #f4f7fb;
	font-family: Arial, sans-serif;
	margin: 0;
}

.sidebar {
	min-height: 100vh;
	background: #172b4d;
	color: white;
	padding: 25px 15px;
}

.sidebar h4 {
	font-weight: bold;
}

.sidebar a {
	display: block;
	color: white;
	text-decoration: none;
	padding: 12px;
	margin-bottom: 8px;
	border-radius: 6px;
	transition: 0.3s;
}

.sidebar a:hover, .sidebar a.active {
	background: #28466e;
}

.dashboard-content {
	padding: 30px;
}

.info-card {
	background: white;
	border-radius: 12px;
	padding: 25px;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.06);
	height: 100%;
}

.info-label {
	color: #6c757d;
	font-size: 14px;
}

.info-value {
	font-size: 20px;
	font-weight: bold;
	word-break: break-word;
}

.welcome-card {
	background: white;
	border-radius: 12px;
	padding: 25px;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.06);
}

.top-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 10px;
}

@media ( max-width : 767px) {
	.sidebar {
		min-height: auto;
	}
	.dashboard-content {
		padding: 20px;
	}
}
</style>
</head>

<body>

	<div class="container-fluid">
		<div class="row">

			<!-- Sidebar -->
			<div class="col-md-3 col-lg-2 sidebar">

				<h4 class="text-center mb-4">Student Portal</h4>

				<a href="<%=request.getContextPath()%>/studentDashboard"
					class="active"> 🏠 Dashboard </a> <a
					href="<%=request.getContextPath()%>/studentProfile"> 👤 My
					Profile </a> <a
					href="<%=request.getContextPath()%>/change-password.jsp"> 🔑
					Change Password </a> <a
					href="<%=request.getContextPath()%>/studentLogout"
					onclick="return confirm('Are you sure you want to logout?');">
					🚪 Logout </a>

			</div>

			<!-- Main Content -->
			<div class="col-md-9 col-lg-10 dashboard-content">

				<!-- Welcome Section -->
				<div class="top-header mb-4">

					<div>
						<h2>
							Welcome,
							<%=safeName%>!
						</h2>

						<p class="text-muted">Welcome to your Student Management
							System dashboard.</p>
					</div>

					<span class="badge bg-primary p-2"> Student Portal </span>

				</div>

				<!-- Student Information Cards -->
				<div class="row g-4">

					<div class="col-md-4">
						<div class="info-card">

							<div class="info-label">Student ID</div>

							<div class="info-value">
								<%=studentId%>
							</div>

						</div>
					</div>

					<div class="col-md-4">
						<div class="info-card">

							<div class="info-label">Student Name</div>

							<div class="info-value">
								<%=safeName%>
							</div>

						</div>
					</div>

					<div class="col-md-4">
						<div class="info-card">

							<div class="info-label">Email Address</div>

							<div class="info-value">
								<%=safeEmail%>
							</div>

						</div>
					</div>

				</div>

				<!-- Dashboard Information -->
				<div class="welcome-card mt-4">

					<h4>Student Dashboard</h4>

					<p>You have successfully logged into your student account. You
						can view your profile and manage your account here.</p>

					<a href="<%=request.getContextPath()%>/studentProfile"
						class="btn btn-primary me-2 mb-2"> View Profile </a> <a
						href="<%=request.getContextPath()%>/change-password.jsp"
						class="btn btn-warning mb-2"> Change Password </a>

				</div>

				<!-- Account Information -->
				<div class="welcome-card mt-4">

					<h5>Account Information</h5>

					<p class="text-muted mb-0">Keep your password secure. Change it
						regularly to help protect your student account.</p>

				</div>

			</div>

		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
		
	</script>

</body>
</html>
