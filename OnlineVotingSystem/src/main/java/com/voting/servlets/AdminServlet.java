package com.voting.servlets;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import com.voting.DAO.*;
import com.voting.model.*;
@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {
	CandidateDAO cd = new CandidateDAO();

	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String action = req.getParameter("action");
		if ("addCandidate".equals(action)) {
			String Cname = req.getParameter("Cname");
			CandidateModel cm = new CandidateModel();
			cm.setCname("Cname");
			cd.addCandidate(cm);
			resp.sendRedirect("adminHome.jsp");
		}
		if ("updateCandidate".equals(action)) {
			int C_id = Integer.parseInt(req.getParameter("C_id"));
			String Cname = req.getParameter("Cname");
			CandidateModel cm = new CandidateModel();
			cm.setC_id(C_id);
			cm.setCname(Cname);
			cd.updateCandidates(cm);
			resp.sendRedirect("viewCandidates.jsp");
		}
	}
}