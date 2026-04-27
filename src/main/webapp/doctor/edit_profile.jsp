<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Doctor Edit Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
<jsp:include page="../component/navbar.jsp" />
<div class="container py-5">
    <h1 class="mb-4">Edit Profile</h1>
    <form>
        <div class="row gy-3">
            <div class="col-md-6">
                <label class="form-label">Name</label>
                <input type="text" class="form-control" value="Dr. Meera Patel" />
            </div>
            <div class="col-md-6">
                <label class="form-label">Specialization</label>
                <input type="text" class="form-control" value="Dermatology" />
            </div>
            <div class="col-md-6">
                <label class="form-label">Qualification</label>
                <input type="text" class="form-control" value="MBBS, MD" />
            </div>
            <div class="col-md-6">
                <label class="form-label">Phone</label>
                <input type="text" class="form-control" value="9876543210" />
            </div>
            <div class="col-12">
                <label class="form-label">Email</label>
                <input type="email" class="form-control" value="meera@example.com" />
            </div>
        </div>
        <div class="mt-4">
            <button type="submit" class="btn btn-primary">Save Profile</button>
            <a class="btn btn-link" href="index.jsp">Back</a>
        </div>
    </form>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
