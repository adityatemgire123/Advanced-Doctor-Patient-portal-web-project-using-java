<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Change Password</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
<jsp:include page="component/navbar.jsp" />
<div class="container py-5">
    <h1 class="mb-4">Change Password</h1>
    <form>
        <div class="mb-3">
            <label class="form-label">Current Password</label>
            <input type="password" class="form-control" required />
        </div>
        <div class="mb-3">
            <label class="form-label">New Password</label>
            <input type="password" class="form-control" required />
        </div>
        <div class="mb-3">
            <label class="form-label">Confirm New Password</label>
            <input type="password" class="form-control" required />
        </div>
        <button type="submit" class="btn btn-primary">Update Password</button>
        <a class="btn btn-link" href="view_appointment.jsp">Back</a>
    </form>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
