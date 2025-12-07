<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Signup</title>
    <%@ include file="WEB-INF/header.jspf" %>
</head>
<body>
    
    <div class="page-container" style="max-width: 500px;">
        <div class="card card-rounded p-4">
            <h4 class="text-center">Create Student Account</h4>
            <p class="text-center small-muted">Join our platform to manage your courses.</p>
            <form action="studentSignup" method="post" class="mt-3">
                <div class="mb-2"><input class="form-control" type="text" name="name" placeholder="Full Name" required></div>
                <div class="mb-2"><input class="form-control" type="text" name="registrationNumber" placeholder="Registration Number" required></div>
                <div class="mb-2"><input class="form-control" type="text" name="username" placeholder="Username" required></div>
                <div class="mb-2"><input class="form-control" type="email" name="email" placeholder="Email" required></div>
                <div class="mb-2"><input class="form-control" type="password" name="password" placeholder="Set Password" required></div>
                <div class="mb-3"><input class="form-control" type="password" name="confirmPassword" placeholder="Confirm Password" required></div>
                 <%-- Display any message from servlet, e.g., success or error --%>
                <% String msg = (String) request.getAttribute("msg");
                   if (msg != null && !msg.isEmpty()) { %>
                    <div class="alert alert-info p-2 text-center small"><%= msg %></div>
                <% } %>
                <div class="d-grid">
                    <button class="btn btn-brand">Signup</button>
                </div>
            </form>
            <div class="mt-3 text-center">
                <p class="small-muted mb-0">Already have an account? <a href="student.jsp">Login here</a></p>
                <a class="btn btn-link btn-sm mt-2" href="index.jsp">Back to Home</a>
            </div>
        </div>
    </div>
</body>
</html>