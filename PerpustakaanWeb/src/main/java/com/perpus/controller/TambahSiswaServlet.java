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

@WebServlet("/students/tambah")
public class TambahSiswaServlet extends HttpServlet {
    
    private StudentDAO studentDAO = new StudentDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("/students/tambahSiswa.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String nis = request.getParameter("nis");
        String nama = request.getParameter("nama");
        String jurusan = request.getParameter("jurusan");
        
        if (nis == null || nis.trim().isEmpty() || nama == null || nama.trim().isEmpty()) {
            request.setAttribute("error", "NIS dan Nama harus diisi");
            request.getRequestDispatcher("/students/tambahSiswa.jsp").forward(request, response);
            return;
        }
        
        try {
            if (studentDAO.isNisExists(nis)) {
                request.setAttribute("error", "NIS " + nis + " sudah terdaftar");
                request.getRequestDispatcher("/students/tambahSiswa.jsp").forward(request, response);
                return;
            }
            
            Student student = new Student();
            student.setNis(nis);
            student.setNama(nama);
            student.setJurusan(jurusan);
            
            boolean added = studentDAO.addStudent(student);
            
            if (added) {
                response.sendRedirect(request.getContextPath() + "/students/data?success=Siswa berhasil ditambahkan");
            } else {
                request.setAttribute("error", "Gagal menambahkan siswa");
                request.getRequestDispatcher("/students/tambahSiswa.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Terjadi kesalahan: " + e.getMessage());
            request.getRequestDispatcher("/students/tambahSiswa.jsp").forward(request, response);
        }
    }
}