
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
if (session.getAttribute("adminId") != null) {
	response.sendRedirect(request.getContextPath() + "/dashboard.jsp");
	return;
}

String errorMessage = (String) request.getAttribute("errorMessage");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Login | Student Management System</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: Arial, sans-serif;
}

body {
	min-height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
	background: linear-gradient(135deg, #16213e, #0f3460);
}

.login-container {
	width: 380px;
	max-width: 92%;
	background: #fff;
	padding: 35px;
	border-radius: 12px;
	box-shadow: 0 10px 30px rgba(0, 0, 0, 0.25);
}

.login-container h2 {
	text-align: center;
	color: #16213e;
	margin-bottom: 10px;
}

.subtitle {
	text-align: center;
	color: #777;
	margin-bottom: 25px;
	font-size: 14px;
}

.form-group {
	margin-bottom: 18px;
}

label {
	display: block;
	margin-bottom: 7px;
	color: #333;
	font-weight: bold;
}

input {
	width: 100%;
	padding: 12px;
	border: 1px solid #ccc;
	border-radius: 6px;
	outline: none;
}

input:focus {
	border-color: #0f3460;
}

button {
	width: 100%;
	padding: 13px;
	background: #0f3460;
	color: white;
	border: none;
	border-radius: 6px;
	font-size: 16px;
	cursor: pointer;
}

button:hover {
	background: #16213e;
}

.error {
	background: #ffe0e0;
	color: #b00020;
	padding: 10px;
	border-radius: 5px;
	margin-bottom: 15px;
	font-size: 14px;
}

.footer {
	text-align: center;
	margin-top: 22px;
	color: #888;
	font-size: 12px;
}

@media ( max-width : 480px) {
	.login-container {
		padding: 25px;
	}
}
</style>
</head>

<body>

	<div class="login-container">

		<h2>Admin Login</h2>

		<p class="subtitle">Student Management System</p>

		<%
		if (errorMessage != null) {
		%>
		<div class="error">
			<%=errorMessage%>
		</div>
		<%
		}
		%>

		<form action="<%=request.getContextPath()%>/login" method="post">

			<div class="form-group">
				<label for="username">Username</label> <input type="text"
					id="username" name="username" placeholder="Enter admin username"
					autocomplete="username" required>
			</div>

			<div class="form-group">
				<label for="password">Password</label> <input type="password"
					id="password" name="password" placeholder="Enter admin password"
					autocomplete="current-password" required>
			</div>

			<button type="submit">Login</button>

		</form>

		<div class="footer">Admin Panel | Student Management System</div>

	</div>

</body>
</html>
