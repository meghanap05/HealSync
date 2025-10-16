<%@ page import="com.src.dao.*,com.src.model.*" %>
<%@ page import="java.time.*,java.util.*" %>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setDateHeader("Expires", 0); // Proxies
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Appointment</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background-color: #f9fbfd;
    margin: 0;
    color: #333;
}

/* Header and logo styles */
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

/* Container & forms */
.container {
    max-width: 500px;
    margin: 40px auto;
    background: #fff;
    padding: 30px 25px;
    border-radius: 12px;
    box-shadow: 0 3px 10px rgba(0,0,0,0.08);
}

h2 {
    color: #0a74da;
    margin-bottom: 15px;
    text-align: center;
}

select, input[type=text], input[type=email], input[type=date], input[type=submit] {
    width: 100%;
    padding: 10px;
    margin: 8px 0 15px 0;
    border-radius: 6px;
    border: 1px solid #ccc;
    font-size: 15px;
}

input[type=submit] {
    background-color: #0a74da;
    color: white;
    font-weight: 600;
    border: none;
    cursor: pointer;
    transition: 0.3s;
}

input[type=submit]:hover {
    background-color: #084b9a;
}

label {
    font-weight: 600;
}

.msg {
    text-align: center;
    color: red;
    margin: 15px 0;
    font-weight: 600;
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
    <i class="fa fa-calendar-plus" style="margin-right: 10px;"></i> Book an Appointment
</header>

<nav>
    <a href="dashboard_admin.jsp"><i class="fa fa-home"></i> Dashboard</a>
    <a href="viewDoctors.jsp"><i class="fa fa-user-md"></i> Doctors</a>
    <a href="addDoctorSlot.jsp"><i class="fa fa-clock"></i> Slots</a>
    <a href="viewAllAppointments.jsp"><i class="fa fa-calendar-check"></i> Appointments</a>
    <a href="viewPreviousApp_admin.jsp"><i class="fa fa-history"></i> Previous</a>
    <a href="./LogoutServlet"><i class="fa fa-sign-out-alt"></i> Logout</a>
</nav>

<div class="container">
<%
DoctorDAO ddao = new DoctorDAO();
DoctorSlotDAO sdao = new DoctorSlotDAO();
String doctorIdStr = request.getParameter("doctorId");
String dateStr = request.getParameter("date");
int doctorId = (doctorIdStr != null && !doctorIdStr.isEmpty()) ? Integer.parseInt(doctorIdStr) : -1;
LocalDate selectedDate = (dateStr != null && !dateStr.isEmpty()) ? LocalDate.parse(dateStr) : null;
%>

<!-- STEP 1: Select Doctor -->
<form method="get">
    <h2>Step 1: Select Doctor</h2>
    <select name="doctorId" onchange="this.form.submit()" required>
        <option value="">-- Select Doctor --</option>
        <% for (Doctor d : ddao.getAllDoctors()) { 
               String selected = (doctorId == d.getDoctorId()) ? "selected" : "";
        %>
        <option value="<%=d.getDoctorId()%>" <%=selected%>><%=d.getName()%> - <%=d.getSpecialization()%></option>
        <% } %>
    </select>
</form>

<% if (doctorId != -1) { 
    java.time.LocalDate today = java.time.LocalDate.now();
%>
<!-- STEP 2: Select Date -->
<form method="get">
    <input type="hidden" name="doctorId" value="<%=doctorId%>">
    <h2>Step 2: Select Date</h2>
    <input type="date" name="date" value="<%= (selectedDate != null) ? selectedDate : "" %>" min="<%= today %>" required>
    <input type="submit" value="Show Slots">
</form>
<% } %>

<% if (doctorId != -1 && selectedDate != null) { 
       List<DoctorSlot> slots = sdao.getAvailableSlotsByDate(doctorId, selectedDate);
       if (slots.isEmpty()) { %>
           <p class="msg">No available slots for this doctor on this date.</p>
<%     } else { %>

<!-- STEP 3: Book Appointment -->
<form action="./AddAppointmentServlet" method="post">
    <input type="hidden" name="doctorId" value="<%=doctorId%>">
    <input type="hidden" name="date" value="<%=selectedDate%>">

    <h2>Step 3: Choose Slot & Enter Details</h2>

    <label>Available Slots:</label>
    <select name="slotId" required>
        <% for (DoctorSlot s : slots) { %>
            <option value="<%=s.getSlotId()%>">
                <%= s.getSlotDateTime().toLocalTime().format(java.time.format.DateTimeFormatter.ofPattern("hh:mm a")) %>
            </option>
        <% } %>
    </select>

    <label>Your Name:</label>
    <input type="text" name="name" placeholder="Enter full name" required>

    <label>Email:</label>
    <input type="email" name="email" placeholder="example@email.com" required>

    <label>Phone:</label>
    <input type="text" name="phone" placeholder="Enter phone number" required>

    <label>Gender:</label>
    <select name="gender" required>
        <option value="">-- Select Gender --</option>
        <option value="Male">Male</option>
        <option value="Female">Female</option>
        <option value="Other">Other</option>
    </select>

    <input type="submit" value="Book Appointment">
</form>

<% } } %>
</div>
</body>
</html>
