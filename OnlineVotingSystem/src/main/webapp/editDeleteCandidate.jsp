<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.voting.model.CandidateModel, jakarta.servlet.http.HttpSession"%>

<%
    CandidateModel cm = (CandidateModel) request.getAttribute("candidate");
    String msg = request.getParameter("msg");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Candidate Management</title>

<style>
    body {
        font-family: Arial;
        background: #e1f5fe;
        margin: 0;
        padding: 0;
    }
    .container {
        width: 55%;
        margin: 60px auto;
        background: white;
        padding: 25px;
        border-radius: 10px;
        box-shadow: 0px 0px 12px rgba(0, 0, 0, 0.2);
        animation: fadeIn .6s ease;
    }
    h2 {
        text-align: center;
        color: #0277bd;
        margin-bottom: 25px;
    }
    input[type="text"] {
        width: 92%;
        padding: 10px;
        margin-bottom: 15px;
        border-radius: 6px;
        border: 1px solid gray;
        font-size: 17px;
    }
    .btn {
        padding: 10px 20px;
        cursor: pointer;
        border: none;
        border-radius: 6px;
        font-size: 17px;
        transition: .3s;
    }
    .update-btn {
        background: #0277bd;
        color: white;
        width: 180px;
    }
    .update-btn:hover {
        background: #015f97;
        transform: scale(1.06);
    }
    .message {
        text-align: center;
        font-size: 20px;
        font-weight: bold;
        margin-bottom: 15px;
    }
    .success { color: green; }
    .error { color: red; }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>

</head>
<body>

<div class="container">
    <h2>Update Candidate Details</h2>

    <% if (msg != null) { %>
        <p class="message <%= msg.equals("success") ? "success" : "error" %>">
            <%= msg.equals("success") ? "Candidate Updated Successfully!" : "Failed to Update Candidate!" %>
        </p>
    <% } %>

    <form method="post" action="CandidateActionServlet">
        <input type="hidden" name="C_id" value="<%= cm.getC_id() %>">

        <label>Candidate Name</label>
        <input type="text" name="Cname" value="<%= cm.getCname() %>" required>

        <label>Party</label>
        <input type="text" name="party" value="<%= cm.getParty() %>" required>

        <input type="hidden" name="action" value="update">

        <center>
            <button type="submit" class="btn update-btn" id="updateButton">
                Update
            </button>
        </center>
    </form>
</div>

<script>
    // Button animation on click
    const updateBtn = document.getElementById("updateButton");
    updateBtn.addEventListener("click", () => {
        updateBtn.style.transform = "scale(0.9)";
        setTimeout(() => (updateBtn.style.transform = "scale(1)"), 200);
    });

    // Confirm popup before submit
    updateBtn.addEventListener("click", function (e) {
        if (!confirm("Are you sure you want to update the candidate?")) {
            e.preventDefault();
        }
    });
</script>

</body>
</html>
