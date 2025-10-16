<%@ page import="java.util.*, com.src.dao.DoctorDAO, com.src.model.Doctor" %>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setDateHeader("Expires", 0); // Proxies
DoctorDAO dao = new DoctorDAO();
List<Doctor> doctors = dao.getAllDoctors();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Doctors</title>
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

/* Container & Table */
.container {
    max-width: 900px;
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

button {
    background-color: #e74c3c;
    color: white;
    border: none;
    padding: 6px 12px;
    border-radius: 6px;
    cursor: pointer;
    font-weight: 600;
    transition: 0.3s;
}

button:hover {
    background-color: #c0392b;
}

/* Responsive */
@media(max-width:768px){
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
    <i class="fa fa-user-md" style="margin-right: 10px;"></i> All Doctors
</header>

<nav>
    <a href="dashboard_admin.jsp"><i class="fa fa-home"></i> Dashboard</a>
    <a href="addDoctor.jsp"><i class="fa fa-user-plus"></i> Add Doctor</a>
    <a href="addDoctorSlot.jsp"><i class="fa fa-clock"></i> Add Doctor Slot</a>  
    <a href="viewAllAppointments.jsp"><i class="fa fa-calendar-check"></i> View Appointments</a>
    <a href="viewPreviousApp_admin.jsp"><i class="fa fa-history"></i> Previous Appointments</a>
    <a href="addAppointment.jsp"><i class="fa fa-calendar-plus"></i> Add Appointment</a>
    <a href="./LogoutServlet"><i class="fa fa-sign-out-alt"></i> Logout</a>
</nav>

<div class="container">
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Specialization</th>
            <th>Action</th>
        </tr>
        <%
            for(Doctor d : doctors){
        %>
        <tr>
            <td><%=d.getDoctorId()%></td>
            <td><%=d.getName()%></td>
            <td><%=d.getSpecialization()%></td>
            <td>
                <form action="DeleteDoctorServlet" method="post" style="display:inline;">
                    <input type="hidden" name="doctorId" value="<%=d.getDoctorId()%>"/>
                    <button type="submit"><i class="fa fa-trash"></i> Delete</button>
                </form>
            </td>
        </tr>
        <% } %>
    </table>
</div>

</body>
</html>
