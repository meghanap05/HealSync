<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
    response.setHeader("Pragma", "no-cache"); // HTTP 1.0
    response.setDateHeader("Expires", 0); // Proxies
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Healsync</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #0a74da, #00c6ff);
    margin: 0;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

.container {
    background: #fff;
    padding: 50px 40px;
    border-radius: 20px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.15);
    text-align: center;
    max-width: 400px;
}

.logo {
    font-size: 60px;
    color: #0a74da;
    margin-bottom: 15px;
    animation: pulse 2s infinite;
}

h1 {
    color: #0a74da;
    margin-bottom: 10px;
    font-size: 32px;
}

p {
    font-size: 16px;
    color: #555;
    margin-bottom: 30px;
}

.btn {
    display: inline-block;
    background-color: #0a74da;
    color: white;
    text-decoration: none;
    padding: 12px 25px;
    margin: 10px 5px;
    border-radius: 8px;
    font-weight: 600;
    transition: 0.3s;
    font-size: 16px;
}

.btn:hover {
    background-color: #084b9a;
}

@keyframes pulse {
    0% { transform: scale(1); opacity: 1; }
    50% { transform: scale(1.1); opacity: 0.7; }
    100% { transform: scale(1); opacity: 1; }
}

@media(max-width:500px){
    .container { padding: 30px 20px; }
    .btn { width: 80%; margin: 10px 0; }
}
</style>

<script>
window.history.forward();
function noBack(){window.history.forward();}
</script>
</head>
<body>

<div class="container">
    <!-- Cool animated logo -->
    <div class="logo"><i class="fas fa-clinic-medical"></i></div>
    <h1>Healsync</h1>
    <p>Your trusted healthcare appointment platform</p>

    <a href="login.jsp" class="btn"><i class="fa fa-sign-in-alt"></i> Login</a>
    <a href="register.jsp" class="btn"><i class="fa fa-user-plus"></i> Register</a>
</div>

</body>
</html>
