<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Book Appointment</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
<jsp:include page="component/navbar.jsp" />
<div class="container py-5">
    <h1 class="mb-4">Book Appointment</h1>
    <form method="post" action="AppointmentServlet">
        <div class="row g-3">
            <div class="col-md-6">
                <label class="form-label">Patient Name</label>
                <input type="text" name="patientName" class="form-control" placeholder="Enter your name" required />
            </div>
            <div class="col-md-6">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control" placeholder="Enter your email" required />
            </div>
            <div class="col-md-4">
                <label class="form-label">Doctor</label>
                <select class="form-select" name="doctor" required>
                    <option value="Dr. Priya Sharma">Dr. Priya Sharma - Cardiologist</option>
                    <option value="Dr. Ajay Singh">Dr. Ajay Singh - Orthopedics</option>
                    <option value="Dr. Meera Patel">Dr. Meera Patel - Dermatology</option>
                </select>
            </div>
            <div class="col-md-4">
                <label class="form-label">Appointment Date</label>
                <input type="date" name="appointmentDate" class="form-control" required />
            </div>
            <div class="col-md-4">
                <label class="form-label">Time Slot</label>
                <select class="form-select" name="timeSlot" required>
                    <option value="09:00 AM">09:00 AM</option>
                    <option value="10:00 AM">10:00 AM</option>
                    <option value="11:00 AM">11:00 AM</option>
                </select>
            </div>
            <div class="col-12">
                <label class="form-label">Symptoms</label>
                <textarea class="form-control" name="symptoms" rows="3"></textarea>
            </div>
        </div>
        <div class="mt-4">
            <button type="submit" class="btn btn-primary">Submit</button>
            <a class="btn btn-link" href="index.jsp">Back</a>
        </div>
    </form>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
