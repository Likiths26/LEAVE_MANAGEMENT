<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Dashboard</title>
<style>
    .emp-nav {
        background: #ffffff;
        padding: 15px 30px;
        box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        display: flex;
        gap: 50px;
        align-items: center;
        justify-content: center;
        border-radius: 6px;
        margin-bottom: 24px;
        
    }

    .emp-nav button {
        padding: 10px 16px;
        border: none;
        border-radius: 6px;
        font-weight: 600;
        cursor: pointer;
        color: white;
        font-size: 14px;
        transition: background 0.2s;
    }

    .emp-nav button[value="Apply"] {
        background: #2563eb;
    }

    .emp-nav button[value="Apply"]:hover {
        background: #1e40af;
    }

    .emp-nav button[value="leave_update"] {
        background: #10b981;
    }

    .emp-nav button[value="leave_update"]:hover {
        background: #047857;
    }

    .emp-nav button[value="logout"] {
        background: #ef4444;
    }

    .emp-nav button[value="logout"]:hover {
        background: #b91c1c;
    }
</style>
</head>
<body>
	<%
	String emp = (String) session.getAttribute("emp_code");
	%>

	<div class="emp-nav">
    <form action="employee" method="post" style="display: flex; gap: 10px; margin:0;">
        <button type="submit" name="action" value="Apply">Apply For Leave</button>
        <button type="submit" name="action" value="leave_update">Leave Update</button>
        <button type="submit" name="action" value="logout">LogOut</button>
    </form>
</div>
</body>
</html>