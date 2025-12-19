package com.voting.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.voting.model.CandidateModel;
import com.voting.utility.DBConnection;



public class CandidateDAO implements CandidateDAOInterface {

	@Override
	public boolean addCandidate(CandidateModel cm) {
		boolean result = false;

		try {
			Connection con = DBConnection.getConnection();
			PreparedStatement ps = con.prepareStatement("INSERT INTO candidates (Cname, party) VALUES (?, ?)");

			ps.setString(1, cm.getCname());
			ps.setString(2, cm.getParty());

			int rows = ps.executeUpdate();
			if(rows>0) {
				result=true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return result;
	}
	
	@Override
	public CandidateModel getCandidateById(int C_id) {
		CandidateModel cand = new CandidateModel();

	    try {
	        Connection con = DBConnection.getConnection();
	        PreparedStatement ps = con.prepareStatement("SELECT * FROM candidates where C_id=?");
	        ps.setInt(1, C_id);
	        ResultSet rs = ps.executeQuery();

	        while (rs.next()) {
	        	cand.setC_id(rs.getInt("C_id"));
	        	cand.setCname(rs.getString("Cname"));
	        	cand.setParty(rs.getString("party"));

	           
	        }
	        
	        return cand;

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return null;
	}
	
	@Override
	public List<CandidateModel> getAllCandidates(){
	    List<CandidateModel> list = new ArrayList<>();

	    try {
	        Connection con = DBConnection.getConnection();
	        PreparedStatement ps = con.prepareStatement("SELECT * FROM candidates");
	        ResultSet rs = ps.executeQuery();

	        while (rs.next()) {
	        	CandidateModel cm = new CandidateModel();
	            cm.setC_id(rs.getInt("C_id"));
	            cm.setCname(rs.getString("Cname"));
	            cm.setParty(rs.getString("party"));
	            cm.setVotes(rs.getInt("votes"));  // important!

	            

	            list.add(cm);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return list;
	}


	@Override
	public boolean updateCandidates(CandidateModel cm) {
		boolean result = false;
		System.out.println(cm);
		
		try {
			Connection con = DBConnection.getConnection();
			PreparedStatement ps = con.prepareStatement("UPDATE candidates SET Cname=?, party=? WHERE C_id = ?");

			ps.setString(1, cm.getCname());
			ps.setString(2, cm.getParty());
			ps.setInt(3, cm.getC_id());

			int rows = ps.executeUpdate();
			result = rows > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}

		return result;
	}

	@Override
	public boolean voteCandidate(int C_id) {
	    try {
	        Connection con = DBConnection.getConnection();
	        String sql = "UPDATE candidates SET votes = votes + 1 WHERE C_id = ?";
	        PreparedStatement ps = con.prepareStatement(sql);
	        ps.setInt(1, C_id);
	        int rows = ps.executeUpdate();
	        if (rows > 0) {
	            return true;
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return false;
	}
	

	@Override
	public boolean deleteCandidate(int C_id) {
	    boolean deleted = false;
	    try (Connection con = DBConnection.getConnection()) {
	        String sql = "DELETE FROM candidates WHERE C_id=?";
	        PreparedStatement ps = con.prepareStatement(sql);
	        ps.setInt(1, C_id);
	        deleted = ps.executeUpdate() > 0;
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return deleted;
	}

	public List<CandidateModel> getAllCandidatesWithVotes() {
	    List<CandidateModel> list = new ArrayList<>();
	    try {
	        Connection con = DBConnection.getConnection();
	        String sql = "SELECT * FROM candidates"; // make sure column votes exists
	        PreparedStatement ps = con.prepareStatement(sql);
	        ResultSet rs = ps.executeQuery();

	        while (rs.next()) {
	            CandidateModel cm = new CandidateModel();
	            cm.setC_id(rs.getInt("C_id"));
	            cm.setCname(rs.getString("Cname"));
	            cm.setParty(rs.getString("party"));
	            cm.setVotes(rs.getInt("votes"));  // important!
	            list.add(cm);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return list;
	}

	

	
}
