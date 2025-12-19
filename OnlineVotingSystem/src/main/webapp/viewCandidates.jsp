<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.List, com.voting.model.CandidateModel" %>
<!DOCTYPE html>
<html>
<head>
<title>View Candidates</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="container mt-5">
<form method="get" action="ViewCandidatesServlet">
<h2 class="text-center fw-bold mb-4">All Candidates</h2>

<div class="text-end mb-3">
    <a href="adminHome.jsp" class="btn btn-secondary">⬅ Back to Dashboard</a>
</div>

<table class="table table-bordered table-striped">
    <thead class="table-success text-center">
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Party</th>
            <th>Action</th>
        </tr>
    </thead>

    <tbody>
    <%
        List<CandidateModel> list = (List<CandidateModel>) request.getAttribute("candidateList");

        if (list != null && !list.isEmpty()) {
            for (CandidateModel cm : list) {
    %>
        <tr class="text-center">
            <td><%= cm.getC_id() %></td>
            <td><%= cm.getCname() %></td>
            <td><%= cm.getParty() %></td>

            <td>
                <!-- EDIT button -->
                <form action="EditCandidateServlet" method="post" style="display:inline;">
                    <input type="hidden" name="action" value="edit">
                    <input type="hidden" name="C_id" value="<%= cm.getC_id() %>">
                    <button type="submit" class="btn btn-warning btn-sm">Edit</button>
              </form>

                <!-- DELETE button -->
                <form action="CandidateActionServlet" method="post" style="display:inline;">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" name="C_id" value="<%= cm.getC_id() %>">
                    <button type="submit" class="btn btn-danger btn-sm"
                        onclick="return confirm('Are you sure you want to delete this candidate?');"
                    >Delete</button>
                 </form>
                
            </td>
        </tr>
    <%
            }
        } else {
    %>
        <tr>
            <td colspan="4" class="text-center text-danger fw-bold">No Candidates Found</td>
        </tr>
    <%
        }
    %>
    </tbody>
</table>
</form>

</body>
</html>
