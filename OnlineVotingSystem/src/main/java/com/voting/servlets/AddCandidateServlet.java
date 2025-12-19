package com.voting.servlets;

import java.io.IOException;

import com.voting.model.CandidateModel;
import com.voting.DAO.CandidateDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddCandidateServlet")
public class AddCandidateServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		// Read form data
		String Cname = request.getParameter("Cname");
		String party = request.getParameter("party");

		// Create Candidate object
		CandidateModel cm = new CandidateModel();
		cm.setCname(Cname);
		cm.setParty(party);

		// Call DAO
		CandidateDAO da = new CandidateDAO();
		boolean isAdded = da.addCandidate(cm);

		response.setContentType("text/html");

		if (isAdded) {
		    response.sendRedirect("addCandidate.jsp?msg=success");
		} else {
		    response.sendRedirect("addCandidate.jsp?msg=failed");
		}

	}
}
