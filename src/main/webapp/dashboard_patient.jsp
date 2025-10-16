<%@ page import="java.util.*, com.src.dao.*, com.src.model.*, java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setDateHeader("Expires", 0); // Proxies
Integer patientId = (Integer) session.getAttribute("userId");
String name = (String) session.getAttribute("user");
if (patientId == null) {
    response.sendRedirect("login.jsp");
    return;
}

AppointmentDAO dao = new AppointmentDAO();
List<Appointment> upcoming = dao.getAppointmentsByPatient(patientId);
int prevCount = dao.getAppointmentsByPatient(patientId).size();

// Count available doctors
int doctorCount = 0;
try (Connection con = DBConnection.getConn();
     PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM doctors");
     ResultSet rs = ps.executeQuery()) {
    if (rs.next()) doctorCount = rs.getInt(1);
} catch (SQLException e) { e.printStackTrace(); }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Patient Dashboard</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<link rel="stylesheet" href="css/dpatient.css">

<style>
/* Healsync corner logo */
.corner-logo {
    position: fixed;
    top: 20px;
    right: 15px;
    font-size: 22px;
    font-weight: bold;
    color: #0a74da;
    display: flex;
    align-items: center;
}

.corner-logo i {
    margin-right: 5px;
    animation: pulse 2s infinite;
}

@keyframes pulse {
    0% { transform: scale(1); opacity: 1; }
    50% { transform: scale(1.2); opacity: 0.7; }
    100% { transform: scale(1); opacity: 1; }
}
</style>

</head>
<body>

<!-- Healsync logo in the corner -->
<div class="corner-logo">
    <i class="fas fa-clinic-medical"></i> Healsync
</div>

<div class="sidebar">
    <a href="book_appointment.jsp"><i class="fa fa-calendar-plus"></i>Book Appointment</a>
    <a href="view_appointment.jsp"><i class="fa fa-calendar-check"></i>Upcoming</a>
    <a href="viewPreviousApp_patient.jsp"><i class="fa fa-history"></i>Previous</a>
    <a href="./LogoutServlet"><i class="fa fa-sign-out-alt"></i>Logout</a>
</div>

<div class="main">
    <header>Welcome, <%= name %> 👋</header>
    <p style="color:#555; font-size:16px;">Here's an overview of your appointments and hospital updates.</p>

    <div class="info-boxes">
        <div class="info-box">
            <i class="fa fa-calendar-day"></i>
            <h3>Next Appointment</h3>
            <p>
                <%
                    if(!upcoming.isEmpty()){
                        out.print(upcoming.get(0).getAppointmentDateTime());
                    } else {
                        out.print("No upcoming appointment");
                    }
                %>
            </p>
        </div>

        <div class="info-box">
            <i class="fa fa-calendar-check"></i>
            <h3>Upcoming Appointments</h3>
            <p><%= upcoming.size() %></p>
        </div>

        <div class="info-box">
            <i class="fa fa-history"></i>
            <h3>Previous Appointments</h3>
            <p><%= prevCount %></p>
        </div>

        <div class="info-box">
            <i class="fa fa-user-md"></i>
            <h3>Available Doctors</h3>
            <p><%= doctorCount %> doctors available</p>
        </div>
    </div>

    <footer>
        © 2025 Healsync — Patient Portal
    </footer>
</div>

</body>
</html>
