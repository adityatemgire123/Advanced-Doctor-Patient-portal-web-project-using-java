package com.hms.entity;

public class Doctor {
    private int id;
    private String fullName;
    private String specialist;
    private String email;
    private String password;

    public Doctor() {
    }

    public Doctor(int id, String fullName, String specialist, String email, String password) {
        this.id = id;
        this.fullName = fullName;
        this.specialist = specialist;
        this.email = email;
        this.password = password;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getSpecialist() {
        return specialist;
    }

    public void setSpecialist(String specialist) {
        this.specialist = specialist;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }
}
