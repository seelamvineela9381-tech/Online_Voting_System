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

@WebServlet("/ViewVotesServlet")
public class ViewVotesServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        CandidateDAO dao = new CandidateDAO();
        List<CandidateModel> list = dao.getAllCandidatesWithVotes(); // use votes-aware method

        request.setAttribute("voteList", list);
        request.getRequestDispatcher("viewVotes.jsp").forward(request, response);
    }
}


