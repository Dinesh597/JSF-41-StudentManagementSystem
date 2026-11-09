
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%
    // Admin Session Check
    if (session.getAttribute("adminId") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    String adminUsername =
        (String) session.getAttribute("adminUsername");

    if (adminUsername == null) {
        adminUsername = "Admin";
    }

    // Dashboard Statistics
    Integer totalStudents =
        (Integer) request.getAttribute("totalStudents");

    Integer totalCourses =
        (Integer) request.getAttribute("totalCourses");

    String errorMessage =
        (String) request.getAttribute("errorMessage");

    if (totalStudents == null) totalStudents = 0;
    if (totalCourses == null) totalCourses = 0;
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Admin Dashboard | SMS</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f4f6f9;
        }

        .sidebar {
            width: 240px;
            height: 100vh;
            position: fixed;
            background: #16213e;
            padding: 25px 15px;
            color: white;
        }

        .sidebar h2 {
            text-align: center;
            margin-bottom: 35px;
        }

        .sidebar a {
            display: block;
            color: white;
            text-decoration: none;
            padding: 14px;
            margin-bottom: 10px;
            border-radius: 5px;
        }

        .sidebar a:hover {
            background: #0f3460;
        }

        .main {
            margin-left: 240px;
            padding: 30px;
        }

        .header {
            background: white;
            padding: 20px;
            border-radius: 8px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
        }

        .header h2 {
            color: #16213e;
        }

        .logout {
            background: #dc3545;
            color: white;
            padding: 10px 18px;
            text-decoration: none;
            border-radius: 5px;
        }

        .welcome {
            margin-top: 30px;
            background: white;
            padding: 30px;
            border-radius: 8px;
        }

        .welcome h2 {
            margin-bottom: 12px;
        }

        .welcome p {
            color: #777;
            line-height: 1.6;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 20px;
            margin-top: 25px;
        }

        .card {
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.06);
        }

        .card h3 {
            color: #0f3460;
            margin-bottom: 12px;
        }

        .card p {
            color: #777;
            line-height: 1.5;
        }

        .stat-number {
            font-size: 35px;
            font-weight: bold;
            color: #2878c8;
        }

        .card-link {
            display: inline-block;
            margin-top: 15px;
            color: #2878c8;
            text-decoration: none;
            font-weight: bold;
        }

        .error {
            background: #f8d7da;
            color: #842029;
            padding: 12px;
            margin-top: 20px;
            border-radius: 5px;
        }

        @media(max-width: 700px) {

            .sidebar {
                width: 100%;
                height: auto;
                position: relative;
            }

            .main {
                margin-left: 0;
                padding: 15px;
            }

            .header {
                flex-wrap: wrap;
            }
        }

    </style>

</head>

<body>

    <!-- Sidebar -->

    <div class="sidebar">

        <h2>SMS Admin</h2>

        <a href="<%=request.getContextPath()%>/dashboard">
            Dashboard
        </a>

        <a href="<%=request.getContextPath()%>/addStudent">
            Add Student
        </a>

        <a href="<%=request.getContextPath()%>/students">
            View Students
        </a>

        <a href="<%=request.getContextPath()%>/logout">
            Logout
        </a>

    </div>


    <!-- Main Content -->

    <div class="main">

        <!-- Header -->

        <div class="header">

            <h2>Admin Dashboard</h2>

            <a class="logout"
               href="<%=request.getContextPath()%>/logout">
                Logout
            </a>

        </div>


        <!-- Welcome Section -->

        <div class="welcome">

            <h2>
                Welcome, <%=adminUsername%>!
            </h2>

            <p>
                Welcome to the Student Management System.
                Manage student records from this dashboard.
            </p>

        </div>


        <!-- Error Message -->

        <% if (errorMessage != null) { %>

            <div class="error">
                <%=errorMessage%>
            </div>

        <% } %>


        <!-- Dashboard Statistics -->

        <div class="cards">

            <!-- Total Students -->

            <div class="card">

                <h3>Total Students</h3>

                <p class="stat-number">
                    <%=totalStudents%>
                </p>

                <a class="card-link"
                   href="<%=request.getContextPath()%>/students">
                    View Students →
                </a>

            </div>


            <!-- Total Courses -->

            <div class="card">

                <h3>Total Courses</h3>

                <p class="stat-number">
                    <%=totalCourses%>
                </p>

                <p>
                    Different courses assigned to students.
                </p>

            </div>


            <!-- Student Management -->

            <div class="card">

                <h3>Student Management</h3>

                <p>
                    Add new student records.
                </p>

                <a class="card-link"
                   href="<%=request.getContextPath()%>/addStudent">
                    Add Student →
                </a>

            </div>


            <!-- Admin Account -->

            <div class="card">

                <h3>Admin Account</h3>

                <p>
                    Logged in as <%=adminUsername%>.
                </p>

            </div>

        </div>

    </div>

</body>
</html>
