package Util;

import com.dao.AdminDAO;
import com.model.Admin;

public class AdminSetup {

	public static void main(String[] args) {

		AdminDAO adminDAO = new AdminDAO();

		String username = "admin";
		String password = "Admin@123";

		// Check whether admin already exists
		if (adminDAO.adminExists(username)) {

			System.out.println("Admin account already exists!");

		} else {

			// Generate secure password hash
			String hashedPassword = PasswordUtil.hashPassword(password);

			// Create admin object
			Admin admin = new Admin(username, hashedPassword);

			// Save admin in database
			boolean result = adminDAO.addAdmin(admin);

			if (result) {
				System.out.println("Admin account created successfully!");
				System.out.println("Username: " + username);
				System.out.println("Password: " + password);
				System.out.println("Please change this password after login.");
			} else {
				System.out.println("Failed to create admin account!");
			}
		}
	}
}
