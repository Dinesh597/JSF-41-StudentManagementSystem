
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.model.StudentAccount;

import Util.DBConnection;
import Util.PasswordUtil;

public class StudentLoginDAO {

    // 1. Create student login account
    // Admin provides student ID and initial password
    public boolean createStudentAccount(int studentId, String password) {

        String sql = "UPDATE students SET password_hash = ? "
                   + "WHERE id = ? AND password_hash IS NULL";

        String passwordHash = PasswordUtil.hashPassword(password);

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, passwordHash);
            ps.setInt(2, studentId);

            return ps.executeUpdate() == 1;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 2. Find student account using email
    public StudentAccount getStudentByEmail(String email) {

        String sql = "SELECT id, name, email, password_hash "
                   + "FROM students WHERE email = ? "
                   + "AND password_hash IS NOT NULL LIMIT 1";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    StudentAccount account = new StudentAccount();

                    account.setStudentId(rs.getInt("id"));
                    account.setName(rs.getString("name"));
                    account.setEmail(rs.getString("email"));
                    account.setPasswordHash(rs.getString("password_hash"));

                    return account;
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    // 3. Authenticate student login
    public StudentAccount authenticateStudent(String email, String password) {

        StudentAccount account = getStudentByEmail(email);

        if (account == null || password == null) {
            return null;
        }

        boolean valid = PasswordUtil.verifyPassword(
                password,
                account.getPasswordHash()
        );

        if (valid) {
            return account;
        }

        return null;
    }

    // 4. Check whether student account already exists
    public boolean accountExists(int studentId) {

        String sql = "SELECT id FROM students "
                   + "WHERE id = ? AND password_hash IS NOT NULL";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, studentId);

            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 5. Get student account using student ID
    // Required for change password
    public StudentAccount getStudentById(int studentId) {

        String sql = "SELECT id, name, email, password_hash "
                   + "FROM students WHERE id = ? "
                   + "AND password_hash IS NOT NULL";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, studentId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    StudentAccount account = new StudentAccount();

                    account.setStudentId(rs.getInt("id"));
                    account.setName(rs.getString("name"));
                    account.setEmail(rs.getString("email"));
                    account.setPasswordHash(rs.getString("password_hash"));

                    return account;
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    // 6. Update student password
    // Stores the new password as a secure hash
    public boolean updateStudentPassword(int studentId, String newPassword) {

        String sql = "UPDATE students SET password_hash = ? "
                   + "WHERE id = ? AND password_hash IS NOT NULL";

        String passwordHash = PasswordUtil.hashPassword(newPassword);

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, passwordHash);
            ps.setInt(2, studentId);

            return ps.executeUpdate() == 1;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
