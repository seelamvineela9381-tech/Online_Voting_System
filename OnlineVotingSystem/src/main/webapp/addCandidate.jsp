<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Add Candidate</title>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .form-container {
        background: #ffffff;
        padding: 40px 50px;
        width: 420px;
        border-radius: 12px;
        box-shadow: 0 0 15px rgba(0,0,0,0.2);
        animation: fadeIn 0.8s ease-in-out;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #1e293b;
    }

    label {
        font-size: 15px;
        font-weight: bold;
        color: #1e293b;
    }

    input {
        width: 100%;
        padding: 12px;
        margin: 8px 0 18px;
        border: 1px solid #aaa;
        border-radius: 6px;
        font-size: 16px;
    }

    button {
        width: 100%;
        padding: 12px;
        font-size: 18px;
        background: #2563eb;
        color: #fff;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        transition: 0.3s;
    }

    button:hover {
        background: #1e40af;
    }

    .back {
        text-align: center;
        display: block;
        margin-top: 14px;
        text-decoration: none;
        color: #2563eb;
        font-weight: bold;
    }

    .error {
        color: red;
        text-align: center;
        margin-bottom: 12px;
        font-size: 15px;
    }
</style>

</head>
<body>

<div class="form-container">
    <h2>Add New Candidate</h2>

    <p id="msg" class="error"></p>

    <form id="candidateForm" action="AddCandidateServlet" method="post">
        <label>Candidate Name</label>
        <input type="text" name="Cname" id="Cname" placeholder="Enter candidate name" required>

        <label>Party</label>
        <input type="text" name="party" id="party" placeholder="Enter party name" required>

        <button type="submit">Add Candidate</button>
    </form>
    <%
    String msg = request.getParameter("msg");
    if (msg != null) {
        if (msg.equals("success")) {
%>
            <h3 style="color: green; text-align: center;">Candidate Added Successfully!</h3>
<%
        } else if (msg.equals("failed")) {
%>
            <h3 style="color: red; text-align: center;">Failed to Add Candidate!</h3>
<%
        }
    }
%>

    <a href="adminHome.jsp" class="back">⬅ Back to Dashboard</a>
</div>

<script>
    document.getElementById("candidateForm").addEventListener("submit", function(event) {
        let name = document.getElementById("Cname").value.trim();
        let party = document.getElementById("party").value.trim();
        let msg = document.getElementById("msg");

        let nameRegex = /^[A-Za-z ]+$/;

        if (!nameRegex.test(name)) {
            msg.innerText = "⚠ Candidate name must contain only alphabets";
            event.preventDefault();
            return;
        }

        if (!nameRegex.test(party)) {
            msg.innerText = "⚠ Party name must contain only alphabets";
            event.preventDefault();
            return;
        }

        msg.innerText = "";
    });
</script>

</body>
</html>
