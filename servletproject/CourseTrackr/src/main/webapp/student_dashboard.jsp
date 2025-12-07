<%@ page import="java.util.*, com.coursetrackr.model.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard</title>
    <%@ include file="WEB-INF/header.jspf" %>
</head>
<body>

<%-- Retrieve all data from the request --%>
<%
    Student student = (Student) request.getAttribute("student");
    List<Course> allCourses = (List<Course>) request.getAttribute("allCourses");
    Map<Integer, Teacher> assignments = (Map<Integer, Teacher>) request.getAttribute("assignments");
    Set<Integer> myCourseIds = (Set<Integer>) request.getAttribute("myCourseIds");
    Map<Integer, Integer> counts = (Map<Integer, Integer>) request.getAttribute("registrationCounts");

    // Separate courses into two lists for easier rendering
    List<Course> registeredCourses = new ArrayList<>();
    List<Course> availableCourses = new ArrayList<>();
    if (allCourses != null) {
        for (Course c : allCourses) {
            if (myCourseIds.contains(c.getId())) {
                registeredCourses.add(c);
            } else {
                availableCourses.add(c);
            }
        }
    }
%>

<div class="page-container">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="mb-0">Welcome, <%= student.getName() %>!</h2>
        <a class="btn btn-outline-secondary" href="logout">Logout</a>
    </div>

    <div class="card card-rounded mb-4">
        <div class="card-header">
            <h4>📚 My Registered Courses</h4>
        </div>
        <div class="card-body">
            <% if (registeredCourses.isEmpty()) { %>
                <p class="small-muted">You have not registered for any courses yet.</p>
            <% } else { %>
                <table class="table table-hover">
                    <thead>
                        <tr>
                            <th>Code</th>
                            <th>Title</th>
                            <th>Assigned Teacher</th>
                            <th class="text-end">Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Course c : registeredCourses) {
                             Teacher t = assignments.get(c.getId());
                        %>
                        <tr>
                            <td><%= c.getCode() %></td>
                            <td><%= c.getTitle() %></td>
                            <td><%= t == null ? "<span class='small-muted'>Not Assigned</span>" : t.getName() %></td>
                            <td class="text-end">
                                <form action="dropCourse" method="post" style="display:inline;" onsubmit="return confirm('Are you sure you want to drop this course?');">
                                    <input type="hidden" name="courseId" value="<%= c.getId() %>">
                                    <button class="btn btn-danger btn-sm" type="submit">Drop Course</button>
                                </form>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } %>
        </div>
    </div>

    <div class="card card-rounded">
        <div class="card-header">
            <h4>🎓 Available Courses for Registration</h4>
        </div>
        <div class="card-body">
            <% if (availableCourses.isEmpty()) { %>
                <p class="small-muted">No new courses are available for registration.</p>
            <% } else { %>
                <table class="table">
                    <thead>
                        <tr>
                            <th>Code</th>
                            <th>Title</th>
                            <th>Assigned Teacher</th>
                            <th>Registered Students</th>
                            <th class="text-end">Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Course c : availableCourses) {
                             Teacher t = assignments.get(c.getId());
                             int studentCount = counts.getOrDefault(c.getId(), 0);
                        %>
                        <tr>
                            <td><%= c.getCode() %></td>
                            <td><%= c.getTitle() %></td>
                            <td><%= t == null ? "<span class='small-muted'>Not Assigned</span>" : t.getName() %></td>
                            <td><%= studentCount %></td>
                            <td class="text-end">
                                <form action="registerCourse" method="post" style="display:inline;">
                                    <input type="hidden" name="courseId" value="<%= c.getId() %>">
                                    <button class="btn btn-brand btn-sm" type="submit">Register Now</button>
                                </form>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } %>
        </div>
    </div>
</div>

</body>
</html>