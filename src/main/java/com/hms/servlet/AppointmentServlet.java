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

public class AppointmentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("patient") == null) {
            response.sendRedirect("user_login.jsp");
            return;
        }

        User patient = (User) session.getAttribute("patient");
        String patientName = request.getParameter("patientName");
        String email = request.getParameter("email");
        String doctor = request.getParameter("doctor");
        String appointmentDate = request.getParameter("appointmentDate");
        String timeSlot = request.getParameter("timeSlot");
        String symptoms = request.getParameter("symptoms");

        Appointment appointment = new Appointment(patient.getId(), patientName, email, doctor, appointmentDate, timeSlot, symptoms, "Pending");
        AppointmentDAO appointmentDAO = new AppointmentDAO();
        if (appointmentDAO.save(appointment)) {
            response.sendRedirect("ViewAppointmentServlet");
        } else {
            request.setAttribute("error", "Unable to book appointment. Please try again.");
            request.getRequestDispatcher("user_appointment.jsp").forward(request, response);
        }
    }
}
