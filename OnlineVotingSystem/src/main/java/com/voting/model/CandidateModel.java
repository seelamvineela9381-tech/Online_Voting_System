package com.voting.model;

public class CandidateModel {

	private int C_id;
	private String Cname;
	private String party;
	private int votes;
	
	

	@Override
	public String toString() {
		return "CandidateModel [C_id=" + C_id + ", Cname=" + Cname + ", party=" + party + ", votes=" + votes + "]";
	}

	public CandidateModel() {
	}

	public CandidateModel(int C_id, String Cname, String party, int votes) {
		this.C_id = C_id;
		this.Cname = Cname;
		this.votes = votes;
		this.party = party;
	}

	public int getC_id() {
		return C_id;
	}

	public void setC_id(int c_id) {
		C_id = c_id;
	}

	public String getCname() {
		return Cname;
	}

	public void setCname(String name) {
		this.Cname = name;
	}

	public int getVotes() {
		return votes;
	}

	public void setVotes(int votes) {
		this.votes = votes;
	}

	public String getParty() {
		return party;
	}

	public void setParty(String party) {
		this.party = party;
	}

}
