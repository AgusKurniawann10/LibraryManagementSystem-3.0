package com.perpus.api;

import com.perpus.dao.StudentDAO;
import com.perpus.model.Student;
import com.perpus.util.JsonUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.BufferedReader;
import java.io.IOException;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/api/students/*")
public class StudentApiServlet extends HttpServlet {
    
    private StudentDAO studentDAO = new StudentDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String pathInfo = request.getPathInfo();
        
        try {
            if (pathInfo == null || pathInfo.equals("/")) {
                // Get all students
                List<Student> students = studentDAO.getAllStudents();
                JsonUtil.sendJson(response, students);
            } else {
                // Get student by NIS or ID
                String param = pathInfo.substring(1);
                
                // Check if it's NIS (contains letters) or ID (digits only)
                if (param.matches("\\d+")) {
                    int id = Integer.parseInt(param);
                    Student student = studentDAO.getStudentById(id);
                    if (student != null) {
                        JsonUtil.sendJson(response, student);
                    } else {
                        JsonUtil.sendError(response, 404, "Siswa tidak ditemukan");
                    }
                } else {
                    Student student = studentDAO.getStudentByNis(param);
                    if (student != null) {
                        JsonUtil.sendJson(response, student);
                    } else {
                        JsonUtil.sendError(response, 404, "Siswa dengan NIS " + param + " tidak ditemukan");
                    }
                }
            }
        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
            JsonUtil.sendError(response, 500, e.getMessage());
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        StringBuilder sb = new StringBuilder();
        BufferedReader reader = request.getReader();
        String line;
        while ((line = reader.readLine()) != null) {
            sb.append(line);
        }
        
        try {
            Student student = JsonUtil.fromJson(sb.toString(), Student.class);
            
            if (studentDAO.isNisExists(student.getNis())) {
                JsonUtil.sendError(response, 400, "NIS sudah terdaftar");
                return;
            }
            
            boolean success = studentDAO.addStudent(student);
            
            if (success) {
                Map<String, Object> result = new HashMap<>();
                result.put("success", true);
                result.put("message", "Siswa berhasil ditambahkan");
                result.put("student", student);
                JsonUtil.sendJson(response, result);
            } else {
                JsonUtil.sendError(response, 400, "Gagal menambahkan siswa");
            }
        } catch (Exception e) {
            e.printStackTrace();
            JsonUtil.sendError(response, 500, e.getMessage());
        }
    }
    
    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String pathInfo = request.getPathInfo();
        if (pathInfo == null || pathInfo.equals("/")) {
            JsonUtil.sendError(response, 400, "ID siswa diperlukan");
            return;
        }
        
        StringBuilder sb = new StringBuilder();
        BufferedReader reader = request.getReader();
        String line;
        while ((line = reader.readLine()) != null) {
            sb.append(line);
        }
        
        try {
            int id = Integer.parseInt(pathInfo.substring(1));
            Student student = JsonUtil.fromJson(sb.toString(), Student.class);
            student.setId(id);
            
            // Check if NIS already exists for another student
            Student existingStudent = studentDAO.getStudentByNis(student.getNis());
            if (existingStudent != null && existingStudent.getId() != id) {
                JsonUtil.sendError(response, 400, "NIS sudah digunakan oleh siswa lain");
                return;
            }
            
            boolean success = studentDAO.updateStudent(student);
            if (success) {
                Map<String, Object> result = new HashMap<>();
                result.put("success", true);
                result.put("message", "Siswa berhasil diupdate");
                result.put("student", student);
                JsonUtil.sendJson(response, result);
            } else {
                JsonUtil.sendError(response, 400, "Gagal mengupdate siswa");
            }
        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
            JsonUtil.sendError(response, 500, e.getMessage());
        }
    }
    
    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String pathInfo = request.getPathInfo();
        if (pathInfo == null || pathInfo.equals("/")) {
            JsonUtil.sendError(response, 400, "ID siswa diperlukan");
            return;
        }
        
        try {
            int id = Integer.parseInt(pathInfo.substring(1));
            boolean success = studentDAO.deleteStudent(id);
            
            if (success) {
                Map<String, Object> result = new HashMap<>();
                result.put("success", true);
                result.put("message", "Siswa berhasil dihapus");
                JsonUtil.sendJson(response, result);
            } else {
                JsonUtil.sendError(response, 404, "Siswa tidak ditemukan");
            }
        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
            JsonUtil.sendError(response, 500, e.getMessage());
        }
    }
}