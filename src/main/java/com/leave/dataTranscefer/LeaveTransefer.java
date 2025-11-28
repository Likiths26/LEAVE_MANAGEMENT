package com.leave.dataTranscefer;

public class LeaveTransefer {

	int id =0;
	String from_date=null;
	String to_date=null;
	String reason=null;
	String emp_code="null";
	String status=null;
	
	public void setEmp_code(String emp_code) {
		this.emp_code=emp_code;
	}
	public void setid(int id) {
		this.id=id;
	}
	public void setFrom(String from_date) {
		this.from_date=from_date;
	}
	public void setTo(String to_date) {
		this.to_date=to_date;
	}
	public void setReason(String reason) {
		this.reason=reason;
	}
	public void setStatus(String status) {
		this.status=status;
	}
	public int getId() {
		return id;
	}
	public String getempCode() {
		return emp_code;
	}
	public String getfrom_date() {
		return from_date;
	}
	public String getToDate() {
		return to_date;
	}
	public String getStatus() {
		return status;
	}
	public String getReaso() {
		return reason;
	}
	
	public LeaveTransefer() {
		
	}
	public LeaveTransefer(int id,String emp_code, String from_date,String to_date, String reason) {
		this.id=id;
		this.emp_code=emp_code;
		this.from_date=from_date;
		this.to_date=to_date;
		this.reason=reason;
	}
	public LeaveTransefer(int id,String emp_code,String from_date,String to_date,String reason, String status) {
		this.id=id;
		this.emp_code=emp_code;
		this.from_date=from_date;
		this.to_date=to_date;
		this.reason=reason;
		this.status=status;
	}
	
	@Override
	public String toString() {
		
		return id+" "+emp_code+" "+from_date+" "+to_date+" "+reason+" "+status;
	}
	
}
