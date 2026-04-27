<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Doctor Patient Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
<div class="container py-5">
    <div class="text-center mb-5">
        <h1>Doctor Patient Portal</h1>
        <p class="lead">Minimal starter page for the portal. Add JSP pages and backend servlets to complete the application.</p>
    </div>

    <div class="row g-4">
        <div class="col-md-6">
            <div class="card shadow-sm">
                <div class="card-body">
                    <h4 class="card-title">Patient</h4>
                    <p class="card-text">Create an account or sign in to book appointments and view your history.</p>
                    <div class="d-grid gap-2">
                        <a class="btn btn-primary" href="signup.jsp">Sign Up</a>
                        <a class="btn btn-outline-primary" href="user_login.jsp">Patient Login</a>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card shadow-sm">
                <div class="card-body">
                    <h4 class="card-title">Doctor</h4>
                    <p class="card-text">Doctor sign-in page for managing assigned patients.</p>
                    <a class="btn btn-secondary w-100" href="doctor_login.jsp">Doctor Login</a>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card shadow-sm">
                <div class="card-body">
                    <h4 class="card-title">Admin</h4>
                    <p class="card-text">Admin dashboard login and appointment management.</p>
                    <a class="btn btn-danger w-100" href="admin_login.jsp">Admin Login</a>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
