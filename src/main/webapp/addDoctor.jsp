<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setDateHeader("Expires", 0); // Proxies
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Doctor</title>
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

/* Form container */
.container {
    max-width: 450px;
    margin: 40px auto;
    background: #fff;
    padding: 30px 25px;
    border-radius: 12px;
    box-shadow: 0 3px 10px rgba(0,0,0,0.08);
}

form label {
    font-weight: 600;
    display: block;
    margin-bottom: 5px;
}

form input[type=text] {
    width: 100%;
    padding: 10px;
    margin-bottom: 15px;
    border-radius: 6px;
    border: 1px solid #ccc;
    font-size: 15px;
}

button {
    background-color: #0a74da;
    color: white;
    border: none;
    padding: 10px 15px;
    border-radius: 6px;
    font-weight: 600;
    cursor: pointer;
    transition: 0.3s;
    width: 100%;
    font-size: 16px;
}

button:hover {
    background-color: #084b9a;
}

/* Responsive */
@media(max-width: 500px){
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
    <i class="fa fa-user-md" style="margin-right: 10px;"></i> Add Doctor
</header>

<nav>
    <a href="dashboard_admin.jsp"><i class="fa fa-home"></i> Dashboard</a>
    <a href="addDoctorSlot.jsp"><i class="fa fa-clock"></i> Add Doctor Slot</a>
    <a href="viewDoctors.jsp"><i class="fa fa-user-md"></i> View Doctors</a>
    <a href="viewAllAppointments.jsp"><i class="fa fa-calendar-check"></i> View Appointments</a>
    <a href="viewPreviousApp_admin.jsp"><i class="fa fa-history"></i> Previous Appointments</a>
    <a href="addAppointment.jsp"><i class="fa fa-calendar-plus"></i> Add Appointment</a>
    <a href="./LogoutServlet"><i class="fa fa-sign-out-alt"></i> Logout</a>
</nav>

<div class="container">
    <form action="./AddDoctorServlet" method="post">
        <label>Name:</label>
        <input type="text" name="name" placeholder="Enter doctor's name" required>

        <label>Specialization:</label>
        <input type="text" name="specialization" placeholder="Enter specialization" required>

        <button type="submit"><i class="fa fa-plus"></i> Add Doctor</button>
    </form>
</div>

</body>
</html>
