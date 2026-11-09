package Util;

import java.sql.Connection;

public class DBTest {

	public static void main(String[] args) {

		try (Connection con = DBConnection.getConnection()) {

			if (con != null && !con.isClosed()) {
				System.out.println("================================");
				System.out.println("DATABASE CONNECTION SUCCESSFUL");
				System.out.println("Student Management System");
				System.out.println("Database: student_db");
				System.out.println("================================");
			}

		} catch (Exception e) {
			System.out.println("DATABASE CONNECTION FAILED!");
			e.printStackTrace();
		}
	}
}
