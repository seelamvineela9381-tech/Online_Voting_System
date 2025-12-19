package com.voting.DAO;

import java.util.List;

import com.voting.model.CandidateModel;

public interface CandidateDAOInterface {
	boolean addCandidate(CandidateModel cm);

	CandidateModel getCandidateById(int C_id);

	List<CandidateModel> getAllCandidates();

	boolean updateCandidates(CandidateModel cm);

	boolean voteCandidate(int C_id);

	public boolean deleteCandidate(int C_id);

	public List<CandidateModel> getAllCandidatesWithVotes();


}
