<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="com.leave.dataTranscefer.DataTrancefer"%>
<%@ page import="com.leave.access.OperationImp"%>
<%@ page import="com.leave.dataTranscefer.LeaveTransefer"%>
<%@ page import="java.util.ListIterator"%>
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
        max-width: 800px;
        margin: 80px auto;
        padding: 20px;
    }

    .card {
        background: rgba(255, 255, 255, 0.07); /* Transparent white */
        backdrop-filter: blur(10px);
        border-radius: 12px;
        padding: 25px;
        border: 1px solid rgba(255, 255, 255, 0.12);
        box-shadow: 0 8px 30px rgba(0,0,0,0.4);
    }

    h2 {
        margin-top: 0;
        text-align: center;
        padding-bottom: 10px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 15px;
    }

    table th, table td {
        padding: 12px 15px;
        text-align: left;
        border-bottom: 1px solid rgba(255, 255, 255, 0.15);
    }

    table tr:hover {
        background: rgba(255, 255, 255, 0.08);
    }

    table th {
        font-weight: bold;
        background: rgba(255, 255, 255, 0.10);
    }
</style>

</head>
<body>
	<%@ include file="EpNav.jsp" %>
	<%
	OperationImp oi = new OperationImp();
	LeaveTransefer lt = new LeaveTransefer();
	String empCode = (String) session.getAttribute("emp_code");	
	ArrayList<LeaveTransefer> Listlt = oi.getUpdate(empCode);

	if (Listlt != null && !Listlt.isEmpty()) {
		ListIterator<LeaveTransefer> cursor = Listlt.listIterator(Listlt.size());
		if (cursor.hasPrevious()) {
			LeaveTransefer result = cursor.previous();
	%>
	<div class="container">
    <div class="card">
        <h2>Leave Update</h2>

        <table>
            <tr>
                <th>Employee Code</th>
                <th>From Date</th>
                <th>To Date</th>
                <th>Reason</th>
                <th>Status</th>
            </tr>
            <tr>
                <td><%=result.getempCode()%></td>
                <td><%=result.getfrom_date()%></td>
                <td><%=result.getToDate()%></td>
                <td><%=result.getReaso()%></td>
                <td><%=result.getStatus()%></td>
            </tr>
        </table>
    </div>
</div>

	<%
	} else {
	out.println("No previous element available.");
	}
	} else {
	out.println("No records found for emp_code: " + empCode);
	}
	%>
</body>
</html>