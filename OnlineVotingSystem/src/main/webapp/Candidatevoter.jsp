<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.voting.model.CandidateModel" %>
<%@ page import="com.voting.model.UserModel" %>

<%
    // Session validation
    if (session == null || session.getAttribute("voter") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<CandidateModel> list =
            (List<CandidateModel>) request.getAttribute("candidateList");

    String msg = (String) request.getAttribute("msg");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Vote Here</title>

<style>
body { font-family: Arial, sans-serif; }

table {
    width: 70%;
    border-collapse: collapse;
    margin: 20px auto;
}

th, td {
    border: 1px solid #444;
    padding: 10px;
    text-align: center;
}

th {
    background-color: #4CAF50;
    color: white;
}

.vote-btn {
    padding: 8px 15px;
    background-color: green;
    color: white;
    border: none;
    cursor: pointer;
    border-radius: 5px;
}

.vote-btn:hover {
    background-color: darkgreen;
}

.message-success {
    color: green;
    font-size: 18px;
    text-align: center;
    font-weight: bold;
    margin-top: 15px;
}

.message-error {
    color: red;
    font-size: 18px;
    text-align: center;
    font-weight: bold;
    margin-top: 15px;
}

.logout-btn {
    padding: 6px 12px;
    background-color: red;
    color: white;
    border: none;
    border-radius: 4px;
    cursor: pointer;
    float: right;
    margin: 20px;
}
</style>
</head>

<body>

<!-- Welcome -->
<h2 style="text-align:center;">
    Welcome, <%= ((UserModel) session.getAttribute("voter")).getUname() %> 👋
</h2>

<h2 style="text-align:center;">Cast Your Vote</h2>
<h4 style="text-align:center;">Please Select your Candidate</h4>

<!-- ✅ Message Display -->
<% if (msg != null) { %>
    <p class="message-success" style="color:red;"><%= msg %></p>
<% } %>

<!-- Voting Form -->
<form action="SubmitVoteServlet" method="post">
<table>
    <tr>
        <th>Select</th>
        <th>Candidate Name</th>
        <th>Party</th>
    </tr>

    <% if (list != null && !list.isEmpty()) {
        for (CandidateModel c : list) { %>
            <tr>
                <td>
                    <input type="radio"
                           name="candidateId"
                           value="<%= c.getC_id() %>"
                           required>
                </td>
                <td><%= c.getCname() %></td>
                <td><%= c.getParty() %></td>
            </tr>
    <% } } else { %>
        <tr>
            <td colspan="3" style="color:red;">
                No candidates available
            </td>
        </tr>
    <% } %>

</table>

<div style="text-align:center; margin-top:20px;">
    <button type="submit" class="vote-btn">Submit Vote</button>
</div>
</form>

</body>
</html>
