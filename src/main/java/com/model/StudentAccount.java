
package com.model;

public class StudentAccount {

	private int studentId;
	private String name;
	private String email;
	private String passwordHash;

	// Default constructor
	public StudentAccount() {
	}

	// Parameterized constructor
	public StudentAccount(int studentId, String name, String email, String passwordHash) {
		this.studentId = studentId;
		this.name = name;
		this.email = email;
		this.passwordHash = passwordHash;
	}

	// Getters and Setters

	public int getStudentId() {
		return studentId;
	}

	public void setStudentId(int studentId) {
		this.studentId = studentId;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPasswordHash() {
		return passwordHash;
	}

	public void setPasswordHash(String passwordHash) {
		this.passwordHash = passwordHash;
	}
}
