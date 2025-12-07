<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Login</title>
    <%@ include file="WEB-INF/header.jspf" %>
</head>
<body>
    
    <div class="page-container" style="max-width: 450px;">
        <div class="card card-rounded p-4">
            <h4 class="text-center">Student Login</h4>
            <p class="text-center small-muted">Welcome back! Please login to your account.</p>
            <form action="studentLogin" method="post" class="mt-3">
                <div class="mb-3">
                    <label for="username" class="form-label">Username</label>
                    <input class="form-control" type="text" id="username" name="username" placeholder="Enter your username" required>
                </div>
                <div class="mb-3">
                    <label for="password" class="form-label">Password</label>
                    <input class="form-control" type="password" id="password" name="password" placeholder="Enter your password" required>
                </div>
                
                <%-- Display login error message if it exists --%>
                <% String errorMsg = (String) request.getAttribute("msg");
                   if (errorMsg != null && !errorMsg.isEmpty()) { %>
                    <div class="alert alert-danger p-2 text-center small"><%= errorMsg %></div>
                <% } %>
                
                <div class="d-grid">
                    <button class="btn btn-brand">Login</button>
                </div>
            </form>
            <div class="mt-3 text-center">
                <p class="small-muted mb-0">Don't have an account? <a href="student_signup.jsp">Sign up now</a></p>
                <a class="btn btn-link btn-sm mt-2" href="index.jsp">Back to Home</a>
            </div>
        </div>
    </div>
</body>
</html>