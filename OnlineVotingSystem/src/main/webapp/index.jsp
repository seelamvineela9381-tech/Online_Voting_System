<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Online Voting System</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        text-align: center;
    }

    .container {
        background: white;
        padding: 40px 60px;
        border-radius: 12px;
        box-shadow: 0 0 15px rgba(0,0,0,0.3);
        animation: fade 0.7s ease-in-out;
        width: 420px;
    }

    @keyframes fade {
        from { opacity: 0; transform: translateY(-25px); }
        to { opacity: 1; transform: translateY(0); }
    }

    h2 {
        color: #2c3e50;
        margin-bottom: 25px;
        font-size: 28px;
        text-transform: uppercase;
    }

    .btn {
        display: inline-block;
        margin: 10px;
        padding: 12px 25px;
        font-size: 18px;
        border-radius: 6px;
        border: none;
        cursor: pointer;
        text-decoration: none;
        transition: 0.3s;
        color: white;
    }

    .register {
        background: #16a34a;
    }
    .register:hover {
        background: #0f7534;
    }

    .login {
        background: #0077ff;
    }
    .login:hover {
        background: #0059c7;
    }

    p {
        margin-top: 15px;
        color: #34495e;
        font-size: 15px;
    }
</style>

</head>
<body>

<div class="container">
    <h2>Online Voting System</h2>

    <a href="register.jsp" class="btn register">Register</a>
    <a href="login.jsp" class="btn login">Login</a>

    <p>Vote securely & make your voice count!</p>
</div>

</body>
</html>
