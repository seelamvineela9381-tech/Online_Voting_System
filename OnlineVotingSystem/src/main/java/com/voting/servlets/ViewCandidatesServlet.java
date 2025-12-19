package com.voting.servlets;

import java.io.IOException;

import java.util.List;

import com.voting.DAO.CandidateDAO;
import com.voting.model.CandidateModel;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ViewCandidatesServlet")
public class ViewCandidatesServlet extends HttpServlet {
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		CandidateDAO dao = new CandidateDAO();
		List<CandidateModel> candidates = dao.getAllCandidates();
		
		
		

		request.setAttribute("candidateList", candidates);

		request.getRequestDispatcher("viewCandidates.jsp").forward(request, response);
	}
}
