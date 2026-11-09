
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
if (session.getAttribute("adminId") == null) {
	response.sendRedirect(request.getContextPath() + "/login");
	return;
}

String errorMessage = (String) request.getAttribute("errorMessage");
String success = request.getParameter("success");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Add Student | SMS</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: Arial, sans-serif;
}

body {
	background: #f4f6f9;
	padding: 30px;
}

.container {
	max-width: 750px;
	margin: 20px auto;
	background: white;
	padding: 30px;
	border-radius: 10px;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);
}

h2 {
	color: #16213e;
	margin-bottom: 25px;
}

.form-row {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 20px;
}

.form-group {
	margin-bottom: 20px;
}

label {
	display: block;
	margin-bottom: 8px;
	font-weight: bold;
	color: #333;
}

input, select, textarea {
	width: 100%;
	padding: 12px;
	border: 1px solid #ccc;
	border-radius: 5px;
	font-size: 14px;
}

textarea {
	resize: vertical;
}

button {
	background: #0f3460;
	color: white;
	padding: 12px 25px;
	border: none;
	border-radius: 5px;
	cursor: pointer;
	font-size: 15px;
}

button:hover {
	background: #16213e;
}

.back {
	display: inline-block;
	margin-left: 10px;
	color: #0f3460;
	text-decoration: none;
}

.message {
	padding: 12px;
	margin-bottom: 20px;
	border-radius: 5px;
}

.error {
	background: #ffe0e0;
	color: #a00000;
}

.success {
	background: #d9f7df;
	color: #176b2c;
}

@media ( max-width : 600px) {
	body {
		padding: 12px;
	}
	.form-row {
		grid-template-columns: 1fr;
		gap: 0;
	}
	.container {
		padding: 20px;
	}
}
</style>
</head>

<body>

	<div class="container">

		<h2>Add New Student</h2>

		<%
		if ("1".equals(success)) {
		%>
		<div class="message success">Student added successfully!</div>
		<%
		}
		%>

		<%
		if (errorMessage != null) {
		%>
		<div class="message error">
			<%=errorMessage%>
		</div>
		<%
		}
		%>

		<form action="<%=request.getContextPath()%>/addStudent" method="post">

			<div class="form-row">

				<div class="form-group">
					<label for="name">Student Name *</label> <input type="text"
						id="name" name="name" maxlength="100" required>
				</div>

				<div class="form-group">
					<label for="email">Email *</label> <input type="email" id="email"
						name="email" maxlength="100" required>
				</div>

			</div>

			<div class="form-row">

				<div class="form-group">
					<label for="phone">Phone Number</label> <input type="tel"
						id="phone" name="phone" maxlength="15">
				</div>

				<div class="form-group">
					<label for="gender">Gender</label> <select id="gender"
						name="gender">
						<option value="">Select Gender</option>
						<option value="Male">Male</option>
						<option value="Female">Female</option>
						<option value="Other">Other</option>
					</select>
				</div>

			</div>

			<div class="form-group">
				<label for="course">Course *</label> <input type="text" id="course"
					name="course" maxlength="100" required
					placeholder="Example: BCA, BSc, BCom">
			</div>

			<div class="form-group">
				<label for="address">Address</label>
				<textarea id="address" name="address" rows="4"></textarea>
			</div>

			<button type="submit">Add Student</button>

			<a class="back" href="<%=request.getContextPath()%>/dashboard.jsp">
				Back to Dash-board </a>

		</form>

	</div>

</body>
</html>
