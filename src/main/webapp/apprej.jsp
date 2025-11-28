<%@ page
	import="com.leave.access.*, com.leave.dataTranscefer.*, java.util.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee details</title>

<!-- link to the stylesheet (JSP-safe context path) -->
<meta name="viewport" content="width=device-width,initial-scale=1">

<style>
	/* admin-leave.css
   Styling for admin leave listing page.
   Save to: src/main/webapp/static/css/admin-leave.css
*/

:root{
  --bg: #f6f8fb;
  --card: #ffffff;
  --muted: #556074;
  --accent: #2563eb;
  --danger: #ef4444;
  --success: #10b981;
  --radius: 10px;
  --shadow: 0 8px 24px rgba(15,23,42,0.06);
  --gap: 14px;
  --max-width: 1100px;
  font-family: Inter, system-ui, -apple-system, "Segoe UI", Roboto, Arial, sans-serif;
}

*{box-sizing:border-box}
html,body{height:100%}
body{
  margin:0;
  background: #061740 !important;
  color:#0f172a;
  -webkit-font-smoothing:antialiased;
  -moz-osx-font-smoothing:grayscale;
  padding:24px;
}

/* layout */
.container{
  max-width: var(--max-width);
  margin: 0 auto;
  padding: 0 16px;
}

/* page header */
.page-header{
  display:flex;
  align-items:center;
  justify-content:space-between;
  gap:12px;
  margin-bottom:18px;
}
.page-title{
  margin:0;
  font-size:20px;
  font-weight:700;
  color:#EDEDED;
}
.page-sub{
  font-size:13px;
  color:var(--muted);
  margin-top:4px;
}

/* card */
.card{
  background:var(--card);
  border-radius:var(--radius);
  padding:18px;
  box-shadow:var(--shadow);
  border: 1px solid #eef2f8;
}

/* responsive table wrapper */
.table-wrap{
  overflow:auto;
  margin-top:12px;
  border-radius:8px;
  background:linear-gradient(180deg, rgba(255,255,255,0.9), var(--card));
  padding:8px;
}

/* table styles */
.table{
  width:100%;
  border-collapse:collapse;
  min-width:760px;
}
.table th, .table td{
  text-align:left;
  padding:12px 14px;
  border-bottom:1px solid #f1f5f9;
  font-size:14px;
  vertical-align:middle;
}
.table th{
  font-weight:600;
  color:var(--muted);
  background:transparent;
}
.table tr:hover td{ background: rgba(37,99,235,0.03); }

/* small controls in table */
.row-form{
  display:flex;
  gap:8px;
  align-items:center;
}
.select{
  padding:8px 10px;
  border-radius:8px;
  border:1px solid #e6e9ef;
  background:white;
  font-size:14px;
}
.btn{
  padding:8px 12px;
  border-radius:8px;
  border:0;
  font-weight:600;
  cursor:pointer;
  font-size:14px;
}
.btn.primary{
  background:var(--accent);
  color:white;
  box-shadow: 0 8px 18px rgba(37,99,235,0.06);
}
.btn.ghost{
  background:transparent;
  border:1px solid rgba(15,23,42,0.06);
  color:var(--muted);
}

/* mobile adjustments */
@media (max-width:900px){
  .page-header{ flex-direction:column; align-items:flex-start; gap:6px; }
  .table{ min-width:640px; }
}

/* utility */
.small-muted{ font-size:13px; color:var(--muted); }
.no-data{ padding:20px; text-align:center; color:var(--muted); }

/* form inside table - keep compact */
.form-inline { margin:0; }
.form-inline select.form-inline-select { min-width:120px; }
	
</style>
</head>
<body>
<%@ include file="adminnav.html" %>

<div class="container">
  <div class="page-header">
    <div>
      <h2 class="page-title">Leave Requests</h2>
      
    </div>
  </div>

  <div class="card">
    <%
    // handle form submission (POST)
    String empCode = request.getParameter("emp_code");
    String status  = request.getParameter("status");
    String leaveFrom = request.getParameter("");

    OperationImp oi = new OperationImp(); // make sure it has a no-arg ctor
    if (empCode != null && status != null) {
        LeaveTransefer lt = new LeaveTransefer();
        lt.setEmp_code(empCode);
        lt.setStatus(status);
        // call your update method
        int result = oi.updateLeave(lt);
        out.println("<p>Update result for emp " + empCode + ": " + result + "</p>");
    }

    // fetch fresh list to display
    ArrayList<LeaveTransefer> listlt = oi.getLeave();
    %>

    <% if (listlt == null || listlt.isEmpty()) { %>
      <div class="no-data">No Request Found</div>
    <% } else { %>

      <div class="table-wrap">
        <table class="table" aria-describedby="leave-list">
          <thead>
            <tr>
              <th>Emp Code</th>
              <th>From</th>
              <th>To</th>
              <th>Reason</th>
              <th>Action</th>
            </tr>
          </thead>
          <tbody>
          <% for (LeaveTransefer lt : listlt) {
               // adapt getters to your class fields
               String code = lt.getempCode();
               String from = lt.getfrom_date();
               String to = lt.getToDate();
               String reason = lt.getReaso();
          %>
            <tr>
              <td><%= code %></td>
              <td><%= from %></td>
              <td><%= to %></td>
              <td><%= reason %></td>
              <td>
                <!-- small form per row (kept server-side action same) -->
                <form class="form-inline" method="post" action="<%= request.getRequestURI() %>">
                  <div class="row-form">
                    <input type="hidden" name="emp_code" value="<%=code %>" />
                    <select name="status" class="select form-inline-select" required>
                      <option value="">-- choose --</option>
                      <option value="APPROVED">APPROVE</option>
                      <option value="REJECTED">REJECT</option>
                    </select>
                    <button type="submit" class="btn primary" onclick="return confirmAction(event)">Submit</button>
                  </div>
                </form>
              </td>
            </tr>
          <% } %>
          </tbody>
        </table>
      </div>

    <% } %>

  </div> <!-- card -->
</div> <!-- container -->

<script>
  // optional: confirm user action to avoid accidental approvals/rejections
  function confirmAction(e){
    // keep default if user confirms
    return confirm('Are you sure you want to apply this action?');
  }
</script>

</body>
</html>
