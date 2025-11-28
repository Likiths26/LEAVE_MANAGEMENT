package com.leave.connect;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ReqConnection {

	static String url="jdbc:mysql://localhost:3306/leavemanagement";
	static String un="root";
	static String pws="root";
	static Connection con=null;
	public static Connection requestConnection() throws ClassNotFoundException, SQLException {

		Class.forName("com.mysql.cj.jdbc.Driver");

		con = DriverManager.getConnection(url, un, pws);

		return con;
	}
}
