package com.leave.admin;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class Approvals extends HttpServlet {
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
		
		String input = req.getParameter("action");
		
		 if (input == null) {
		        resp.sendRedirect("errorFile.html");
		        return;
		    }

		    switch (input) {
		        case "Approval":
		            resp.sendRedirect("apprej.jsp");
		            break;
		            
		        case "emp_details":
		            req.getRequestDispatcher("emp_details.jsp").forward(req, resp);
		            break;
		            
		        case "new_emp":
		            req.getRequestDispatcher("AddNewEmp.jsp").forward(req, resp);
		            break;
		            
		        case "logout":
		            req.getRequestDispatcher("Loginifo.html").forward(req, resp);
		            break;
		            
		        default:
		            resp.sendRedirect("errorFile.html");
		            break;
		    }
	}
}
