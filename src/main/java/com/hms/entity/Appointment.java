package com.hms.entity;

public class Appointment {
    private int id;
    private int userId;
    private String patientName;
    private String email;
    private String doctorName;
    private String appointmentDate;
    private String timeSlot;
    private String symptoms;
    private String status;

    public Appointment() {
    }

    public Appointment(int id, int userId, String patientName, String email, String doctorName, String appointmentDate, String timeSlot, String symptoms, String status) {
        this.id = id;
        this.userId = userId;
        this.patientName = patientName;
        this.email = email;
        this.doctorName = doctorName;
        this.appointmentDate = appointmentDate;
        this.timeSlot = timeSlot;
        this.symptoms = symptoms;
        this.status = status;
    }

    public Appointment(int userId, String patientName, String email, String doctorName, String appointmentDate, String timeSlot, String symptoms, String status) {
        this.userId = userId;
        this.patientName = patientName;
        this.email = email;
        this.doctorName = doctorName;
        this.appointmentDate = appointmentDate;
        this.timeSlot = timeSlot;
        this.symptoms = symptoms;
        this.status = status;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getPatientName() {
        return patientName;
    }

    public void setPatientName(String patientName) {
        this.patientName = patientName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getDoctorName() {
        return doctorName;
    }

    public void setDoctorName(String doctorName) {
        this.doctorName = doctorName;
    }

    public String getAppointmentDate() {
        return appointmentDate;
    }

    public void setAppointmentDate(String appointmentDate) {
        this.appointmentDate = appointmentDate;
    }

    public String getTimeSlot() {
        return timeSlot;
    }

    public void setTimeSlot(String timeSlot) {
        this.timeSlot = timeSlot;
    }

    public String getSymptoms() {
        return symptoms;
    }

    public void setSymptoms(String symptoms) {
        this.symptoms = symptoms;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}
