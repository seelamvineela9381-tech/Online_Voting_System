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
import jakarta.servlet.http.HttpSession;

@WebServlet("/CandidateActionServlet")
public class CandidateActionServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

//    protected void doGet(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//
//        HttpSession session = request.getSession(false);
//        if (session == null || session.getAttribute("admin") == null) {
//            response.sendRedirect("login.jsp?msg=Please+login+as+admin");
//            return;
//        }
//
//        CandidateDAO dao = new CandidateDAO();
//        List<CandidateModel> candidates = dao.getAllCandidates();
//
//        request.setAttribute("candidates", candidates);
//        request.getRequestDispatcher("CandidateManagement.jsp").forward(request, response);
//    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect("login.jsp?msg=Please+login+as+admin");
            return;
        }

        CandidateDAO dao = new CandidateDAO();

        String action = request.getParameter("action");
        
        
        
        int id = Integer.parseInt(request.getParameter("C_id"));

        if ("update".equals(action)) {
            String cname = request.getParameter("Cname");
            String party = request.getParameter("party");
            CandidateModel cm = new CandidateModel();
            cm.setC_id(id);
            cm.setCname(cname);
            cm.setParty(party);
            boolean updated = dao.updateCandidates(cm);
            response.sendRedirect("ViewCandidatesServlet?msg=" + (updated ? "Update+Success" : "Update+Failed"));
            
        } else if ("delete".equals(action)) {
            boolean deleted = dao.deleteCandidate(id);
            if(deleted) {
            	response.sendRedirect("ViewCandidatesServlet?msg=" + (deleted ? "Delete+Success" : "Delete+Failed"));
            }else {
            	response.sendRedirect("ViewCandidatesServlet?msg=" + (deleted ? "Delete+Success" : "Delete+Failed"));
            }
            
        }
    }
}
