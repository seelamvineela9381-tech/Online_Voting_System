package com.voting.servlets;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


import java.io.IOException;

import com.voting.DAO.UserDAO;
import com.voting.model.UserModel;

@WebServlet("/RegisterServlet")

public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String Uname = request.getParameter("Uname");
        String password = request.getParameter("password");
        String role = request.getParameter("role");


        UserModel um = new UserModel();
        um.setUname(Uname);
        um.setPassword(password);
        um.setRole(role);

        UserDAO ud = new UserDAO();
        boolean success = ud.register(um);

        if (success) {
            response.sendRedirect("login.jsp?msg=registered");
        } else {
            response.sendRedirect("register.jsp?error=failed");
        }
    }
}
