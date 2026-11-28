
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" import="java.util.List,com.model.Student"%>

<%!public String escapeHtml(String value) {
		if (value == null)
			return "";
		return value.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;")
				.replace("'", "&#39;");
	}%>

<%
// Admin session check
if (session.getAttribute("adminId") == null) {
	response.sendRedirect(request.getContextPath() + "/login");
	return;
}

// Read student list safely
List<Student> students = new java.util.ArrayList<Student>();
Object studentData = request.getAttribute("studentList");

if (studentData instanceof List<?>) {
	List<?> records = (List<?>) studentData;
	for (Object record : records) {
		if (record instanceof Student) {
	students.add((Student) record);
		}
	}
}

String keyword = (String) request.getAttribute("searchKeyword");
String errorMessage = (String) request.getAttribute("errorMessage");

String message = request.getParameter("message");
String accountMessage = request.getParameter("accountMessage");
String accountError = request.getParameter("accountError");

Integer currentPageValue = (Integer) request.getAttribute("currentPage");
Integer totalPagesValue = (Integer) request.getAttribute("totalPages");
Integer totalStudentsValue = (Integer) request.getAttribute("totalStudents");

int currentPage = currentPageValue != null ? currentPageValue : 1;
int totalPages = totalPagesValue != null ? totalPagesValue : 0;
int totalStudents = totalStudentsValue != null ? totalStudentsValue : 0;

int pageSize = 10;
int startRecord = totalStudents == 0 ? 0 : ((currentPage - 1) * pageSize) + 1;
int endRecord = Math.min(currentPage * pageSize, totalStudents);

String paginationBaseUrl;

if (keyword != null && !keyword.trim().isEmpty()) {
	String encodedKeyword = java.net.URLEncoder.encode(keyword, "UTF-8");
	paginationBaseUrl = request.getContextPath() + "/searchStudent?keyword=" + encodedKeyword + "&page=";
} else {
	paginationBaseUrl = request.getContextPath() + "/students?page=";
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>View Students | Student Management System</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: Arial, sans-serif;
	background: #f4f6f9;
	color: #333;
}

.header {
	background: #243b55;
	color: white;
	padding: 20px 30px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.header h2 {
	font-size: 23px;
}

.header a {
	color: white;
	text-decoration: none;
	margin-left: 15px;
}

.container {
	width: 95%;
	max-width: 1200px;
	margin: 35px auto;
	background: white;
	padding: 25px;
	border-radius: 8px;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);
}

.top-section {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 15px;
	flex-wrap: wrap;
	margin-bottom: 25px;
}

.search-form {
	display: flex;
	gap: 8px;
	flex-wrap: wrap;
	margin-bottom: 20px;
}

.search-form input {
	padding: 10px;
	width: 250px;
	border: 1px solid #ccc;
	border-radius: 5px;
}

button, .add-btn, .clear-btn {
	padding: 10px 16px;
	border: none;
	border-radius: 5px;
	cursor: pointer;
	text-decoration: none;
	color: white;
	font-size: 14px;
}

.search-btn {
	background: #2878c8;
}

.add-btn {
	background: #198754;
}

.clear-btn {
	background: #6c757d;
}

.account-box {
	background: #f8f9fa;
	padding: 20px;
	margin-bottom: 25px;
	border: 1px solid #ddd;
	border-radius: 8px;
}

.account-box h3 {
	margin-bottom: 15px;
	color: #243b55;
}

.account-form {
	display: flex;
	gap: 12px;
	flex-wrap: wrap;
	align-items: end;
}

.account-form .field {
	display: flex;
	flex-direction: column;
	gap: 7px;
}

.account-form input, .account-form select {
	width: 240px;
	max-width: 100%;
	padding: 10px;
	border: 1px solid #ccc;
	border-radius: 5px;
	background: white;
}

.account-form select {
	width: 320px;
}

table {
	width: 100%;
	border-collapse: collapse;
	margin-top: 15px;
}

th, td {
	padding: 13px 10px;
	border-bottom: 1px solid #ddd;
	text-align: left;
	font-size: 14px;
}

th {
	background: #243b55;
	color: white;
}

tr:hover {
	background: #f5f8fc;
}

