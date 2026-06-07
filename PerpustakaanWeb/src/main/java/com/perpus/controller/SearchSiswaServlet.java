package com.perpus.controller;

import com.perpus.dao.StudentDAO;
import com.perpus.model.Student;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/students/search")
public class SearchSiswaServlet extends HttpServlet {
    
    private StudentDAO studentDAO = new StudentDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String keyword = request.getParameter("keyword");
        String nis = request.getParameter("nis");
        
        try {
            List<Student> students;
            
            if (nis != null && !nis.trim().isEmpty()) {
                // Search by exact NIS
                Student student = studentDAO.getStudentByNis(nis);
                if (student != null) {
                    students = List.of(student);
                } else {
                    students = List.of();
                }
                request.setAttribute("searchNis", nis);
            } else if (keyword != null && !keyword.trim().isEmpty()) {
                students = studentDAO.searchStudents(keyword);
                request.setAttribute("keyword", keyword);
            } else {
                students = studentDAO.getAllStudents();
            }
            
            request.setAttribute("students", students);
            request.getRequestDispatcher("/students/dataSiswa.jsp").forward(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(500);
        }
    }
}