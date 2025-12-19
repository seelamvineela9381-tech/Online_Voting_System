package com.voting.servlets;

import java.io.IOException;

import com.voting.DAO.CandidateDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/VoteServlet")
public class VoteServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("voter") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        CandidateDAO dao = new CandidateDAO();
        request.setAttribute("candidateList", dao.getAllCandidates());

        String msg = request.getParameter("msg");
        if (msg != null) {
            request.setAttribute("msg", msg);
        }

        request.getRequestDispatcher("Candidatevoter.jsp").forward(request, response);
    }
}
