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

@WebServlet("/students/edit")
public class EditSiswaServlet extends HttpServlet {
    
    private StudentDAO studentDAO = new StudentDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        
        if (idParam == null || idParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/students/data?error=ID siswa tidak ditemukan");
            return;
        }
        
        try {
            int id = Integer.parseInt(idParam);
            Student student = studentDAO.getStudentById(id);
            
            if (student != null) {
                request.setAttribute("student", student);
                request.getRequestDispatcher("/students/editSiswa.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/students/data?error=Siswa tidak ditemukan");
            }
        } catch (NumberFormatException | SQLException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/students/data?error=" + e.getMessage());
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        String nis = request.getParameter("nis");
        String nama = request.getParameter("nama");
        String jurusan = request.getParameter("jurusan");
        
        if (idParam == null || nis == null || nama == null) {
            response.sendRedirect(request.getContextPath() + "/students/data?error=Data tidak lengkap");
            return;
        }
        
        try {
            int id = Integer.parseInt(idParam);
            
            // Check if NIS already exists for another student
            Student existingStudent = studentDAO.getStudentByNis(nis);
            if (existingStudent != null && existingStudent.getId() != id) {
                request.setAttribute("error", "NIS sudah digunakan oleh siswa lain");
                request.setAttribute("student", new Student(id, nis, nama, jurusan));
                request.getRequestDispatcher("/students/editSiswa.jsp").forward(request, response);
                return;
            }
            
            Student student = new Student(id, nis, nama, jurusan);
            boolean updated = studentDAO.updateStudent(student);
            
            if (updated) {
                response.sendRedirect(request.getContextPath() + "/students/data?success=Siswa berhasil diupdate");
            } else {
                request.setAttribute("error", "Gagal mengupdate siswa");
                request.setAttribute("student", student);
                request.getRequestDispatcher("/students/editSiswa.jsp").forward(request, response);
            }
        } catch (NumberFormatException | SQLException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/students/data?error=" + e.getMessage());
        }
    }
}