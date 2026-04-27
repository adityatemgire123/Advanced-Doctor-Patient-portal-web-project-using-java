<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>View Appointments</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
<jsp:include page="component/navbar.jsp" />
<div class="container py-5">
    <h1 class="mb-4">My Appointments</h1>
    <div class="table-responsive">
        <table class="table table-striped table-bordered">
            <thead class="table-dark">
                <tr>
                    <th>Appointment ID</th>
                    <th>Patient</th>
                    <th>Date</th>
                    <th>Time</th>
                    <th>Doctor</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <%
                    java.util.List<com.hms.entity.Appointment> appointments = (java.util.List<com.hms.entity.Appointment>) request.getAttribute("appointments");
                    if (appointments == null || appointments.isEmpty()) {
                %>
                <tr>
                    <td colspan="6" class="text-center">No appointments found.</td>
                </tr>
                <%
                    } else {
                        for (com.hms.entity.Appointment appointment : appointments) {
                %>
                <tr>
                    <td><%= appointment.getId() %></td>
                    <td><%= appointment.getPatientName() %></td>
                    <td><%= appointment.getAppointmentDate() %></td>
                    <td><%= appointment.getTimeSlot() %></td>
                    <td><%= appointment.getDoctorName() %></td>
                    <td><%= appointment.getStatus() %></td>
                </tr>
                <%      }
                    }
                %>
            </tbody>
        </table>
    </div>
    <a class="btn btn-secondary mt-3" href="change_password.jsp">Change Password</a>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
