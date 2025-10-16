<%@ page import="java.util.*, com.src.model.Appointment, com.src.dao.*, java.sql.*, java.time.format.DateTimeFormatter" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setDateHeader("Expires", 0); // Proxies
String message = (String) request.getAttribute("msg");
Integer patientId = (Integer) session.getAttribute("userId");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Your Appointments</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f9fbfd;
            margin: 0;
            color: #333;
        }

        header {
            background-color: #0a74da;
            color: white;
            text-align: center;
            padding: 18px 0;
            font-size: 26px;
            font-weight: 600;
            position: relative;
        }

        /* Logo container */
        .header-logo {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            display: flex;
            align-items: center;
            font-size: 18px;
            font-weight: 600;
        }

        .header-logo img {
            height: 40px;
            margin-right: 10px;
        }

        nav {
            background: white;
            text-align: center;
            padding: 12px 0;
            box-shadow: 0 1px 3px rgba(0,0,0,0.1);
        }

        nav a {
            color: #0a74da;
            margin: 0 20px;
            text-decoration: none;
            font-weight: 600;
            transition: 0.3s;
        }

        nav a:hover {
            text-decoration: underline;
            color: #084b9a;
        }

        .wrapper {
            max-width: 900px;
            margin: 40px auto;
            background: #fff;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.08);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

        th, td {
            padding: 14px 12px;
            text-align: left;
        }

        th {
            background-color: #0a74da;
            color: white;
            font-weight: 600;
            text-align: center;
        }

        td {
            text-align: center;
            border-bottom: 1px solid #eaeaea;
        }

        tr:hover {
            background-color: #f4f9ff;
        }

        .cancel-btn {
            background-color: #e74c3c;
            color: white;
            padding: 6px 12px;
            border-radius: 6px;
            text-decoration: none;
            transition: 0.3s;
            font-size: 14px;
        }

        .cancel-btn:hover {
            background-color: #c0392b;
        }

        .no-data {
            text-align: center;
            color: #777;
            padding: 40px 0;
            font-size: 16px;
        }

        .msg {
            text-align: center;
            color: green;
            margin-bottom: 20px;
            font-weight: 600;
        }
    </style>
</head>

<body>
<header>
    <div class="header-logo">
    <i class="fas fa-clinic-medical"></i> Healsync
</div>
    <i class="fa fa-calendar-check" style="margin-right: 10px;"></i> Your Appointments
</header>

<nav>
    <a href="dashboard_patient.jsp"><i class="fa fa-home"></i> Dashboard</a>
    <a href="book_appointment.jsp"><i class="fa fa-calendar-plus"></i> Book Appointment</a>
    <a href="viewPreviousApp_patient.jsp"><i class="fa fa-history"></i> Previous Appointments</a>
    <a href="./LogoutServlet"><i class="fa fa-sign-out-alt"></i> Logout</a>
</nav>

<div class="wrapper">

<% if (message != null) { %>
    <p class="msg"><%= message %></p>
<% } %>

<table>
    <tr>
        <th>Doctor</th>
        <th>Appointment Date & Time</th>
        <th>Action</th>
    </tr>

<%
AppointmentDAO adao = new AppointmentDAO();
List<Appointment> list = (List<Appointment>) adao.getAppointmentsByPatient(patientId);

if (list != null && !list.isEmpty()) {
    for (Appointment a : list) {
        String doctorName = "";
        try (Connection con = DBConnection.getConn();
             PreparedStatement ps = con.prepareStatement("SELECT * FROM doctors WHERE doctor_id = ?")) {
            ps.setInt(1, a.getDoctorId());
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                doctorName = rs.getString("name");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
%>
    <tr>
        <td><%= doctorName %></td>
        <%
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd MMM yyyy, hh:mm a");
        String formattedDateTime = a.getAppointmentDateTime().format(formatter);
        %>
        <td><%= formattedDateTime %></td>
        <td>
            <a class="cancel-btn" href="<%= request.getContextPath() %>/CancelAppointmentServlet?id=<%= a.getAppointmentId() %>">
                Cancel
            </a>
        </td>
    </tr>
<%
    }
} else {
%>
    <tr>
        <td colspan="3" class="no-data">No appointments found.</td>
    </tr>
<%
}
%>
</table>
</div>

</body>
</html>
