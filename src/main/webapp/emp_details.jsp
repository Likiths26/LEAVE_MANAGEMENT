<%@ page
	import="com.leave.access.*, com.leave.dataTranscefer.*, java.util.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employees Details</title>

<meta name="viewport" content="width=device-width, initial-scale=1">
<style>
  /* ensure page fills viewport and background cannot be overridden */
  html, body {
    height: 100%;
    margin: 0;
    padding: 0;
    font-family: Arial, sans-serif;
  }

  body {
    background: linear-gradient(180deg,#061740 0%, #03102a 100%) !important;
    color: #e6eef8;
    -webkit-font-smoothing: antialiased;
    -moz-osx-font-smoothing: grayscale;
    --nav-h: 72px; 
    padding-top: var(--nav-h);
    min-height: 100vh;
    box-sizing: border-box;
  }

  /* center and constrain the content card */
  .container {
    max-width: 760px;         
    margin: 40px auto;       
    background: rgba(255,255,255,0.03);   
    backdrop-filter: blur(6px);           
    -webkit-backdrop-filter: blur(6px);
    padding: 22px;
    border-radius: 10px;
    border: 1px solid rgba(255,255,255,0.04);
    box-shadow: 0 10px 30px rgba(2,6,23,0.6);
    color: #e6eef8;           /* text in card */
  }

  .page-title {
    margin: 0 0 16px 0;
    font-size: 22px;
    font-weight: 700;
    color: #edf2ff;
    text-align: center;
  }

  .no-data {
    padding: 16px;
    background: rgba(255,255,255,0.04);
    color: #ffdca3;
    border-radius: 6px;
    border: 1px solid rgba(255,255,255,0.02);
    text-align: center;
  }

  .table-wrap {
    overflow-x: auto;
    margin-top: 12px;
  }

  .table {
    width: 100%;
    border-collapse: collapse;
    min-width: 640px;
    color: #e6eef8;
  }

  .table th {
    background: rgba(255,255,255,0.03);
    padding: 12px;
    text-align: left;
    font-weight: 700;
    border-bottom: 1px solid rgba(255,255,255,0.04);
    color: #cfe3ff;
  }

  .table td {
    padding: 12px;
    border-bottom: 1px solid rgba(255,255,255,0.02);
    color: #dbeafe;
  }

  .table tr:hover td {
    background: rgba(255,255,255,0.02);
  }

  /* responsive: reduce margins on small screens */
  @media (max-width: 720px) {
    .container {
      margin: 16px;
      padding: 16px;
      max-width: calc(100% - 32px);
    }
    body { padding-top: calc(var(--nav-h) * 0.9); }
  }
</style>

</head>
<body>

<%@ include file="adminnav.html" %>

<div class="container">

    <h2 class="page-title">Employees Details</h2>

    <%
        OperationImp oi = new OperationImp();
        List<DataTrancefer> emp1 = oi.getEmpList();
    %>

    <% if (emp1 == null || emp1.isEmpty()) { %>

        <div class="no-data">No data found</div>

    <% } else { %>

    <div class="table-wrap">
        <table class="table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Emp Code</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Role</th>
                </tr>
            </thead>

            <tbody>
                <% for (DataTrancefer i : emp1) {
                        int id = i.getId();
                        String emp_code = i.getEmpCode();
                        String name = i.getName();
                        String email = i.getEmail();
                        String role = i.getRole();
                %>
                <tr>
                    <td><%= id %></td>
                    <td><%= emp_code %></td>
                    <td><%= name %></td>
                    <td><%= email %></td>
                    <td><%= role %></td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>

    <% } %>

</div>

</body>
</html>