.edit-btn {
	background: #f0ad4e;
	color: #222;
	text-decoration: none;
	padding: 7px 10px;
	border-radius: 4px;
}

.delete-btn {
	background: #dc3545;
	color: white;
	padding: 7px 10px;
	border: none;
	border-radius: 4px;
	cursor: pointer;
}

.message {
	padding: 12px;
	margin-bottom: 15px;
	border-radius: 5px;
}

.success {
	background: #d1e7dd;
	color: #0f5132;
	border: 1px solid #badbcc;
}

.error {
	background: #f8d7da;
	color: #842029;
	border: 1px solid #f5c2c7;
}

.empty {
	text-align: center;
	padding: 30px;
	color: #777;
}

.action-form {
	display: inline;
}

.pagination-container {
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 15px;
	margin-top: 25px;
}

.pagination-info {
	color: #666;
	font-size: 14px;
}

.pagination {
	display: flex;
	gap: 6px;
	flex-wrap: wrap;
}

.pagination a {
	display: inline-block;
	padding: 8px 13px;
	text-decoration: none;
	color: #1e3a8a;
	border: 1px solid #ddd;
	border-radius: 5px;
	font-size: 14px;
}

.pagination a:hover, .pagination a.active {
	background: #1e3a8a;
	color: white;
}

.pagination a.active {
	border-color: #1e3a8a;
}

.pagination a.disabled {
	pointer-events: none;
	color: #aaa;
	background: #f5f5f5;
}

@media ( max-width : 768px) {
	.container {
		overflow-x: auto;
	}
	table {
		min-width: 900px;
	}
	.pagination-container {
		align-items: flex-start;
	}
	.account-form {
		align-items: stretch;
		flex-direction: column;
	}
	.account-form input, .account-form select {
		width: 100%;
	}
}
</style>
</head>

