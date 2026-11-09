package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.model.Admin;
import Util.DBConnection;

public class AdminDAO {

	// Find admin using username
	public Admin getAdminByUsername(String username) {

		String sql = "SELECT id, username, password_hash " + "FROM admin_users WHERE username = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, username);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {
					Admin admin = new Admin();

					admin.setId(rs.getInt("id"));
					admin.setUsername(rs.getString("username"));
					admin.setPasswordHash(rs.getString("password_hash"));

					return admin;
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return null;
	}

	// Authenticate admin
	public Admin login(String username, String password) {

		Admin admin = getAdminByUsername(username);

		if (admin != null && Util.PasswordUtil.verifyPassword(password, admin.getPasswordHash())) {

			return admin;
		}

		return null;
	}

	// Check whether admin already exists
	public boolean adminExists(String username) {

		String sql = "SELECT id FROM admin_users WHERE username = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, username);

			try (ResultSet rs = ps.executeQuery()) {
				return rs.next();
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return false;
	}

	// Insert admin account
	public boolean addAdmin(Admin admin) {

		String sql = "INSERT INTO admin_users " + "(username, password_hash) VALUES (?, ?)";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, admin.getUsername());
			ps.setString(2, admin.getPasswordHash());

			return ps.executeUpdate() > 0;

		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}
}
