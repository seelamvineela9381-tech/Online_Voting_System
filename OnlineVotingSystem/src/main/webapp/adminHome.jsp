<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
.logout-btn {
	padding: 6px 12px;
	background-color: red;
	color: white;
	border: none;
	border-radius: 4px;
	cursor: pointer;
}
</style>
</head>

<body class="container mt-5">

	<div class="d-flex justify-content-between align-items-center mb-4">
		<h2 class="fw-bold">Admin Dashboard</h2>


		<!-- Logout Button -->
		<form action="LogoutServlet" method="get"
			style="float: right; margin: 20px;">
			<button class="logout-btn">Logout</button>
		</form>
	</div>

	<!-- Dashboard Cards -->
	<div class="row text-center">

		<div class="col-md-4 mb-3">
			<div class="card shadow border-primary">
				<div class="card-body">
					<h5 class="card-title fw-bold">Add Candidate</h5>
					<p class="card-text">Add new candidates to the voting system.</p>
					<a href="addCandidate.jsp" class="btn btn-primary">Add</a>
				</div>
			</div>
		</div>

		<div class="col-md-4 mb-3">
			<div class="card shadow border-success">
				<div class="card-body">
					<h5 class="card-title fw-bold">View Candidates</h5>
					<p class="card-text">See all registered candidates and
						update/delete them.</p>
					<a href="ViewCandidatesServlet" class="btn btn-success">View</a>
				</div>
			</div>
		</div>

		<div class="col-md-4 mb-3">
			<div class="card shadow border-warning">
				<div class="card-body">
					<h5 class="card-title fw-bold">View Votes</h5>
					<p class="card-text">Check the current votes for each
						candidate.</p>
					<a href="ViewVotesServlet"
						class="btn btn-warning text-dark fw-bold">View Votes</a>
				</div>
			</div>
		</div>

	</div>

</body>
</html>
