<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Login</title>

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    margin: 0;
}

.container {
    background: white;
    border-radius: 14px;
    width: 400px;
    padding: 35px;
    box-shadow: 0 15px 30px rgba(0,0,0,0.25);
    text-align: center;
    animation: fade 0.7s ease;
}

@keyframes fade {
    from { opacity: 0; transform: translateY(-25px); }
    to { opacity: 1; transform: translateY(0); }
}

.container h2 {
    margin-bottom: 25px;
    color: #2d3436;
}

.input-box {
    width: 100%;
    margin-bottom: 18px;
    position: relative;
}

.input-box input {
    width: 100%;
    padding: 13px;
    border-radius: 8px;
    border: 1.8px solid #ccc;
    font-size: 16px;
    transition: 0.3s;
}

.input-box input:focus {
    border-color: #00b894;
    box-shadow: 0 0 6px rgba(0,184,148,0.6);
    outline: none;
}

button {
    width: 100%;
    padding: 13px;
    background: #00b894;
    border: none;
    color: white;
    border-radius: 8px;
    font-size: 18px;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    background: #019875;
    transform: translateY(-1px);
}

.link {
    display: block;
    margin-top: 15px;
    text-decoration: none;
    color: #00b894;
    font-weight: bold;
}

.msg {
    margin-top: 15px;
    font-weight: bold;
    font-size: 15px;
}

.error {
    color: #d63031;
    animation: shake 0.3s;
}

.success {
    color: #00b894;
}


</style>

<script>
function validateForm() {

    let username = document.loginForm.Uname.value.trim();
    let password = document.loginForm.password.value.trim();
    let msg = document.getElementById("msg");

    let nameRegex = /^[A-Za-z ]+$/;

    if (username === "") {
        msg.innerText = "⚠ Username is required";
        msg.className = "msg error";
        return false;
    }

    if (!nameRegex.test(username)) {
        msg.innerText = "⚠ Username should contain only alphabets";
        msg.className = "msg error";
        return false;
    }

    if (password.length < 6) {
        msg.innerText = "⚠ Password must be at least 6 characters";
        msg.className = "msg error";
        return false;
    }

    msg.innerText = "";
    return true;
}
</script>

</head>
<body>

<div class="container">
    <h2>Login</h2>

    <form name="loginForm" action="LoginServlet" method="post" onsubmit="return validateForm();">

        <div class="input-box">
            <input type="text" name="Uname" placeholder="Username">
        </div>

        <div class="input-box">
            <input type="password" name="password" placeholder="Password">
        </div>

        <button type="submit">Login</button>
    </form>

    <a href="register.jsp" class="link">Create new account? Register</a>

    <p id="msg" class="msg"></p>

    <%  
        String serverMsg = request.getParameter("msg");
        if (serverMsg != null) {
    %>
        <p class="msg <%= serverMsg.contains("Success") ? "success" : "error" %>"><%= serverMsg %></p>
    <% } %>
</div>

</body>
</html>
