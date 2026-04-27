package com.hms.servlet;

import com.hms.dao.UserDAO;
import com.hms.entity.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class PatientSignupServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        UserDAO userDAO = new UserDAO();
        if (userDAO.findByEmail(email) != null) {
            request.setAttribute("error", "Email already registered");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
            return;
        }

        User user = new User(fullName, email, password);
        if (userDAO.save(user)) {
            User savedUser = userDAO.findByEmailAndPassword(email, password);
            HttpSession session = request.getSession();
            session.setAttribute("patient", savedUser);
            response.sendRedirect("user_appointment.jsp");
        } else {
            request.setAttribute("error", "Unable to register. Please try again.");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
        }
    }
}
