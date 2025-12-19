package com.voting.DAO;

import java.sql.*;
import com.voting.model.UserModel;
import com.voting.utility.DBConnection;

public class UserDAO implements UserDAOInterface {

	@Override
	public boolean register(UserModel um) {
		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con
						.prepareStatement("INSERT INTO Users (Uname, password, role) VALUES (?, ?, ?)")) {

			ps.setString(1, um.getUname());
			ps.setString(2, um.getPassword());
			ps.setString(3, um.getRole());

			return ps.executeUpdate() > 0;

		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}

	@Override
	public UserModel login(String Uname, String password) {
		UserModel um = null;

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement("SELECT * FROM Users WHERE Uname = ? AND password = ?")) {

			ps.setString(1, Uname);
			ps.setString(2, password);
			System.out.println("bhnjmknhgfvgbhn");
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					um = new UserModel();
					um.setU_id(rs.getInt(1));
					um.setUname(rs.getString(2));
					um.setPassword(rs.getString(3));
					um.setRole(rs.getString(4));
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return um;
	}

	@Override
	public void markVoted(int U_id) {

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement("UPDATE Users SET has_voted = 1 WHERE U_id = ?")) {

			ps.setInt(1, U_id);
			ps.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	public boolean hasVoted(int U_id) {
		try (Connection con = DBConnection.getConnection();

				PreparedStatement ps = con.prepareStatement("SELECT has_voted FROM users WHERE id = ?")) {
			;
			ps.setInt(1, U_id);
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				return rs.getBoolean("has_voted");

			}
		} catch (SQLException e) {
			e.printStackTrace();

		}

		return false;

	}

	public boolean hasUserVoted(int U_id) {
		boolean voted = false;

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement("SELECT has_voted FROM users WHERE U_id=?")) {

			ps.setInt(1, U_id);
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				voted = rs.getBoolean("has_voted");
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return voted;
	}

	public void updateVoteStatus(int U_id) {
		String sql = "UPDATE users SET has_voted = true WHERE U_id = ?";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, U_id);
			ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

}