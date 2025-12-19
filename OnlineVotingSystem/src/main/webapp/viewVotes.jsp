<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.voting.model.CandidateModel" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Election Results</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f9f9f9;
        }
        h2 {
            text-align: center;
            margin-top: 30px;
            color: #333;
        }
        table {
            width: 80%;
            max-width: 900px;
            margin: 20px auto;
            border-collapse: collapse;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
            background-color: #fff;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 12px 15px;
            text-align: center;
        }
        th {
            background-color: #4CAF50;
            color: white;
            font-size: 16px;
        }
        tr:nth-child(even){
            background-color: #f2f2f2;
        }
        tr:hover {
            background-color: #c8e6c9;
            cursor: pointer;
        }
        .no-data {
            text-align: center;
            font-weight: bold;
            color: red;
        }
        @media screen and (max-width: 600px) {
            table, th, td {
                font-size: 14px;
                padding: 8px;
            }
        }
        .back-btn {
            display: block;
            width: 120px;
            margin: 20px auto;
            padding: 10px 0;
            text-align: center;
            background-color: #4CAF50;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: background-color 0.3s;
        }
        .back-btn:hover {
            background-color: #45a049;
        }
    </style>
   
</head>
<body>

<h2>Election Results</h2>

<%
    List<CandidateModel> list = (List<CandidateModel>) request.getAttribute("voteList");
%>

<table>
    <tr>
        <th>ID</th>
        <th>Candidate Name</th>
        <th>Party</th>
        <th>Votes</th>
    </tr>

<%
    if (list != null && !list.isEmpty()) {
        for (CandidateModel cm : list) {
%>
    <tr>
        <td><%= cm.getC_id() %></td>
        <td><%= cm.getCname() %></td>
        <td><%= cm.getParty() %></td>
        <td><%= cm.getVotes() %></td>
    </tr>
<%
        }
    } else {
%>
    <tr>
        <td colspan="4" class="no-data">No candidates found</td>
    </tr>
<%
    }
%>
</table>

<a href="adminHome.jsp" class="back-btn">Back to Dashboard</a>

</body>
</html>
