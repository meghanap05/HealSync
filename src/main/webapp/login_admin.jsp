<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setDateHeader("Expires", 0); // Proxies
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Login - Hospital Appointment System</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background-color: #f9fbfd;
    margin: 0;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

.login-container {
    background: #fff;
    padding: 40px 30px;
    border-radius: 12px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.1);
    max-width: 400px;
    width: 100%;
    text-align: center;
}

.toggle-buttons {
    display: flex;
    justify-content: center;
    margin-bottom: 20px;
}

.toggle-buttons button {
    flex: 1;
    padding: 10px 0;
    font-weight: 600;
    border: none;
    background: #e0e0e0;
    cursor: pointer;
    transition: 0.3s;
    border-radius: 6px;
    margin: 0 5px;
}

.toggle-buttons button.active {
    background: #0a74da;
    color: white;
}

.login-form {
    display: block;
    text-align: left;
}

.login-form h2 {
    text-align: center;
    color: #0a74da;
    margin-bottom: 20px;
}

.login-form input {
    width: 100%;
    padding: 12px;
    margin: 8px 0;
    border-radius: 6px;
    border: 1px solid #ccc;
    font-size: 15px;
}

.login-form button {
    width: 100%;
    padding: 12px;
    background-color: #0a74da;
    color: white;
    border: none;
    border-radius: 6px;
    font-weight: 600;
    cursor: pointer;
    font-size: 16px;
    transition: 0.3s;
    margin-top: 10px;
}

.login-form button:hover {
    background-color: #084b9a;
}

.msg {
    color: red;
    font-size: 14px;
    text-align: center;
    margin-bottom: 10px;
}

@media(max-width:500px){
    .login-container { padding: 30px 20px; }
    .toggle-buttons button { font-size: 14px; }
}
</style>

<script>
window.history.forward();
function noBack(){window.history.forward();}
</script>
</head>
<body>

<div class="login-container">
    <div class="toggle-buttons">
        <button onclick="window.location.href='login.jsp'">Patient</button>
        <button class="active">Admin</button>
    </div>

    <form id="admin" class="login-form" action="./LoginServleta" method="post">
        <h2><i class="fa fa-user-shield"></i> Admin Login</h2>
        <input type="text" placeholder="Username" name="username" required>
        <input type="password" placeholder="Password" name="password" required>

        <% String msg2 = request.getParameter("msg2");
           if (msg2 != null) { %>
            <div class="msg"><%= msg2 %></div>
        <% } %>

        <% String msg1 = (String) session.getAttribute("msg1");
           if (msg1 != null) { %>
            <div class="msg"><%= msg1 %></div>
        <% session.removeAttribute("msg1"); } %>

        <button type="submit"><i class="fa fa-sign-in-alt"></i> Log In</button>
    </form>
</div>

</body>
</html>
