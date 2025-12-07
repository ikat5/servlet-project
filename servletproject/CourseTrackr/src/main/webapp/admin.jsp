<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Login</title>
    <%@ include file="WEB-INF/header.jspf" %>
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .login-card {
            background-color: #ffffff;
            max-width: 400px;
            width: 100%;
        }
        .header-banner { display: none; } /* Hide the default header */
    </style>
</head>
<body>
    <div class="card card-rounded login-card p-4">
        <h4 class="text-center">Admin Login</h4>
        <p class="text-center small-muted">Secure Access Panel</p>
        <form action="adminLogin" method="post" class="mt-3">
            <div class="mb-3">
                <label for="name" class="form-label">Admin Name</label>
                <input class="form-control" type="text" id="name" name="name" placeholder="Enter your full name" required>
            </div>
            <div class="mb-3">
                <label for="admincode" class="form-label">Admin Code</label>
                <input class="form-control" type="password" id="admincode" name="admincode" placeholder="Enter your secret code" required>
            </div>

            <%-- Display login error message --%>
            <% String errorMsg = (String) request.getAttribute("msg");
               if (errorMsg != null && !errorMsg.isEmpty()) { %>
                <div class="alert alert-danger p-2 text-center small"><%= errorMsg %></div>
            <% } %>

            <div class="d-grid">
                <button class="btn btn-brand">Login</button>
            </div>
        </form>
        <div class="text-center mt-3">
            <a class="btn btn-link btn-sm" href="index.jsp">Back to Home</a>
        </div>
    </div>
</body>
</html>