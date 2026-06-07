package com.perpus.controller;

import com.perpus.dao.StudentDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/students/hapus")
public class HapusSiswaServlet extends HttpServlet {
    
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
            boolean deleted = studentDAO.deleteStudent(id);
            
            if (deleted) {
                response.sendRedirect(request.getContextPath() + "/students/data?success=Siswa berhasil dihapus");
            } else {
                response.sendRedirect(request.getContextPath() + "/students/data?error=Gagal menghapus siswa");
            }
        } catch (NumberFormatException | SQLException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/students/data?error=" + e.getMessage());
        }
    }
}