<body>

	<div class="header">
		<h2>Student Management System</h2>

		<div>
			<a href="<%=request.getContextPath()%>/dashboard">Dashboard</a> <a
				href="<%=request.getContextPath()%>/logout">Logout</a>
		</div>
	</div>

	<div class="container">

		<div class="top-section">
			<h2>Student Records</h2>

			<a class="add-btn" href="<%=request.getContextPath()%>/addStudent">
				+ Add Student </a>
		</div>

		<!-- Student CRUD Messages -->
		<%
		if ("updated".equals(message)) {
		%>
		<div class="message success">Student details updated
			successfully!</div>
		<%
		} else if ("deleted".equals(message)) {
		%>
		<div class="message success">Student deleted successfully!</div>
		<%
		} else if ("added".equals(message)) {
		%>
		<div class="message success">Student added successfully!</div>
		<%
		}
		%>

		<!-- Student Account Messages -->
		<%
		if ("created".equals(accountMessage)) {
		%>
		<div class="message success">Student login account created
			successfully!</div>
		<%
		} else if ("required".equals(accountError)) {
		%>
		<div class="message error">Please fill in all required fields.</div>
		<%
		} else if ("invalidId".equals(accountError)) {
		%>
		<div class="message error">Please select a valid student.</div>
		<%
		} else if ("weak".equals(accountError)) {
		%>
		<div class="message error">Password must contain at least 8
			characters.</div>
		<%
		} else if ("mismatch".equals(accountError)) {
		%>
		<div class="message error">Password and confirm password do not
			match.</div>
		<%
		} else if ("exists".equals(accountError)) {
		%>
		<div class="message error">A login account already exists for
			this student.</div>
		<%
		} else if ("notfound".equals(accountError)) {
		%>
		<div class="message error">Student record was not found.</div>
		<%
		} else if ("failed".equals(accountError)) {
		%>
		<div class="message error">Account could not be created. Please
			try again.</div>
		<%
		}
		%>

		<!-- General Error Message -->
		<%
		if (errorMessage != null) {
		%>
		<div class="message error">
			<%=escapeHtml(errorMessage)%>
		</div>
		<%
		}
		%>

		<!-- Create Student Login Account -->
		<div class="account-box">

			<h3>Create Student Login Account</h3>

			<form class="account-form"
				action="<%=request.getContextPath()%>/createStudentAccount"
				method="post">

				<div class="field">
					<label for="studentId">Select Student</label> <select
						id="studentId" name="studentId" required>
						<option value="">-- Select a student --</option>

						<%
						for (Student student : students) {
						%>
						<option value="<%=student.getId()%>">
							<%=escapeHtml(student.getName())%> -
							<%=escapeHtml(student.getEmail())%> (ID:
							<%=student.getId()%>)
						</option>
						<%
						}
						%>
					</select>
				</div>

				<div class="field">
					<label for="initialPassword">Initial Password</label> <input
						type="password" id="initialPassword" name="initialPassword"
						placeholder="At least 8 characters" minlength="8" required>
				</div>

				<div class="field">
					<label for="confirmPassword">Confirm Password</label> <input
						type="password" id="confirmPassword" name="confirmPassword"
						placeholder="Re-enter password" minlength="8" required>
				</div>

				<button type="submit" class="search-btn">Create Account</button>

			</form>

			<%
			if (students.isEmpty()) {
			%>
			<p style="color: #777; margin-top: 12px;">Add a student record
				before creating a login account.</p>
			<%
			}
			%>

		</div>

		<!-- Search Students -->
		<form class="search-form"
			action="<%=request.getContextPath()%>/searchStudent" method="get">

			<input type="text" name="keyword"
				placeholder="Search name, email or course"
				value="<%=escapeHtml(keyword)%>">

			<button type="submit" class="search-btn">Search</button>

			<a class="clear-btn" href="<%=request.getContextPath()%>/students">
				Clear </a>
		</form>

		<!-- Student Records Table -->
		<table>
			<thead>
				<tr>
					<th>ID</th>
					<th>Name</th>
					<th>Email</th>
					<th>Phone</th>
					<th>Gender</th>
					<th>Course</th>
					<th>Address</th>
					<th>Actions</th>
				</tr>
			</thead>

			<tbody>

				<%
				if (!students.isEmpty()) {
					for (Student student : students) {
				%>
				<tr>
					<td><%=student.getId()%></td>
					<td><%=escapeHtml(student.getName())%></td>
					<td><%=escapeHtml(student.getEmail())%></td>
					<td><%=escapeHtml(student.getPhone())%></td>
					<td><%=escapeHtml(student.getGender())%></td>
					<td><%=escapeHtml(student.getCourse())%></td>
					<td><%=escapeHtml(student.getAddress())%></td>

					<td><a class="edit-btn"
						href="<%=request.getContextPath()%>/editStudent?id=<%=student.getId()%>">
							Edit </a>

						<form class="action-form"
							action="<%=request.getContextPath()%>/deleteStudent"
							method="post"
							onsubmit="return confirm('Are you sure you want to delete this student?');">

							<input type="hidden" name="id" value="<%=student.getId()%>">

							<button type="submit" class="delete-btn">Delete</button>
						</form></td>
				</tr>
				<%
				}
				} else {
				%>
				<tr>
					<td colspan="8" class="empty">No student records found.</td>
				</tr>
				<%
				}
				%>

			</tbody>
		</table>

		<!-- Pagination -->
		<div class="pagination-container">

			<div class="pagination-info">
				Showing
				<%=startRecord%>
				to
				<%=endRecord%>
				of
				<%=totalStudents%>
				students
			</div>

			<%
			if (totalPages > 1) {
			%>
			<div class="pagination">

				<%
				if (currentPage > 1) {
				%>
				<a href="<%=paginationBaseUrl%><%=currentPage - 1%>"> Previous </a>
				<%
				} else {
				%>
				<a class="disabled">Previous</a>
				<%
				}
				%>

				<%
				for (int i = 1; i <= totalPages; i++) {
					if (i == currentPage) {
				%>
				<a class="active"><%=i%></a>
				<%
				} else {
				%>
				<a href="<%=paginationBaseUrl%><%=i%>"> <%=i%>
				</a>
				<%
				}
				}
				%>

				<%
				if (currentPage < totalPages) {
				%>
				<a href="<%=paginationBaseUrl%><%=currentPage + 1%>"> Next </a>
				<%
				} else {
				%>
				<a class="disabled">Next</a>
				<%
				}
				%>

			</div>
			<%
			}
			%>

		</div>

	</div>

</body>
</html>
