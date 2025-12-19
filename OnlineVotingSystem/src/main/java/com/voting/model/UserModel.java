package com.voting.model;

public class UserModel {

	private int U_id;
	private String Uname;
	private String password;
	private String role;
	private boolean hasVoted;

	public UserModel() {
	}

	public UserModel(int U_id, String Uname, String password, String role) {
		this.U_id = U_id;
		this.Uname = Uname;
		this.password = password;
		this.role = role;
		
	}

	public int getU_id() {
		return U_id;
	}

	public void setU_id(int u_id) {
		U_id = u_id;
	}

	public String getUname() {
		return Uname;
	}

	public void setUname(String uname) {
		Uname = uname;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getRole() {
		return role;
	}

	public void setRole(String role) {
		this.role = role;
	}

	public boolean isHasVoted() {
		return hasVoted;
	}

	public void setHasVoted(boolean hasVoted) {
		this.hasVoted = hasVoted;
	}

	


}
