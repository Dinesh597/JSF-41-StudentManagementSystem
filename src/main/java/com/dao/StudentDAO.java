package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.model.Student;
import Util.DBConnection;

public class StudentDAO {

	// 1. Add Student
	public boolean addStudent(Student student) {
		String sql = "INSERT INTO students " + "(name, email, phone, gender, course, address) "
				+ "VALUES (?, ?, ?, ?, ?, ?)";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, student.getName());
			ps.setString(2, student.getEmail());
			ps.setString(3, student.getPhone());
			ps.setString(4, student.getGender());
			ps.setString(5, student.getCourse());
			ps.setString(6, student.getAddress());

			return ps.executeUpdate() > 0;

		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}

	// 2. Get All Students
	public List<Student> getAllStudents() {
		List<Student> students = new ArrayList<>();

		String sql = "SELECT * FROM students ORDER BY id DESC";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {
				Student student = new Student(rs.getInt("id"), rs.getString("name"), rs.getString("email"),
						rs.getString("phone"), rs.getString("gender"), rs.getString("course"), rs.getString("address"));

				students.add(student);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return students;
	}

	// 3. Get Student By ID
	public Student getStudentById(int id) {
		String sql = "SELECT * FROM students WHERE id = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, id);

			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					return new Student(rs.getInt("id"), rs.getString("name"), rs.getString("email"),
							rs.getString("phone"), rs.getString("gender"), rs.getString("course"),
							rs.getString("address"));
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return null;
	}

	// 4. Update Student
	public boolean updateStudent(Student student) {
		String sql = "UPDATE students SET name=?, email=?, phone=?, " + "gender=?, course=?, address=? WHERE id=?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, student.getName());
			ps.setString(2, student.getEmail());
			ps.setString(3, student.getPhone());
			ps.setString(4, student.getGender());
			ps.setString(5, student.getCourse());
			ps.setString(6, student.getAddress());
			ps.setInt(7, student.getId());

			return ps.executeUpdate() > 0;

		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}

	// 5. Delete Student
	public boolean deleteStudent(int id) {
		String sql = "DELETE FROM students WHERE id = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, id);

			return ps.executeUpdate() > 0;

		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}

	// 6. Search Students
	public List<Student> searchStudents(String keyword) {
		List<Student> students = new ArrayList<>();

		String sql = "SELECT * FROM students " + "WHERE name LIKE ? OR email LIKE ? "
				+ "OR course LIKE ? ORDER BY id DESC";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			String search = "%" + keyword + "%";

			ps.setString(1, search);
			ps.setString(2, search);
			ps.setString(3, search);

			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					Student student = new Student(rs.getInt("id"), rs.getString("name"), rs.getString("email"),
							rs.getString("phone"), rs.getString("gender"), rs.getString("course"),
							rs.getString("address"));

					students.add(student);
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return students;
	}

	// Get Total Number of Students
	public int getTotalStudents() {

		String sql = "SELECT COUNT(*) FROM students";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			if (rs.next()) {
				return rs.getInt(1);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return 0;
	}

	// Get Total Number of Courses
	public int getTotalCourses() {

		String sql = "SELECT COUNT(DISTINCT course) FROM students " + "WHERE course IS NOT NULL AND TRIM(course) <> ''";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			if (rs.next()) {
				return rs.getInt(1);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return 0;
	}

	// Get total number of student records
	public int getTotalStudentCount() {

		String sql = "SELECT COUNT(*) FROM students";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			if (rs.next()) {
				return rs.getInt(1);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return 0;
	}

	// Get students for a particular page
	public List<Student> getStudentsByPage(int offset, int limit) {

		List<Student> students = new ArrayList<>();

		String sql = "SELECT * FROM students ORDER BY id DESC LIMIT ?, ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, offset);
			ps.setInt(2, limit);

			try (ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					Student student = new Student(rs.getInt("id"), rs.getString("name"), rs.getString("email"),
							rs.getString("phone"), rs.getString("gender"), rs.getString("course"),
							rs.getString("address"));

					students.add(student);
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return students;
	}

	// Search students with pagination
	public List<Student> searchStudentsByPage(String keyword, int offset, int limit) {

		List<Student> students = new ArrayList<>();

		String sql = "SELECT * FROM students " + "WHERE name LIKE ? OR email LIKE ? OR course LIKE ? "
				+ "ORDER BY id DESC LIMIT ?, ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			String searchValue = "%" + keyword + "%";

			ps.setString(1, searchValue);
			ps.setString(2, searchValue);
			ps.setString(3, searchValue);
			ps.setInt(4, offset);
			ps.setInt(5, limit);

			try (ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					Student student = new Student(rs.getInt("id"), rs.getString("name"), rs.getString("email"),
							rs.getString("phone"), rs.getString("gender"), rs.getString("course"),
							rs.getString("address"));

					students.add(student);
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return students;
	}

	// Get total search results count
	public int getSearchResultCount(String keyword) {

		String sql = "SELECT COUNT(*) FROM students " + "WHERE name LIKE ? OR email LIKE ? OR course LIKE ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			String searchValue = "%" + keyword + "%";

			ps.setString(1, searchValue);
			ps.setString(2, searchValue);
			ps.setString(3, searchValue);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {
					return rs.getInt(1);
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return 0;
	}

}
