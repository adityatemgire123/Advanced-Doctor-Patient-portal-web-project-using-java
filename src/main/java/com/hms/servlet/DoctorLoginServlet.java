package com.hms.servlet;

import com.hms.dao.DoctorDAO;
import com.hms.entity.Doctor;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class DoctorLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        DoctorDAO doctorDAO = new DoctorDAO();
        Doctor doctor = doctorDAO.findByEmailAndPassword(email, password);

        if (doctor != null) {
            HttpSession session = request.getSession();
            session.setAttribute("doctor", doctor);
            response.sendRedirect("doctor/index.jsp");
        } else {
            request.setAttribute("error", "Invalid email or password.");
            request.getRequestDispatcher("doctor_login.jsp").forward(request, response);
        }
    }
}
