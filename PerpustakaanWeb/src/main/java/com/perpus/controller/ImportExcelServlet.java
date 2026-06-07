package com.perpus.controller;

import com.perpus.dao.StudentDAO;
import com.perpus.model.Student;
import com.perpus.util.ExcelImporter;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.IOException;
import java.util.List;

@WebServlet("/students/import")
@MultipartConfig(maxFileSize = 1024 * 1024 * 10) // 10 MB
public class ImportExcelServlet extends HttpServlet {

    private StudentDAO studentDAO = new StudentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/students/importExcel.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Part filePart = request.getPart("excelFile");
        if (filePart == null || filePart.getSize() == 0) {
            request.setAttribute("error", "Silakan pilih file Excel terlebih dahulu");
            request.getRequestDispatcher("/students/importExcel.jsp").forward(request, response);
            return;
        }

        try {
            List<Student> students = ExcelImporter.importStudents(filePart.getInputStream());
            int successCount = 0;
            int duplicateCount = 0;

            for (Student student : students) {
                if (studentDAO.addStudent(student)) {
                    successCount++;
                } else {
                    duplicateCount++;
                }
            }

            request.setAttribute("success", "Import selesai! " + successCount + " siswa berhasil ditambahkan. " + duplicateCount + " duplikat (NIS sudah ada).");
            request.getRequestDispatcher("/students/importExcel.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Gagal import Excel: " + e.getMessage());
            request.getRequestDispatcher("/students/importExcel.jsp").forward(request, response);
        }
    }
}