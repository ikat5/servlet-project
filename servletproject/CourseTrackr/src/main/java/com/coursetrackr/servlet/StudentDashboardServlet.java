package com.coursetrackr.servlet;

import com.coursetrackr.dao.CourseDAO;
import com.coursetrackr.dao.RegistrationDAO;
import com.coursetrackr.model.Course;
import com.coursetrackr.model.Student;
import com.coursetrackr.model.Teacher;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.Set;

public class StudentDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final CourseDAO courseDAO = new CourseDAO();
    private final RegistrationDAO regDAO = new RegistrationDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || !"STUDENT".equals(session.getAttribute("role"))) {
            resp.sendRedirect("index.jsp");
            return;
        }

        Student student = (Student) session.getAttribute("student");
        
        // Fetch all necessary data from DAOs
        List<Course> allCourses = courseDAO.listAll();
        Map<Integer, Teacher> assignments = courseDAO.getAssignments();
        Set<Integer> myCourseIds = regDAO.myCourseIds(student.getId());
        
        // ✔️ **MODIFICATION**: Fetch registration counts for all courses using the new method
        Map<Integer, Integer> registrationCounts = regDAO.getCourseRegistrationCounts();

        // Set attributes for the JSP
        req.setAttribute("student", student);
        req.setAttribute("allCourses", allCourses);
        req.setAttribute("assignments", assignments);
        req.setAttribute("myCourseIds", myCourseIds);
        req.setAttribute("registrationCounts", registrationCounts); // Pass the new counts map

        req.getRequestDispatcher("student_dashboard.jsp").forward(req, resp);
    }
}