package com.leave.login;

import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class Loginfo extends HttpServlet {

	Connection con=null;
	PreparedStatement pstmt=null;
	 
	String url = "jdbc:mysql://localhost:3306/leavemanagement";
	String un= "root";
	String pws = "root";
	

	@Override
	public void init() throws ServletException {

//		Class.forName("com.mysql.cj.jdbc.Driver");
//		con=DriverManager.getConnection(url,un,pws);
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");

			con=DriverManager.getConnection(url,un,pws);
			if (con == null) {
	            throw new ServletException("DB connection returned null");
	        }
			System.out.println("driver connected");
			
			
		} catch (ClassNotFoundException e) {
			
			e.printStackTrace();
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {


		String username = req.getParameter("emp_code");
		String pasd = req.getParameter("psd"); 

		resp.setContentType("text/html;charset=UTF-8");
		PrintWriter writer = resp.getWriter();

		String quree = "select * from employee_details where emp_code=? and pasword=?";			
		try
		{
			
			PreparedStatement pstmt = con.prepareStatement(quree); 
			pstmt.setString(1, username);
			pstmt.setString(2, pasd);
			ResultSet res = pstmt.executeQuery();
			if(res.next()) {
				String emp_code=res.getString("emp_code");
				String role=res.getString("role");

				if(role.equalsIgnoreCase("admin")) {
					RequestDispatcher rd = req.getRequestDispatcher("emp_details.jsp");
					rd.include(req, resp);
					

				}else if(role.equalsIgnoreCase("emp")){
					HttpSession session = req.getSession(true);
					session.setAttribute("emp_code", emp_code);
					RequestDispatcher rd = req.getRequestDispatcher("EpNav.jsp");
					rd.include(req, resp);
				}
			}else {
		
				RequestDispatcher rd = req.getRequestDispatcher("errorFile.html");
				rd.forward(req, resp);
				
			}
		}catch (SQLException sqle) {
            // server log
            getServletContext().log("SQL error during login: " + sqle.getMessage(), sqle);

            // client-visible error (for development)
            resp.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            writer.println("<h3 style='color:red'>Database error while processing login.</h3>");
            // show stacktrace in browser for debugging only
            StringWriter sw = new StringWriter();
            sqle.printStackTrace(new PrintWriter(sw));
            writer.println("<pre>" + sw.toString().replaceAll("<", "&lt;") + "</pre>");
            return;
        }
		catch(Exception n) {
			n.printStackTrace();	
		}
	}
}
