package com.voting.DAO;

import com.voting.model.UserModel;

public interface UserDAOInterface {

	boolean register(UserModel um);

	UserModel login(String Uname, String password);

	void markVoted(int U_id);

	public boolean hasVoted(int U_id);
}
