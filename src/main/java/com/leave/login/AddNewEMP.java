package com.leave.login;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.leave.access.OperationImp;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


public class AddNewEMP extends HttpServlet{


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

		resp.setContentType("text/html");
    	PrintWriter writer = resp.getWriter();
		req.setCharacterEncoding("UTF-8");
		String id=req.getParameter("id");
	    String empCode = req.getParameter("emp_code");
	    String name = req.getParameter("name");
	    String email = req.getParameter("email");
	    String pass = req.getParameter("Pass");
	    String desig = req.getParameter("desig");
	    int id2 = Integer.parseInt(id);
	    
	    OperationImp op = new OperationImp();
	    int operation=op.insertEmp(id2,empCode, name, email, pass, desig);
	    
	    if(operation>0) {
	    	resp.sendRedirect("AddNewEmp.jsp?status=success");
	    }else {
	    	resp.sendRedirect("AddNewEmp.jsp?status=error");
	    }
	}

}
