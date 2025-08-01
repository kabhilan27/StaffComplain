<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">
<head>
<title>Ceylon Staff - Complaint Details</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" type="text/css"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css">
<link rel="stylesheet" href="css/update.css">
<link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css'
	rel='stylesheet'>

<style type="text/css">
/* Table styles */
table {
    width: 75%;
    border-collapse: collapse;
    border-spacing: 0;
    margin: 10px auto; /* This centers the table horizontally */
    margin-bottom: 200px;
}

th, td {
	padding: 10px;
	text-align: left;
	border-bottom: 1px solid #ddd; /* Light gray border */
}

th {
	background-color: #F7B5CA; /* Blue background color for header */
	color: #fff; /* White text color for header */
}

/* Table row hover effect */
tbody tr:hover {
	background-color: #f2f2f2; /* Light gray background color on hover */
}

/* Actions column styles */
.actions {
	text-align: center;
}

.actions a {
	display: inline-block;
	color: #5b9bd5; /* Blue color for action icons */
	margin: 0 5px;
	transition: color 0.3s ease; /* Smooth transition for color change */
}

.actions a:hover {
	color: #4a89c1; /* Darker blue color on hover */
}

/* Animation for table appearance */
@keyframes fadeIn {
	from { opacity: 0; }
	to { opacity: 1; }
}

table {
	animation: fadeIn 0.5s ease; /* Fade-in animation for table */
}
</style>
</head>
<body>
	<header class="header">
		<div class="logo">
			<h1>
				Ceylon <span>Staff</span>
			</h1>
		</div>
		<div class="nav-links">
			<ul>
				<li><a href="#">HOME</a></li>
				<li><a href="#">Contact Us</a></li>
				<li><a href="#">Product</a></li>
				<li><a href="#">About Us</a></li>
			</ul>
		</div>
		<div class="search-container">
			<input type="text" placeholder="Search...">
			<button type="submit">Search</button>
		</div>
		<a href="#" class="btn">Profile</a>
	</header>

	<span>
		<h2>Complaint Details</h2>
		<a href="<%=request.getContextPath()%>/complaint_new">
			<button style="margin-left: 210px; background-color: #F7B5CA; color: white; padding: 5px; font-size: 30px; border-radius: 5px; cursor: pointer;">
				Add new
			</button>
		</a>
	</span>

	<table>
		<thead>
			<tr>
				<th>ID</th>
				<th>Complainant Name</th>
				<th>Email Address</th>
				<th>Complaint Details</th>
				<th>Category</th>
				<th>Date</th>
				<th>Status</th>
				<th>Actions</th>
			</tr>
		</thead>
		<tbody>
			<c:forEach items="${listComplaints}" var="complaint">
				<tr>
					<td>${complaint.id}</td>
					<td>${complaint.complainantName}</td>
					<td>${complaint.complainantEmail}</td>
					<td>${complaint.complaintDetails}</td>
					<td>${complaint.complaintCategory}</td>
					<td>${complaint.complaintDate}</td>
					<td>${complaint.status}</td>
					<td class="actions">
						<a href="complaint_edit?id=${complaint.id}">
							<i class="fas fa-pen"></i>
						</a>
						<a href="complaint_delete?id=${complaint.id}">
							<i class="fas fa-trash"></i>
						</a>
					</td>
				</tr>
			</c:forEach>
		</tbody>
	</table>

	<footer class="footer">
		<div class="container">
			<div class="row">
				<div class="footer-col">
					<h4>Company</h4>
					<ul>
						<li><a href="#">About us</a></li>
						<li><a href="#">Contact us</a></li>
						<li><a href="#">Privacy Policy</a></li>
					</ul>
				</div>
				<div class="footer-col">
					<h4>Get Help</h4>
					<ul>
						<li><a href="#">FAQ</a></li>
						<li><a href="#">Contact Support</a></li>
						<li><a href="#">Help Center</a></li>
					</ul>
				</div>
				<div class="footer-col">
					<h4>Get The Apps</h4>
					<ul>
						<li><a href="#">iOS</a></li>
						<li><a href="#">Android</a></li>
						<li><a href="#">Roku</a></li>
						<li><a href="#">Windows</a></li>
					</ul>
				</div>
				<div class="footer-col">
					<h4>Follow Us</h4>
					<div class="social-links">
						<a href="#"><i class="fab fa-facebook-f"></i></a> 
						<a href="#"><i class="fab fa-twitter"></i></a> 
						<a href="#"><i class="fab fa-instagram"></i></a> 
						<a href="#"><i class="fab fa-linkedin-in"></i></a>
					</div>
				</div>
			</div>
		</div>
	</footer>

</body>
</html>
