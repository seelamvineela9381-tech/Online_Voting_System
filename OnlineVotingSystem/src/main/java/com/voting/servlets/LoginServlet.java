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

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String Uname = request.getParameter("Uname");
        String password = request.getParameter("password");
      
//         ✅ Admin login check
      if (Uname.equals("Vineela") && password.equals("Vinni@03")) {
          HttpSession session = request.getSession();
          session.setAttribute("admin", "true");
          response.sendRedirect("adminHome.jsp");
          return;
      }
        
        

        // ✅ User login check using DAO
        UserDAO ud = new UserDAO();
        UserModel um = ud.login(Uname, password);
        CandidateDAO cd=new CandidateDAO();
        cd.getAllCandidates();

        if (um != null) {
            HttpSession session = request.getSession();
            session.setAttribute("voter", um);
        	System.out.println("dfghjkjnhbgffgbhnj");

            response.sendRedirect("VoteServlet");
        } else {
            request.setAttribute("error", "Invalid Credentials");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
       
    }
}
