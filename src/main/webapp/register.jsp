<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setDateHeader("Expires", 0); // Proxies
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Patient Registration - Hospital Appointment System</title>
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

        .register-box {
            background: #fff;
            padding: 40px 30px;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 420px;
            text-align: center;
        }

        .register-box h2 {
            color: #0a74da;
            margin-bottom: 25px;
            font-size: 26px;
        }

        form input, form select {
            width: 100%;
            padding: 12px;
            margin: 8px 0;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 15px;
            box-sizing: border-box;
        }

        form select {
            background-color: #fff;
        }

        button {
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

        button:hover {
            background-color: #084b9a;
        }

        p {
            margin-top: 15px;
            font-size: 14px;
        }

        p a {
            color: #0a74da;
            text-decoration: none;
            font-weight: 600;
        }

        p a:hover {
            text-decoration: underline;
        }

        #passwordMsg, .msg span {
            color: red;
            font-size: 14px;
        }

        @media(max-width:500px) {
            .register-box {
                padding: 30px 20px;
            }
        }
    </style>

    <script>
        function validateForm() {
            var pass = document.forms["regForm"]["password"].value;
            var cpass = document.forms["regForm"]["confirm_password"].value;
            var msg = document.getElementById("passwordMsg");

            if (pass !== cpass) {
                msg.textContent = "Passwords do not match!";
                return false;
            } else {
                msg.textContent = "";
                return true;
            }
        }

        window.history.forward();
        function noBack(){ window.history.forward(); }
    </script>
</head>
<body>
    <div class="register-box">
        <h2><i class="fa fa-user-plus"></i> Patient Registration</h2>
        <form name="regForm" action="./PatientRegisterServlet" method="post" onsubmit="return validateForm();">
            <input type="text" name="name" placeholder="Full Name" required>
            <input type="email" name="email" placeholder="Email" required>
            <input type="password" name="password" placeholder="Password" required>
            <input type="password" name="confirm_password" placeholder="Confirm Password" required>
            <select name="gender" required>
                <option value="">Select Gender</option>
                <option value="Male">Male</option>
                <option value="Female">Female</option>
                <option value="Other">Other</option>
            </select>
            <input type="text" name="phone" placeholder="Phone Number" required pattern="[0-9]{10}" title="Enter 10 digit phone number">

            <span id="passwordMsg"></span>

            <div class="msg">
                <% 
                    String msg = (String) session.getAttribute("msg");
                    if(msg != null){
                %>
                <span><%= msg %></span>
                <%
                        session.removeAttribute("msg");
                    }
                %>
            </div>

            <button type="submit"><i class="fa fa-user-check"></i> Register</button>
        </form>
        <p>Already have an account? <a href="login.jsp">Login here</a></p>
    </div>
</body>
</html>
