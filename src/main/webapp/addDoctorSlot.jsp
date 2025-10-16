<%@ page import="com.src.dao.*, com.src.model.*, java.time.*, java.util.*, java.time.format.DateTimeFormatter" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setDateHeader("Expires", 0); // Proxies
Integer adminId = (Integer) session.getAttribute("userId");
if (adminId == null) {
    response.sendRedirect("login.jsp");
    return;
}

DoctorDAO doctorDAO = new DoctorDAO();
List<Doctor> doctors = doctorDAO.getAllDoctors();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Doctor Slots</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background-color: #f9fbfd;
    margin: 0;
    color: #333;
}

/* Header & Logo */
header {
    background: #0a74da;
    color: white;
    text-align: center;
    padding: 18px 0;
    font-size: 26px;
    font-weight: 600;
    position: relative;
}

.header-logo {
    position: absolute;
    left: 20px;
    top: 50%;
    transform: translateY(-50%);
    display: flex;
    align-items: center;
}

.header-logo i {
    font-size: 28px;
    margin-right: 8px;
}

.header-logo span {
    font-size: 18px;
    font-weight: 600;
}

/* Navigation */
nav {
    background: white;
    text-align: center;
    padding: 12px 0;
    box-shadow: 0 1px 3px rgba(0,0,0,0.1);
}

nav a {
    color: #0a74da;
    margin: 0 15px;
    text-decoration: none;
    font-weight: 600;
    transition: 0.3s;
}

nav a:hover {
    color: #084b9a;
    text-decoration: underline;
}

/* Main container */
main {
    max-width: 500px;
    margin: 40px auto;
    padding: 30px 25px;
    background: #fff;
    border-radius: 12px;
    box-shadow: 0 3px 10px rgba(0,0,0,0.08);
}

h1 {
    text-align: center;
    color: #0a74da;
    margin-bottom: 25px;
}

form label {
    display: block;
    margin: 15px 0 5px;
    font-weight: 600;
}

form select, form input[type=date], form input[type=time] {
    width: 100%;
    padding: 10px;
    border-radius: 6px;
    border: 1px solid #ccc;
    font-size: 15px;
}

button {
    margin-top: 20px;
    width: 100%;
    padding: 12px;
    background-color: #0a74da;
    color: white;
    border: none;
    border-radius: 6px;
    font-weight: 600;
    cursor: pointer;
    transition: 0.3s;
    font-size: 16px;
}

button:hover {
    background-color: #084b9a;
}

.msg {
    text-align: center;
    color: green;
    margin-bottom: 20px;
    font-weight: 600;
}

@media(max-width:500px){
    nav a { display: block; margin: 8px 0; }
}
</style>

<script>
window.history.forward();
function noBack(){window.history.forward();}
</script>
</head>
<body>

<header>
    <div class="header-logo">
        <i class="fas fa-clinic-medical"></i>
        <span>Healsync Admin</span>
    </div>
    <i class="fa fa-calendar-plus" style="margin-right: 10px;"></i> Add Doctor Slots
</header>

<nav>
    <a href="dashboard_admin.jsp"><i class="fa fa-home"></i> Dashboard</a>
    <a href="viewDoctors.jsp"><i class="fa fa-user-md"></i> View Doctors</a>
    <a href="addDoctor.jsp"><i class="fa fa-user-plus"></i> Add Doctor</a>
    <a href="viewAllAppointments.jsp"><i class="fa fa-calendar-check"></i> View Appointments</a>
    <a href="viewPreviousApp_admin.jsp"><i class="fa fa-history"></i> Previous Appointments</a>
    <a href="addAppointment.jsp"><i class="fa fa-calendar-plus"></i> Add Appointment</a>
    <a href="./LogoutServlet"><i class="fa fa-sign-out-alt"></i> Logout</a>
</nav>

<main>
<%
    String msg = request.getParameter("msg");
    if (msg != null) {
%>
    <p class="msg"><%= msg %></p>
<%
    }
%>

<form action="AddDoctorSlotServlet" method="post">
    <label for="doctorId">Select Doctor:</label>
    <select name="doctorId" id="doctorId" required>
        <option value="">-- Select Doctor --</option>
        <% for(Doctor d : doctors) { %>
            <option value="<%=d.getDoctorId()%>"><%= d.getName() %> - <%= d.getSpecialization() %></option>
        <% } %>
    </select>

    <label for="date">Select Date:</label>
    <input type="date" name="date" id="date" required min="<%= LocalDate.now() %>">

    <label for="time">Select Time:</label>
    <input type="time" name="time" id="time" required>

    <button type="submit"><i class="fa fa-plus"></i> Add Slot</button>
</form>
</main>

</body>
</html>
