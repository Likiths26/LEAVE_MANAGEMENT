package com.leave.access;

import java.util.List;

import com.leave.dataTranscefer.DataTrancefer;
import com.leave.dataTranscefer.LeaveTransefer;

public interface OperationInter {

	public List getEmpList();
	public List getLeave();
	public List getUpdate(String empCode);
	public boolean applyLeave(String emp_code,String from_date,String to_date,String reason);
	public int insertEmp(int id,String emp_code, String name,String email,String pasword, String role);
	public DataTrancefer getemp(String emp_code);
	public boolean deleteEmp(String emp_code);
	public int updateLeave(LeaveTransefer d);
	public String logCheck(String empCode, String pws);
	

}
