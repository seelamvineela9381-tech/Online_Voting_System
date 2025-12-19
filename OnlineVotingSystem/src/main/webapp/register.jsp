<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Register</title>

<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', sans-serif;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .register-container {
        background: white;
        padding: 40px 50px;
        width: 400px;
        border-radius: 14px;
        box-shadow: 0 15px 30px rgba(0,0,0,0.25);
        animation: fade 0.8s ease;
    }

    @keyframes fade {
        from { opacity: 0; transform: translateY(-30px); }
        to { opacity: 1; transform: translateY(0); }
    }

    h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #2d3436;
    }

    input, select {
        width: 100%;
        padding: 13px;
        margin: 10px 0;
        border: 1.8px solid #ccc;
        border-radius: 8px;
        font-size: 16px;
        transition: 0.3s;
    }

    input:focus, select:focus {
        border-color: #00b894;
        outline: none;
        box-shadow: 0 0 6px rgba(0,184,148,0.6);
    }

    button {
        width: 100%;
        padding: 13px;
        margin-top: 15px;
        font-size: 18px;
        color: white;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        background: #00b894;
        transition: 0.3s;
    }

    button:hover {
        background: #019875;
        transform: translateY(-1px);
    }

    .link {
        margin-top: 15px;
        text-align: center;
        display: block;
        text-decoration: none;
        color: #00b894;
        font-weight: bold;
    }

    .error {
        color: #d63031;
        text-align: center;
        font-size: 15px;
        margin-bottom: 8px;
        animation: shake 0.3s;
    }

    @keyframes shake {
        0% { transform: translateX(0); }
        25% { transform: translateX(-5px); }
        50% { transform: translateX(5px); }
        75% { transform: translateX(-5px); }
        100% { transform: translateX(0); }
    }
</style>
</head>

<body>

<div class="register-container">
    <h2>Create Account</h2>

    <p class="error" id="errorMsg"></p>

    <form id="registerForm" action="RegisterServlet" method="post">
        <input type="text" name="Uname" id="Uname" placeholder="Full Name">
        <input type="password" name="password" id="password" placeholder="Password">

        <select name="role" id="role">
            <option value="">-- Select Role --</option>
            <option value="voter">Voter</option>
        </select>

        <button type="submit">Register</button>
    </form>

    <a href="login.jsp" class="link">Already have an account? Login</a>
</div>

<script>
document.getElementById("registerForm").addEventListener("submit", function(event) {

    let name = document.getElementById("Uname").value.trim();
    let pass = document.getElementById("password").value.trim();
    let role = document.getElementById("role").value;
    let errorMsg = document.getElementById("errorMsg");

    let nameRegex = /^[A-Za-z ]+$/;
    let passwordRegex = /^(?=.*[A-Za-z])(?=.*\d).{6,}$/;

    if (name === "") {
        errorMsg.innerText = "⚠ Name is required";
        event.preventDefault();
        return;
    }

    if (!nameRegex.test(name)) {
        errorMsg.innerText = "⚠ Name must contain only alphabets";
        event.preventDefault();
        return;
    }

    if (!passwordRegex.test(pass)) {
        errorMsg.innerText = "⚠ Password must be at least 6 characters with letters & numbers";
        event.preventDefault();
        return;
    }

    if (role === "") {
        errorMsg.innerText = "⚠ Please select a role";
        event.preventDefault();
        return;
    }

    errorMsg.innerText = "";
});
</script>

</body>
</html>
