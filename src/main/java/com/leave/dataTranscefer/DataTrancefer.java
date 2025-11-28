package com.leave.dataTranscefer;

public class DataTrancefer {

	int id=0;
	String emp_code="null";
	String name="null";
	String email="null";
	String pasword ="null";
	String role="null";
	
	
	public void setId(int id) {
		this.id=id;
	}
	public void setName(String name) {
		this.name=name;
	}
	public void setEmail(String email) {
		this.email=email;
	}
	public void setPasword(String pasword) {
		this.pasword=pasword;
	}
	public void role(String role) {
		this.role=role;
	}
	public void setEmpcode(String emp_code) {
		this.emp_code=emp_code;
	}
	public String getEmpCode() {
		return emp_code;
	}

	public int getId() {
		
		return id;
	}
	public String getName() {
		return name;
	}
	public String getEmail() {
		return email;
	}
	public String getPasword() {
		return pasword;
	}
	public String getRole() {
		return role;
	}
	public DataTrancefer() {
		
	}
	
	public DataTrancefer(int id,String emp_code, String name, String email, String pasword, String role) {
		this.id=id;
		this.emp_code=emp_code;
		this.name=name;
		this.email=email;
		this.pasword=pasword;
		this.role=role;
	}
	
	public DataTrancefer(int id,String emp_code, String name, String email, String role) {
		this.id=id;
		this.emp_code=emp_code;
		this.name=name;
		this.email=email;
		this.role=role;
	}
	@Override
	public String toString() {
		return id+" "+emp_code+" "+name+" "+email+" "+pasword+" "+role;
	}
}
