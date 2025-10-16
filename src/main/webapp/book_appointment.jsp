<%@ page import="com.src.dao.*,com.src.model.*" %>
<%@ page import="java.time.*,java.util.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setDateHeader("Expires", 0); // Proxies
%>
<!DOCTYPE html>
<html>
<head>
<title>Book Appointment</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
    body {
        font-family: 'Segoe UI', sans-serif;
        margin: 0;
        background-color: #f9fbfd;
        color: #333;
    }

    header {
        background: #0a74da;
        color: white;
        text-align: center;
        padding: 18px 0;
        font-size: 22px;
        letter-spacing: 0.5px;
        position: relative;
    }

    /* Logo and text container */
    .header-logo {
        position: absolute;
        left: 20px;
        top: 50%;
        transform: translateY(-50%);
        display: flex;
        align-items: center;
    }

    .header-logo img {
        height: 40px;
        margin-right: 10px;
    }

    .header-logo span {
        font-size: 18px;
        font-weight: 600;
    }

    nav {
        background: white;
        text-align: center;
        box-shadow: 0 1px 3px rgba(0,0,0,0.1);
        padding: 12px 0;
    }

    nav a {
        margin: 0 18px;
        text-decoration: none;
        color: #0a74da;
        font-weight: 600;
        transition: 0.3s;
    }

    nav a:hover {
        color: #084b9a;
        text-decoration: underline;
    }

    .wrapper {
        max-width: 700px;
        margin: 40px auto;
        background: #fff;
        border-radius: 10px;
        padding: 40px;
        box-shadow: 0 3px 10px rgba(0,0,0,0.08);
    }

    h2 {
        color: #0a74da;
        font-weight: 600;
        margin-bottom: 10px;
    }

    form {
        margin-bottom: 30px;
    }

    select, input[type="date"], input[type="text"], input[type="email"], input[type="submit"] {
        width: 100%;
        padding: 10px 12px;
        margin: 8px 0 18px;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 15px;
        box-sizing: border-box;
    }

    input[type="submit"] {
        background-color: #0a74da;
        color: white;
        font-weight: bold;
        border: none;
        cursor: pointer;
        transition: background 0.3s;
    }

    input[type="submit"]:hover {
        background-color: #084b9a;
    }

    .msg {
        text-align: center;
        color: #d9534f;
        font-weight: 600;
    }

    .step {
        margin-bottom: 35px;
        border-bottom: 1px solid #eee;
        padding-bottom: 20px;
    }

    .step:last-child {
        border-bottom: none;
    }
</style>
</head>

<body>
<header>
    <div class="header-logo">
    <i class="fas fa-clinic-medical"></i> Healsync
</div>
    <i class="fa fa-calendar-plus" style="margin-right: 10px;"></i> Book Appointment
</header>

<nav>
    <a href="dashboard_patient.jsp"><i class="fa fa-home"></i> Dashboard</a>
    <a href="view_appointment.jsp"><i class="fa fa-calendar-check"></i> Upcoming</a>
    <a href="viewPreviousApp_patient.jsp"><i class="fa fa-history"></i> Previous</a>
    <a href="./LogoutServlet"><i class="fa fa-sign-out-alt"></i> Logout</a>
</nav>

<div class="wrapper">

<%
DoctorDAO ddao = new DoctorDAO();
DoctorSlotDAO sdao = new DoctorSlotDAO();
String doctorIdStr = request.getParameter("doctorId");
String dateStr = request.getParameter("date");
int doctorId = (doctorIdStr != null && !doctorIdStr.isEmpty()) ? Integer.parseInt(doctorIdStr) : -1;
LocalDate selectedDate = (dateStr != null && !dateStr.isEmpty()) ? LocalDate.parse(dateStr) : null;
%>

<!-- STEP 1: Select Doctor -->
<div class="step">
    <h2><i class="fa fa-user-md"></i> Step 1: Select Doctor</h2>
    <form method="get">
        <select name="doctorId" onchange="this.form.submit()" required>
            <option value="">-- Choose Doctor --</option>
            <% for (Doctor d : ddao.getAllDoctors()) { 
                   String selected = (doctorId == d.getDoctorId()) ? "selected" : "";
            %>
            <option value="<%=d.getDoctorId()%>" <%=selected%>>
                <%=d.getName()%> — <%=d.getSpecialization()%>
            </option>
            <% } %>
        </select>
    </form>
</div>

<%
if (doctorId != -1) {
    java.time.LocalDate today = java.time.LocalDate.now();
%>
<div class="step">
    <h2><i class="fa fa-calendar-day"></i> Step 2: Pick a Date</h2>
    <form method="get">
        <input type="hidden" name="doctorId" value="<%= doctorId %>">
        <input type="date" name="date" value="<%= (selectedDate != null) ? selectedDate : "" %>" min="<%= today %>" required>
        <input type="submit" value="Show Slots">
    </form>
</div>
<%
}
%>

<% if (doctorId != -1 && selectedDate != null) { 
       List<DoctorSlot> slots = sdao.getAvailableSlotsByDate(doctorId, selectedDate);
       if (slots.isEmpty()) { %>
           <p class="msg">No available slots for this doctor on this date.</p>
<%     } else { %>
<div class="step">
    <h2><i class="fa fa-clipboard-check"></i> Step 3: Confirm & Book</h2>
    <form action="./BookAppointmentServlet" method="post">
        <input type="hidden" name="doctorId" value="<%=doctorId%>">
        <input type="hidden" name="date" value="<%=selectedDate%>">

        <label>Available Slots:</label>
        <select name="slotId" required>
            <% for (DoctorSlot s : slots) { %>
                <option value="<%=s.getSlotId()%>">
                    <%= s.getSlotDateTime().toLocalTime().format(java.time.format.DateTimeFormatter.ofPattern("hh:mm a")) %>
                </option>
            <% } %>
        </select>

        <label>Full Name:</label>
        <input type="text" name="name" placeholder="Enter your name" required>

        <label>Email:</label>
        <input type="email" name="email" placeholder="example@email.com" required>

        <label>Phone:</label>
        <input type="text" name="phone" placeholder="Enter phone number" required>

        <label>Gender:</label>
        <select name="gender" required>
            <option value="">-- Select Gender --</option>
            <option>Male</option>
            <option>Female</option>
            <option>Other</option>
        </select>

        <input type="submit" value="Book Appointment">
    </form>
</div>
<% } } %>
</div>
</body>
</html>
