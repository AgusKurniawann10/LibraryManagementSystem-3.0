package com.perpus.dao;

import com.perpus.koneksi.Koneksi;
import com.perpus.model.Student;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {
    
    public boolean addStudent(Student student) throws SQLException {
        String sql = "INSERT INTO students (nis, nama, jurusan) VALUES (?, ?, ?)";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, student.getNis());
            stmt.setString(2, student.getNama());
            stmt.setString(3, student.getJurusan());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    public List<Student> getAllStudents() throws SQLException {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT * FROM students ORDER BY nama";
        
        try (Connection conn = Koneksi.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Student student = new Student();
                student.setId(rs.getInt("id"));
                student.setNis(rs.getString("nis"));
                student.setNama(rs.getString("nama"));
                student.setJurusan(rs.getString("jurusan"));
                students.add(student);
            }
        }
        return students;
    }
    
    public Student getStudentByNis(String nis) throws SQLException {
        String sql = "SELECT * FROM students WHERE nis = ?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, nis);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                Student student = new Student();
                student.setId(rs.getInt("id"));
                student.setNis(rs.getString("nis"));
                student.setNama(rs.getString("nama"));
                student.setJurusan(rs.getString("jurusan"));
                return student;
            }
            return null;
        }
    }
    
    public Student getStudentById(int id) throws SQLException {
        String sql = "SELECT * FROM students WHERE id = ?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                Student student = new Student();
                student.setId(rs.getInt("id"));
                student.setNis(rs.getString("nis"));
                student.setNama(rs.getString("nama"));
                student.setJurusan(rs.getString("jurusan"));
                return student;
            }
            return null;
        }
    }
    
    public boolean updateStudent(Student student) throws SQLException {
        String sql = "UPDATE students SET nis = ?, nama = ?, jurusan = ? WHERE id = ?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, student.getNis());
            stmt.setString(2, student.getNama());
            stmt.setString(3, student.getJurusan());
            stmt.setInt(4, student.getId());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    public boolean deleteStudent(int id) throws SQLException {
        String sql = "DELETE FROM students WHERE id = ?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        }
    }
    
    public boolean deleteStudentByNis(String nis) throws SQLException {
        String sql = "DELETE FROM students WHERE nis = ?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, nis);
            return stmt.executeUpdate() > 0;
        }
    }
    
    public List<Student> searchStudents(String keyword) throws SQLException {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT * FROM students WHERE nis LIKE ? OR nama LIKE ? OR jurusan LIKE ?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            String searchPattern = "%" + keyword + "%";
            stmt.setString(1, searchPattern);
            stmt.setString(2, searchPattern);
            stmt.setString(3, searchPattern);
            
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Student student = new Student();
                student.setId(rs.getInt("id"));
                student.setNis(rs.getString("nis"));
                student.setNama(rs.getString("nama"));
                student.setJurusan(rs.getString("jurusan"));
                students.add(student);
            }
        }
        return students;
    }
    
    public boolean isNisExists(String nis) throws SQLException {
        String sql = "SELECT COUNT(*) FROM students WHERE nis = ?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, nis);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            return false;
        }
    }
    
    public int getStudentCount() throws SQLException {
        String sql = "SELECT COUNT(*) FROM students";
        
        try (Connection conn = Koneksi.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
            return 0;
        }
    }
}