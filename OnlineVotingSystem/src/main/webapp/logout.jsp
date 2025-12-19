<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home Page</title>
</head>
<body>

<!-- Logout Button -->
<form action="LogoutServlet" method="get" style="float:right; margin:20px;">
    <button type="submit" style="padding:5px 10px; background:red; color:white; border:none; border-radius:3px;">
        Logout
    </button>
</form>

<h2>Welcome, <%= session.getAttribute("voter") != null ? ((com.voting.model.UserModel)session.getAttribute("voter")).getUname() : "Admin" %>!</h2>

</body>
</html>
