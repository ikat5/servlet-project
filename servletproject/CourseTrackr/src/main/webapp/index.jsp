<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>CourseTrackr - Welcome</title>
    <%@ include file="WEB-INF/header.jspf" %>
    <style>
        .hero {
            padding: 4rem 0;
        }
        .role-card {
            transition: transform 0.2s ease-in-out, box-shadow 0.2s ease-in-out;
            cursor: pointer;
        }
        .role-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 24px rgba(20, 30, 80, 0.12);
        }
        .role-card h5 {
            color: #3949ab; /* Matching brand color */
        }
        .role-card .icon {
            font-size: 3rem;
            color: #3949ab;
        }
    </style>
</head>
<body>
    
    
    <div class="container">
        <div class="hero text-center">
            <h1 class="display-4">Welcome to CourseTrackr</h1>
            <p class="lead small-muted">Your centralized platform for managing academic courses.</p>
        </div>

        <div class="row g-4 justify-content-center mt-4">
            <div class="col-md-6 col-lg-4">
                <div class="card card-rounded role-card h-100 p-4 text-center" onclick="window.location.href='student_login.jsp';">
                    <div class="card-body">
                        <div class="icon mb-3">🎓</div>
                        <h5 class="card-title">Student Portal</h5>
                        <p class="card-text small-muted">Access your course materials, register for new courses, and track your academic progress.</p>
                        <a href="student.jsp" class="btn btn-brand stretched-link mt-auto">Login or Signup</a>
                    </div>
                </div>
            </div>

            <div class="col-md-6 col-lg-4">
                <div class="card card-rounded role-card h-100 p-4 text-center" onclick="window.location.href='teacher_login.jsp';">
                    <div class="card-body">
                        <div class="icon mb-3">🧑‍🏫</div>
                        <h5 class="card-title">Teacher Portal</h5>
                        <p class="card-text small-muted">Manage your assigned courses, view student lists, and update course information.</p>
                        <a href="teacher.jsp" class="btn btn-brand stretched-link mt-auto">Login</a>
                    </div>
                </div>
            </div>

            <div class="col-md-6 col-lg-4">
                <div class="card card-rounded role-card h-100 p-4 text-center" onclick="window.location.href='admin_login.jsp';">
                    <div class="card-body">
                        <div class="icon mb-3">⚙️</div>
                        <h5 class="card-title">Admin Panel</h5>
                        <p class="card-text small-muted">Oversee the system, manage users, and assign courses to faculty members.</p>
                        <a href="admin.jsp" class="btn btn-brand stretched-link mt-auto">Login</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>