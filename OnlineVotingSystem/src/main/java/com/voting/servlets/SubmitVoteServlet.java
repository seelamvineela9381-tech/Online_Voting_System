package com.voting.servlets;

import java.io.IOException;

import com.voting.DAO.CandidateDAO;
import com.voting.DAO.UserDAO;
import com.voting.model.UserModel;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/SubmitVoteServlet")
public class SubmitVoteServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("voter") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        UserModel voter = (UserModel) session.getAttribute("voter");
        int userId = voter.getU_id();

        // safety check
        String candidateParam = request.getParameter("candidateId");
        if (candidateParam == null) {
            response.sendRedirect("VoteServlet?msg=Please select a candidate");
            return;
        }

        int candidateId = Integer.parseInt(candidateParam);

        UserDAO userDAO = new UserDAO();
        CandidateDAO candidateDAO = new CandidateDAO();

        // 🔒 BLOCK SECOND VOTE
        if (userDAO.hasUserVoted(userId)) {
            response.sendRedirect("VoteServlet?msg=You already voted");
            return;
        }

        // 🗳️ CAST VOTE
        candidateDAO.voteCandidate(candidateId);
        userDAO.updateVoteStatus(userId);

        // UPDATE SESSION
        voter.setHasVoted(true);
        session.setAttribute("voter", voter);

        // ✅ REDIRECT TO SUCCESS PAGE
        response.sendRedirect("success.jsp");
    }
}
