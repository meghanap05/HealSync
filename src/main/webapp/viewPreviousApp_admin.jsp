<%@ page import="java.util.*, com.src.model.Appointment, com.src.dao.*, java.sql.*, java.time.LocalDateTime, java.time.format.DateTimeFormatter" %>
<% 
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setDateHeader("Expires", 0); // Proxies
String message = (String) request.getAttribute("msg"); 
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Previous Appointments</title>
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
            background-color: #0a74da;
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

        /* Container & Table */
        .container {
            max-width: 1000px;
            margin: 40px auto;
            background: #fff;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.08);
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

        th, td {
            padding: 14px 12px;
            text-align: center;
        }

        th {
            background-color: #0a74da;
            color: white;
            font-weight: 600;
        }

        td {
            border-bottom: 1px solid #eaeaea;
        }

        tr:hover {
            background-color: #f4f9ff;
        }

        .msg {
            text-align: center;
            color: green;
            margin-bottom: 20px;
            font-weight: 600;
        }

        @media(max-width: 768px){
            .container {
                padding: 20px 10px;
            }

            nav a {
                display: block;
                margin: 8px 0;
            }
        }
    </style>
</head>
<body>

<header>
    <div class="header-logo">
        <i class="fas fa-clinic-medical"></i>
        <span>Healsync Admin</span>
    </div>
    <i class="fa fa-history" style="margin-right: 10px;"></i> Previous Appointments
</header>

<nav>
    <a href="dashboard_admin.jsp"><i class="fa fa-home"></i> Dashboard</a>
    <a href="viewDoctors.jsp"><i class="fa fa-user-md"></i> View Doctors</a>
    <a href="addDoctor.jsp"><i class="fa fa-user-plus"></i> Add Doctor</a>
    <a href="addDoctorSlot.jsp"><i class="fa fa-clock"></i> Add Doctor Slot</a>
    <a href="viewAllAppointments.jsp"><i class="fa fa-calendar-check"></i> View Appointments</a>
    <a href="addAppointment.jsp"><i class="fa fa-calendar-plus"></i> Add Appointment</a>
    <a href="./LogoutServlet"><i class="fa fa-sign-out-alt"></i> Logout</a>
</nav>

<div class="container">
    <% if (message != null) { %>
        <p class="msg"><%= message %></p>
    <% } %>

    <table>
        <tr>
            <th>ID</th>
            <th>Patient Name</th>
            <th>Doctor Name</th>
            <th>Appointment Slot</th>
        </tr>
        <%
            AppointmentDAO adao = new AppointmentDAO();
            List<Appointment> appts = adao.getAllPreviousAppointments();
            for(Appointment a : appts){
        %>
        <tr>
            <td><%= a.getAppointmentId() %></td>
            <%
                String patientName = "";
                try (Connection con = DBConnection.getConn();
                     PreparedStatement ps = con.prepareStatement("SELECT name FROM patients WHERE patient_id = ?")) {
                    ps.setInt(1, a.getPatientId());
                    ResultSet rs = ps.executeQuery();
                    if (rs.next()) { patientName = rs.getString("name"); }
                } catch (SQLException e) { e.printStackTrace(); }
            %>
            <td><%= patientName %></td>
            <%
                String doctorName = "";
                try (Connection con = DBConnection.getConn();
                     PreparedStatement ps = con.prepareStatement("SELECT name FROM doctors WHERE doctor_id = ?")) {
                    ps.setInt(1, a.getDoctorId());
                    ResultSet rs = ps.executeQuery();
                    if (rs.next()) { doctorName = rs.getString("name"); }
                } catch (SQLException e) { e.printStackTrace(); }
            %>
            <td><%= doctorName %></td>
            <%
                DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd MMM yyyy, hh:mm a");
                String formattedDateTime = a.getAppointmentDateTime().format(formatter);
            %>
            <td><%= formattedDateTime %></td>
        </tr>
        <% } %>
    </table>
</div>
</body>
</html>
