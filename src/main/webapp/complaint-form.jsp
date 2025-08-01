<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
<title>Ceylon Staff - Complaint Form</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" type="text/css"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css">
<link
	href='https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap'
	rel='stylesheet'>
<link rel="stylesheet" href="css/complaint.css">
<link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css'
	rel='stylesheet'>

<style type="text/css">
/* Blue and white theme */
.body1 {
	background-color: #f2f5f8; /* Light blue */
	color: #333; /* Dark gray */
}

.container1 {
	background-color: #fff; /* White */
	border-radius: 5px;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.1); /* Soft shadow */
	padding: 20px;
	margin: 20px auto;
	max-width: 90%;
}

/* Form container for two columns */
.form-container {
	display: flex;
	justify-content: space-between;
	align-items: center;
	width: 75%;
}

.form-container .form-group {
	width: 48%; /* Adjust as needed */
}

.form-container img {
	max-width: 50%;
	height: auto;
	margin-right: 20px; /* Adjust spacing between image and form */
}

/* Text field styles */

/* Input and Textarea Styles */
.form-group input[type="text"],
.form-group input[type="email"],
.form-group input[type="date"],
.form-group textarea,
.form-group select {
    width: 200%; /* Full width of the form group */
    padding: 10px; /* Padding inside input fields */
    margin-bottom: 10px; /* Space below input fields */
    border: 1px solid #ccc; /* Light gray border */
    border-radius: 5px; /* Rounded corners */
    box-sizing: border-box; /* Include padding in width */
    font-size: 16px; /* Font size for inputs */
}

/* Placeholder styles */
.form-group input::placeholder, .form-group textarea::placeholder {
	color: #999; /* Light gray placeholder text */
}

/* Focus styles */
.form-group input:focus, .form-group textarea:focus {
	outline: none;
	border-color: #5b9bd5; /* Blue border on focus */
}

/* Button styles */
.submit2 {
	background-color: #5b9bd5; /* Blue background color */
	color: #fff; /* White text color */
	padding: 10px 20px;
	border: none;
	border-radius: 5px;
	cursor: pointer;
	font-size: 16px;
}

.submit2:hover {
	background-color: #4a89c1; /* Darker blue on hover */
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
				<li><a href="#">Contactus</a></li>
				<li><a href="#">Product</a></li>
				<li><a href="#">Aboutus</a></li>
			</ul>
		</div>
		<div class="search-container">
			<input type="text" placeholder="Search...">
			<button type="submit">Search</button>
		</div>
		<a href="/complaint/complaint_list" class="btn">Profile</a>
	</header>

	<div class="body1">
		<div class="container1">
			<h2>
				<c:if test="${complaintInfo != null}">
					<span>Edit</span> Complaint Information
				</c:if>
				<c:if test="${complaintInfo == null}">
					<span>Add</span> Complaint Information
				</c:if>
			</h2>
			<div class="form-container">
				<img src="css/image/card.png" alt="Complaints Image">
				<form id="complaintForm"
					action="<c:if test='${complaintInfo != null}'>complaint_update</c:if><c:if test='${complaintInfo == null}'>complaint_insert</c:if>"
					method="post">

					<c:if test="${complaintInfo != null}">
						<input type="hidden" name="id"
							value="<c:out value='${complaintInfo.id}' />" />
					</c:if>
					<div class="form-group">
						<label for="complainant-name">Complainant Name:</label> <input
							type="text" id="complainant-name" name="complainant-name"
							value="<c:out value='${complaintInfo.complainantName}' />"
							placeholder="Enter Your Name" required pattern="[A-Za-z\s]+"
							title="Only letters and spaces are allowed">
					</div>

					<div class="form-group">
						<label for="complainant-email">Complainant Email:</label> <input
							type="email" id="complainant-email" name="complainant-email"
							value="<c:out value='${complaintInfo.complainantEmail}' />"
							placeholder="Enter Your Email Address" required>
					</div>

					<div class="form-group">
						<label for="complaint-details">Complaint Details:</label>
						<textarea id="complaint-details" name="complaint-details"
							placeholder="Enter Complaint Details" required rows="4"
							cols="50"><c:out value='${complaintInfo.complaintDetails}' /></textarea>
					</div>

					<div class="form-group">
						<label for="complaint-category">Complaint Category:</label>
						<select id="complaint-category" name="complaint-category" required>
							<option value="">Select Category</option>
							<option value="Salary Issue"
								<c:if test="${complaintInfo.complaintCategory == 'Salary Issue'}">selected</c:if>>Salary Issue</option>
							
							<option value="Access Rights"
								<c:if test="${complaintInfo.complaintCategory == 'Access Rights'}">selected</c:if>>Access Rights</option>
							<option value="Other"
								<c:if test="${complaintInfo.complaintCategory == 'Other'}">selected</c:if>>Other</option>
						</select>
					</div>

					<div class="form-group">
						<label for="complaint-date">Complaint Date:</label> <input
							type="date" id="complaint-date" name="complaint-date"
							value="<c:out value='${complaintInfo.complaintDate}' />"
							placeholder="YYYY-MM-DD" required>
					</div>

					<div class="form-group">
						<label for="status">Critical level:</label>
						<select id="status" name="status" required>
							<option value="High"
								<c:if test="${complaintInfo.status == 'High'}">selected</c:if>>High</option>
							<option value="Medium"
								<c:if test="${complaintInfo.status == 'Medium'}">selected</c:if>>Medium</option>
							<option value="low"
								<c:if test="${complaintInfo.status == 'In Progress'}">selected</c:if>>low</option>
						</select>
					</div>

					<div id="fillInMessage" style="color: red;"></div>
					<button type="submit" class="submit2">
						<c:if test="${complaintInfo != null}">Update</c:if>
						<c:if test="${complaintInfo == null}">Submit</c:if>
					</button>
				</form>
			</div>
		</div>
	</div>

	<footer class="footer">
		<div class="container">
			<div class="row">
				<div class="footer-col">
					<h4>Ceylon Staff</h4>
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
						<a href="#"><i class="fab fa-facebook-f"></i></a> <a href="#"><i
							class="fab fa-twitter"></i></a> <a href="#"><i
							class="fab fa-instagram"></i></a> <a href="#"><i
							class="fab fa-linkedin-in"></i></a>
					</div>
				</div>
			</div>
		</div>
	</footer>

</body>
</html>
