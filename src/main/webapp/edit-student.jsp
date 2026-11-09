
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.model.Student"%>

<%
if (session.getAttribute("adminId") == null) {
	response.sendRedirect(request.getContextPath() + "/login");
	return;
}

Student student = (Student) request.getAttribute("student");

if (student == null) {
	response.sendRedirect(request.getContextPath() + "/students");
	return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Student</title>

<style>
body {
	font-family: Arial, sans-serif;
	background: #f4f6f9;
	margin: 0;
	padding: 30px;
}

.container {
	width: 550px;
	max-width: 100%;
	margin: 30px auto;
	background: white;
	padding: 30px;
	border-radius: 10px;
	box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
	box-sizing: border-box;
}

h2 {
	text-align: center;
	color: #333;
	margin-bottom: 25px;
}

label {
	display: block;
	margin-top: 15px;
	font-weight: bold;
}

input, select, textarea {
	width: 100%;
	padding: 11px;
	margin-top: 7px;
	border: 1px solid #ccc;
	border-radius: 5px;
	box-sizing: border-box;
	font-size: 14px;
}

textarea {
	resize: vertical;
	min-height: 80px;
}

.btn {
	width: 100%;
	padding: 12px;
	margin-top: 25px;
	background: #007bff;
	color: white;
	border: none;
	border-radius: 5px;
	cursor: pointer;
	font-size: 16px;
}

.btn:hover {
	background: #0056b3;
}

.back {
	display: block;
	text-align: center;
	margin-top: 18px;
	color: #007bff;
	text-decoration: none;
}
</style>
</head>

<body>

	<div class="container">

		<h2>Edit Student Details</h2>

		<form action="<%=request.getContextPath()%>/updateStudent"
			method="post">

			<input type="hidden" name="id" value="<%=student.getId()%>">

			<label>Student Name</label> <input type="text" name="name"
				value="<%=student.getName()%>" required> <label>Email</label>
			<input type="email" name="email" value="<%=student.getEmail()%>"
				required> <label>Phone</label> <input type="text"
				name="phone"
				value="<%=student.getPhone() == null ? "" : student.getPhone()%>"
				maxlength="15"> <label>Gender</label> <select name="gender">
				<option value="">Select Gender</option>

				<option value="Male"
					<%="Male".equals(student.getGender()) ? "selected" : ""%>>
					Male</option>

				<option value="Female"
					<%="Female".equals(student.getGender()) ? "selected" : ""%>>
					Female</option>

				<option value="Other"
					<%="Other".equals(student.getGender()) ? "selected" : ""%>>
					Other</option>
			</select> <label>Course</label> <input type="text" name="course"
				value="<%=student.getCourse() == null ? "" : student.getCourse()%>"
				required> <label>Address</label>
			<textarea name="address"><%=student.getAddress() == null ? "" : student.getAddress()%></textarea>

			<button type="submit" class="btn">Update Student</button>

		</form>

		<a class="back" href="<%=request.getContextPath()%>/students">
			Back to Student List </a>

	</div>

</body>
</html>
