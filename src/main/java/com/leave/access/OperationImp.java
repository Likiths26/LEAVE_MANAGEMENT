package com.leave.access;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.leave.connect.ReqConnection;
import com.leave.dataTranscefer.DataTrancefer;
import com.leave.dataTranscefer.LeaveTransefer;

public class OperationImp implements OperationInter{

	DataTrancefer dt;
	Connection con;
	String type;
	@Override
	public List getEmpList() {
		
		
		ArrayList<DataTrancefer> arlist = null;
		try {
			con=ReqConnection.requestConnection();
			
			Statement stmt=con.createStatement();
			
			String quree1="select * from employee_details";
			ResultSet res = stmt.executeQuery(quree1);
			
			arlist=new ArrayList<DataTrancefer>();
			
			while(res.next()) {
				int id=res.getInt(1);
				String name=res.getString(3);
				String emp_code=res.getString(2);
				String email=res.getString(4);
				String role=res.getString(6);
				
				dt = new DataTrancefer(id,emp_code,name,email,role);
				
				arlist.add(dt);
				
			}
		} catch (Exception e) {

		}
		return arlist;
	}

	@Override
	public ArrayList getLeave() {
		ArrayList<LeaveTransefer> arlist=null;
		LeaveTransefer lt = null;
		try {
			con=ReqConnection.requestConnection();
			
			String quree="select * from leave_request where `status`='PENDING'";
			
			Statement stmt = con.createStatement();
			ResultSet res = stmt.executeQuery(quree);
			
			arlist=new ArrayList<LeaveTransefer>();
			int b =0;
			while(res.next()) {
				b++;
				int id=res.getInt(1);
				String emp_code=res.getString(2);
				String from_date=res.getString(3);
				String to_date=res.getString(4);
				String reason=res.getString(5);
				String status1=res.getString(6);
				
				lt=new LeaveTransefer(id, emp_code, from_date, to_date, reason,status1);
				arlist.add(lt);
			}
			System.out.println(b);
			
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		
		return arlist;
	}

	@Override
	public boolean applyLeave(String emp_code, String from_date, String to_date, String reason) {
		
		boolean done=false;
		try {
			con=ReqConnection.requestConnection();
			
			String qureel="insert into leave_request(emp_code,from_date, to_date,reason) values(?,?,?,?)";
			PreparedStatement pstmt = con.prepareStatement(qureel);
			
			pstmt.setString(1, emp_code);
			pstmt.setString(2, from_date);
			pstmt.setString(3, to_date);
			pstmt.setString(4, reason);
			
			done=pstmt.execute();
			
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		if(done==true) 
		{
			return false;
		}
		return true;
	}

	@Override
	public int insertEmp( int id,String emp_code, String name, String email, String pasword, String role) {
		
		int b = 0;
		try {
			con=ReqConnection.requestConnection();
			
			String quree = "insert into employee_details(id,emp_code,name,email,pasword,role) values(?,?,?,?,?,?)";
			PreparedStatement pstmt = con.prepareStatement(quree);
			pstmt.setInt(1,id);
			pstmt.setString(2, emp_code);
			pstmt.setString(3, name);
			pstmt.setString(4, email);
			pstmt.setString(5, pasword);
			pstmt.setString(6, role);
			
			 b = pstmt.executeUpdate();
			
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		return b;
	}


	@Override
	public DataTrancefer getemp(String emp_code) {
		
		try {
			con=ReqConnection.requestConnection();
			String quree = "select * from employee_details where emp_code=?";
			PreparedStatement pstmt=con.prepareStatement(quree);
			pstmt.setString(1, emp_code);
			
			ResultSet res = pstmt.executeQuery();
			if(res.next()) {
				dt=new DataTrancefer(res.getInt(1),res.getString(2),res.getString(3),res.getString(4),res.getString(6));
			}else {
				System.out.println("No employees found");
			}
		
			
			
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return dt;
	}

	@Override
	public boolean deleteEmp(String emp_code) {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public int updateLeave(LeaveTransefer d) {
		int b=0;
		try {
			con=ReqConnection.requestConnection();
			
			String quree = "update leave_request set `status`=? where `emp_code`=? AND `status`= 'PENDING'";
			PreparedStatement pstmt = con.prepareStatement(quree);
			String status = d.getStatus();
			String code=d.getempCode();
			pstmt.setString(1,status);
			pstmt.setString(2, code);
			
			b=pstmt.executeUpdate();
			
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return b;
	}

	@Override
	public String logCheck(String empCode, String pws) {
		 
		try {
			con=ReqConnection.requestConnection();
			
			String quree="select *from employee_details where emp_code=?";
			PreparedStatement pstmt = con.prepareStatement(quree);
			pstmt.setString(1,empCode);
			 ResultSet res = pstmt.executeQuery();
			 
			 if(res.next()) {
				 if(res.getString(6).equals("Admin")) {
					 type="Admin";
				 }else if(res.getString(6).equals("Emp")) {
					 type="Emp";
				 }
			 }else {
				 return  "enter the valid details";
			 }
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return type;
	}
	

	@Override
	public ArrayList getUpdate(String empCode) {
		
		ArrayList<LeaveTransefer> arlist=null;
		LeaveTransefer lt2 = new LeaveTransefer();
		try {
			con=ReqConnection.requestConnection();
			
			String quree="select * from leave_request where emp_code= ?";
			
			PreparedStatement pstmt= con.prepareStatement(quree);
			pstmt.setString(1, empCode);
			
			ResultSet res = pstmt.executeQuery();
			
			arlist=new ArrayList<LeaveTransefer>();
			while(res.next()) {
				int id=res.getInt(1);
				String emp_code=res.getString(2);
				String from_date=res.getString(3);
				String to_date=res.getString(4);
				String reason=res.getString(5);
				String status1=res.getString(6);
				
				lt2=new LeaveTransefer(id, emp_code, from_date, to_date, reason,status1);
				arlist.add(lt2);
			}
			
			
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		
		return arlist;
	
	}
	
}
