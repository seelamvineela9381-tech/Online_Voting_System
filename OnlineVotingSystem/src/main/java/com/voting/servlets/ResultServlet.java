package com.voting.servlets;

import java.io.IOException;
import java.util.List;

import com.voting.DAO.CandidateDAO;
import com.voting.model.CandidateModel;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ResultServlet")
public class ResultServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Create DAO object
        CandidateDAO candidateDAO = new CandidateDAO();

        // Fetch all candidates
        List<CandidateModel> candidates = candidateDAO.getAllCandidates();

        // Set list in request scope
        request.setAttribute("candidates", candidates);

        // Forward to result.jsp
        RequestDispatcher rd = request.getRequestDispatcher("result.jsp");
        rd.forward(request, response);
    }
}
