package com.hms.dao;

import com.hms.db.DBConnection;
import com.hms.entity.Appointment;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class AppointmentDAO {

    public boolean save(Appointment appointment) {
        String sql = "INSERT INTO appointment(userId, fullName, email, doctor, appointmentDate, timeSlot, symptoms, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, appointment.getUserId());
            ps.setString(2, appointment.getPatientName());
            ps.setString(3, appointment.getEmail());
            ps.setString(4, appointment.getDoctorName());
            ps.setString(5, appointment.getAppointmentDate());
            ps.setString(6, appointment.getTimeSlot());
            ps.setString(7, appointment.getSymptoms());
            ps.setString(8, appointment.getStatus());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Appointment> findByUserEmail(String email) {
        List<Appointment> appointments = new ArrayList<>();
        String sql = "SELECT id, userId, fullName, email, doctor, appointmentDate, timeSlot, symptoms, status FROM appointment WHERE email = ? ORDER BY appointmentDate DESC";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    appointments.add(new Appointment(
                            rs.getInt("id"),
                            rs.getInt("userId"),
                            rs.getString("fullName"),
                            rs.getString("email"),
                            rs.getString("doctor"),
                            rs.getString("appointmentDate"),
                            rs.getString("timeSlot"),
                            rs.getString("symptoms"),
                            rs.getString("status")
                    ));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return appointments;
    }
}
