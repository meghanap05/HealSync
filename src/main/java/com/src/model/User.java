package com.src.model;

import com.src.annotations.NewColumn;
import com.src.annotations.NewEntity;

@NewEntity(tableName = "users")
public class User {
	
	@NewColumn(name = "user_id", primaryKey = true, nullable = false)
	private int user_id;
	
	@NewColumn(name = "name", primaryKey = false, nullable = false, length = 100)
	private String name;
	
	@NewColumn(name = "pass", primaryKey = false, nullable = false, length = 50)
	private String pass;
	
	@NewColumn(name = "role", primaryKey = false, nullable = false, length = 20)
	private String role;
	
	public User() {
		
	}
	
	public User(String name, String pass, String role) {
		this.name = name;
		this.pass = pass;
		this.role = role;
	}

	public User(int user_id, String name, String pass, String role) {
		super();
		this.user_id = user_id;
		this.name = name;
		this.pass = pass;
		this.role = role;
	}

	public int getUser_id() {
		return user_id;
	}

	public void setUser_id(int user_id) {
		this.user_id = user_id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getPass() {
		return pass;
	}

	public void setPass(String pass) {
		this.pass = pass;
	}

	public String getRole() {
		return role;
	}

	public void setRole(String role) {
		this.role = role;
	}
	

}
