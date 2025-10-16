<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="css/dadmin.css">
    
</head>

<body>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setDateHeader("Expires", 0); // Proxies
    Integer adminId = (Integer) session.getAttribute("userId");
    String adminName = (String) session.getAttribute("user");
    if (adminId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<div class="navbar">
    <h1><i class="fa fa-hospital"></i> Admin Dashboard</h1>
    <div class="links">
        <a href="viewDoctors.jsp">Doctors</a>
        <a href="addDoctor.jsp">Add Doctor</a>
        <a href="addDoctorSlot.jsp">Add Slots</a>
        <a href="viewAllAppointments.jsp">Appointments</a>
        <a href="viewPreviousApp_admin.jsp">Previous</a>
        <a href="addAppointment.jsp">Add Appointment</a>
        <a href="./LogoutServlet">Logout</a>
    </div>
</div>

<div class="dashboard">
    <h2>Welcome, <%= adminName %> 👋</h2>
    <p>Manage your hospital efficiently — doctors, appointments, and schedules at a glance.</p>

    <div class="cards">
        <div class="card">
            <i class="fa fa-user-md"></i>
            <h3>Manage Doctors</h3>
            <p>Add or review doctor profiles and specialties.</p>
        </div>

        <div class="card">
            <i class="fa fa-calendar-plus"></i>
            <h3>Doctor Slots</h3>
            <p>Create and manage available appointment slots.</p>
        </div>

        <div class="card">
            <i class="fa fa-clipboard-list"></i>
            <h3>Appointments</h3>
            <p>View or modify current scheduled appointments.</p>
        </div>

        <div class="card">
            <i class="fa fa-history"></i>
            <h3>Previous Appointments</h3>
            <p>Access archived or deleted appointment records.</p>
        </div>
    </div>
</div>

<footer>
        © 2025 Healsync — Patient Portal
    </footer>

</body>
</html>
