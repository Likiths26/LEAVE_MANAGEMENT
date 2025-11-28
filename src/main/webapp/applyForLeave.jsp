<%@ page import="com.leave.dataTranscefer.DataTrancefer"%>
<%@ page import="com.leave.access.OperationImp"%>
<%@ page
	import="java.time.LocalDate, java.time.format.DateTimeFormatter, java.time.format.DateTimeParseException"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
        background: #0b1533; /* Dark blue */
        color: #fff;
        
    }

    .container {
        max-width: 480px; /* smaller width */
    margin: 80px auto; /* center it */
    background: rgba(255, 255, 255, 0.07);
    backdrop-filter: blur(10px);
    border-radius: 12px;
    padding: 25px;
    border: 1px solid rgba(255, 255, 255, 0.12);
    box-shadow: 0 8px 30px rgba(0,0,0,0.4);
    }

    h2 {
        text-align: center;
    }

    table {
        width: 100%;
    }

    td {
        padding: 10px;
    }

    input, textarea {
        width: 100%;
        padding: 8px;
        box-sizing: border-box;
        border-radius: 10px;
    }

    .success {
        color: green;
        text-align: center;
        margin-top: 10px;
    }

    .error {
        color: red;
        text-align: center;
        margin-top: 10px;
    }
    button, input[type="submit"] {
    background: red;
    color: white;
    padding: 10px 18px;
    border: none;
    border-radius: 10px;
    cursor: pointer;
    font-size: 15px;
}

button:hover, input[type="submit"]:hover {
    background: #1a242f;
}
    
</style>

</head>
<body>
	<%@ include file="EpNav.jsp"%>
	<%
	String resultMessage = null;
	String resultClass = "";
	OperationImp oi = new OperationImp();

	String empCodeVal = request.getParameter("emp_code") == null ? "" : request.getParameter("emp_code");
	String fromDateVal = request.getParameter("lave_from") == null ? "" : request.getParameter("lave_from");
	String toDateVal = request.getParameter("leave_end") == null ? "" : request.getParameter("leave_end");
	String reasonVal = request.getParameter("reason") == null ? "" : request.getParameter("reason");

	if ("POST".equalsIgnoreCase(request.getMethod())) {
		// server-side validation and processing
		if (empCodeVal.trim().isEmpty()) {
			resultMessage = "Employee code is required.";
			resultClass = "error";
		} else if (fromDateVal.trim().isEmpty()) {
			resultMessage = "From date is required.";
			resultClass = "error";
		} else if (toDateVal.trim().isEmpty()) {
			resultMessage = "To date is required.";
			resultClass = "error";
		} else {
			try {
		LocalDate fromDate = LocalDate.parse(fromDateVal); // input format yyyy-MM-dd
		LocalDate toDate = LocalDate.parse(toDateVal);
		LocalDate today = LocalDate.now();

		if (fromDate.isBefore(today)) {
			resultMessage = "From date cannot be in the past. Choose today or a future date.";
			resultClass = "error";
		} else if (toDate.isBefore(fromDate)) {
			resultMessage = "To date cannot be earlier than From date.";
			resultClass = "error";
		} else {
			DateTimeFormatter outFmt = DateTimeFormatter.ofPattern("dd/MM/yyyy");
			String fromForApply = fromDate.format(outFmt);
			String toForApply = toDate.format(outFmt);

			try {
				DataTrancefer dt = new DataTrancefer(); // adjust constructor/package as needed
				// applyLeave(emp_code, from_date, to_date, leave_type, reason)
				boolean applyResult = oi.applyLeave(empCodeVal, fromForApply, toForApply, reasonVal);

				// Display whatever applyLeave returned. If null/empty, show generic success.
				if (applyResult) {
					resultMessage = "Leave request processed.";
					resultClass = "success";
				} else {
					resultMessage = "Leave application failed.";
					resultClass = "error";
				}
			} catch (Exception ex) {
				resultMessage = "Error while applying leave: " + ex.getMessage();
				resultClass = "error";
			}
		}
			} catch (DateTimeParseException dtpe) {
		resultMessage = "Invalid date format. Use the date picker.";
		resultClass = "error";
			}
		}
	}
	%>
	<div class="container">
		<h2>Leave Application</h2>

		<form action="" method="post">
			<table>

				<tr>
					<td><label>Employee Code</label></td>
					<td><input type="text" name="emp_code" id="emp_code">
				</tr>
				<tr>
					<td><label>leave from</label></td>
					<td><input type="date" name="lave_from" id="leave_from"
						min="<%=java.time.LocalDate.now()%>" required></td>
				</tr>
				<tr>
					<td><label>leave Ending date</label></td>
					<td><input type="date" name="leave_end" id="leave_end"
						min="<%=java.time.LocalDate.now()%>"></td>
				</tr>
				<tr>
					<td><lable>Reason</lable></td>
					<td><textarea name="reason" id="reason" rows="5" cols="50"
							maxlength="300"></textarea></td>
				</tr>
				<tr>
					<td colspan="2" style="text-align:center; "><input type="submit"></td>
				</tr>
			</table>
		</form>

		<%
		if (resultMessage != null) {
		%>
		<div class="<%=resultClass%>"><%=resultMessage%></div>
		<%
		}
		%> 
	</div>
</body>
</html>