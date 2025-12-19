<%@ page import="java.sql.*"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<html>
<head>
<title>View Votes</title>
<style>
table {
	border-collapse: collapse;
	width: 50%;
	margin: 20px auto;
}

th, td {
	border: 1px solid #000;
	padding: 10px;
	text-align: center;
}

th {
	background-color: #f2f2f2;
}
</style>
</head>
<body>
	<h2 style="text-align: center;">Vote Results</h2>
	<form action="ViewVotesServlet" method="get">
		<%
    // Database connection parameters
    String url = "jdbc:mysql://localhost:3306/votingdb";
    String user = "root";
    String password = "yourpassword"; // replace with your MySQL password

    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver"); // Load MySQL driver
        conn = DriverManager.getConnection(url, user, password);
        stmt = conn.createStatement();
        rs = stmt.executeQuery("SELECT candidate_name, vote_count FROM votes");

%>

		<table>
			<tr>
				<th>Candidate</th>
				<th>Votes</th>
			</tr>

			<%
        while(rs.next()) {
            String C_id = rs.getString("C_id");
            int votes = rs.getInt("votes");
%>
			<tr>
				<td><%= C_id %></td>
				<td><%= votes %></td>
			</tr>
			<%
        }
%>
		</table>

		<%
    } catch(Exception e) {
        out.println("<p style='color:red;text-align:center;'>Error: " + e.getMessage() + "</p>");
    } finally {
        try { if(rs != null) rs.close(); } catch(Exception e) {}
        try { if(stmt != null) stmt.close(); } catch(Exception e) {}
        try { if(conn != null) conn.close(); } catch(Exception e) {}
    }
%>
	</form>

</body>
</html>
