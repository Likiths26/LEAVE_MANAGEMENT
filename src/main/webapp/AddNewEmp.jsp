<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>

   body {
       background: #061740 !important;
       margin: 0 !important;
       padding: 0 !important;
       color: #000;
   }

   .form-card, 
   .form-card * {
       color: #000 !important;
   }
/* Space from navbar */
.main-content {
	margin-top: 24px;
}

/* Form card styling */
.form-card {
    background: rgba(255, 255, 255, 0.15); /* transparent white */
    backdrop-filter: blur(10px); 
    -webkit-backdrop-filter: blur(10px);
    padding: 20px;
    border-radius: 10px;
    border: 1px solid rgba(255, 255, 255, 0.2);
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.2);
    max-width: 500px;
    margin: 0 auto;
}

/* Table inside form */
.form-card table {
	width: 100%;
	border-collapse: collapse;
}

.form-card td {
	padding: 10px 8px;
	vertical-align: middle;
}

.form-card input[type="text"], .form-card input[type="email"],
	.form-card input[type="password"] {
	width: 100%;
    padding: 10px 12px;
    border: 1px solid rgba(255, 255, 255, 0.25);
    border-radius: 6px;

    background: rgba(6, 23, 64, 0.6); /* dark blue transparent */
    color: #fff; /* white text */

    font-size: 15px;
    outline: none;
}

.form-card input[type="text"]:focus,
.form-card input[type="email"]:focus,
.form-card input[type="password"]:focus {
    border-color: rgba(255, 255, 255, 0.6);
    background: rgba(6, 23, 64, 0.75);
}

/* Submit button */
.form-card input[type="submit"].btn.primary {
	background: #2563eb;
	color: white;
	border: none;
	border-radius: 6px;
	padding: 10px 16px;
	cursor: pointer;
	font-weight: 600;
}

.form-card input[type="submit"].btn.primary:hover {
	background: #1e40af;
}

h2 {
	text-align: center;
	margin-bottom: 20px;
}

.update-message {
	padding: 12px;
	background: #d1fae5; /* green for success */
	color: #065f46;
	border-radius: 6px;
	margin-bottom: 15px;
	text-align: center;
	font-weight: 600;
}
</style>
</head>
<body>

	<%@ include file="adminnav.html" %>

	<% String msg = request.getParameter("status"); %>

	<!-- <div class="main-content">
    <h2 class="page-title">Enter the new Employee details</h2>
 -->

	<div class="main-content">

		<form action="Add" method="post" class="form-card">
			<h2 class="page-title">Enter the new Employee details</h2>

			<% if(msg != null) { %>
			<div class="update-message">
				<% if(msg.equals("success")) { %>
				Employee added successfully.
				<% } else { %>
				Error: Could not add employee.
				<% } %>
			</div>
			<% } %>

			<table>
				<tr>
					<td><label>ID</label></td>
					<td><input type="text" name="id"></td>
				</tr>
				<tr>
					<td><label>Employee Code</label></td>
					<td><input type="text" name="emp_code"></td>
				</tr>
				<tr>
					<td><label>Name</label></td>
					<td><input type="text" name="name"></td>
				</tr>
				<tr>
					<td><label>Email ID</label></td>
					<td><input type="email" name="email"></td>
				</tr>
				<tr>
					<td><label>Password</label></td>
					<td><input type="password" name="Pass"></td>
				</tr>
				<tr>
					<td><label>Designation</label></td>
					<td><input type="text" name="desig"></td>
				</tr>
				<tr>
					<td colspan="2"><input type="submit" class="btn primary"></td>
				</tr>
			</table>
		</form>

		<div id="message"></div>
		<form id="addForm">
			<!-- fields -->
		</form>

	</div>
</body>
</html>