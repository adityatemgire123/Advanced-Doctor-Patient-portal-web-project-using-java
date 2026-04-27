package com.hms.servlet;

import com.hms.dao.AppointmentDAO;
import com.hms.entity.Appointment;
import com.hms.entity.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

public class ViewAppointmentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("patient") == null) {
            response.sendRedirect("user_login.jsp");
            return;
        }

        User patient = (User) session.getAttribute("patient");
        AppointmentDAO appointmentDAO = new AppointmentDAO();
        List<Appointment> appointments = appointmentDAO.findByUserEmail(patient.getEmail());
        request.setAttribute("appointments", appointments);
        request.getRequestDispatcher("view_appointment.jsp").forward(request, response);
    }
}
