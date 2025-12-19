package com.voting.servlets;

import java.io.IOException;

import com.voting.DAO.CandidateDAO;
import com.voting.model.CandidateModel;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;



@WebServlet("/EditCandidateServlet")
public class EditCandidateServlet extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 int id = Integer.parseInt(request.getParameter("C_id"));
		 
		 CandidateDAO dao = new CandidateDAO();
		 CandidateModel cm= dao.getCandidateById(id);
		 
		 if(cm!=null) {
			 request.setAttribute("candidate", cm);
	         request.getRequestDispatcher("editDeleteCandidate.jsp").forward(request, response);
		 }
		
	}

}
