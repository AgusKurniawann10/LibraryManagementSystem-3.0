package com.perpus.dao;

import com.perpus.koneksi.Koneksi;
import com.perpus.model.Borrowing;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class HistoryDAO {
    
    public List<Borrowing> getAllHistory() throws SQLException {
        List<Borrowing> histories = new ArrayList<>();
        String sql = "SELECT b.*, bc.barcode as copy_barcode, bc.book_id, bk.title as book_title, " +
                     "s.nama as student_name FROM borrowings b " +
                     "JOIN book_copies bc ON b.copy_id = bc.id " +
                     "JOIN books bk ON bc.book_id = bk.id " +
                     "LEFT JOIN students s ON b.student_nis = s.nis " +
                     "ORDER BY b.borrow_date DESC";
        
        try (Connection conn = Koneksi.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Borrowing history = new Borrowing();
                history.setId(rs.getInt("id"));
                history.setCopyId(rs.getString("copy_id"));
                history.setStudentNis(rs.getString("student_nis"));
                history.setBorrowDate(rs.getTimestamp("borrow_date"));
                history.setDueDate(rs.getTimestamp("due_date"));
                history.setReturnDate(rs.getTimestamp("return_date"));
                history.setStatus(rs.getString("status"));
                history.setLateFee(rs.getInt("late_fee"));
                history.setBookTitle(rs.getString("book_title"));
                history.setStudentName(rs.getString("student_name"));
                history.setCopyBarcode(rs.getString("copy_barcode"));
                histories.add(history);
            }
        }
        return histories;
    }
    
    public List<Borrowing> searchHistory(String keyword) throws SQLException {
        List<Borrowing> histories = new ArrayList<>();
        String sql = "SELECT b.*, bc.barcode as copy_barcode, bc.book_id, bk.title as book_title, " +
                     "s.nama as student_name FROM borrowings b " +
                     "JOIN book_copies bc ON b.copy_id = bc.id " +
                     "JOIN books bk ON bc.book_id = bk.id " +
                     "LEFT JOIN students s ON b.student_nis = s.nis " +
                     "WHERE bk.title LIKE ? OR s.nama LIKE ? OR s.nis LIKE ? " +
                     "ORDER BY b.borrow_date DESC";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            String searchPattern = "%" + keyword + "%";
            stmt.setString(1, searchPattern);
            stmt.setString(2, searchPattern);
            stmt.setString(3, searchPattern);
            
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Borrowing history = new Borrowing();
                history.setId(rs.getInt("id"));
                history.setCopyId(rs.getString("copy_id"));
                history.setStudentNis(rs.getString("student_nis"));
                history.setBorrowDate(rs.getTimestamp("borrow_date"));
                history.setDueDate(rs.getTimestamp("due_date"));
                history.setReturnDate(rs.getTimestamp("return_date"));
                history.setStatus(rs.getString("status"));
                history.setLateFee(rs.getInt("late_fee"));
                history.setBookTitle(rs.getString("book_title"));
                history.setStudentName(rs.getString("student_name"));
                history.setCopyBarcode(rs.getString("copy_barcode"));
                histories.add(history);
            }
        }
        return histories;
    }
    
    public boolean deleteHistory(int id) throws SQLException {
        String sql = "DELETE FROM borrowings WHERE id = ?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        }
    }
    
    public boolean deleteMultipleHistory(List<Integer> ids) throws SQLException {
        if (ids == null || ids.isEmpty()) return false;
        
        StringBuilder sql = new StringBuilder("DELETE FROM borrowings WHERE id IN (");
        for (int i = 0; i < ids.size(); i++) {
            if (i > 0) sql.append(",");
            sql.append("?");
        }
        sql.append(")");
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql.toString())) {
            
            for (int i = 0; i < ids.size(); i++) {
                stmt.setInt(i + 1, ids.get(i));
            }
            return stmt.executeUpdate() > 0;
        }
    }
    
    public Borrowing getHistoryById(int id) throws SQLException {
        String sql = "SELECT b.*, bc.barcode as copy_barcode, bc.book_id, bk.title as book_title, " +
                     "s.nama as student_name FROM borrowings b " +
                     "JOIN book_copies bc ON b.copy_id = bc.id " +
                     "JOIN books bk ON bc.book_id = bk.id " +
                     "LEFT JOIN students s ON b.student_nis = s.nis " +
                     "WHERE b.id = ?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                Borrowing history = new Borrowing();
                history.setId(rs.getInt("id"));
                history.setCopyId(rs.getString("copy_id"));
                history.setStudentNis(rs.getString("student_nis"));
                history.setBorrowDate(rs.getTimestamp("borrow_date"));
                history.setDueDate(rs.getTimestamp("due_date"));
                history.setReturnDate(rs.getTimestamp("return_date"));
                history.setStatus(rs.getString("status"));
                history.setLateFee(rs.getInt("late_fee"));
                history.setBookTitle(rs.getString("book_title"));
                history.setStudentName(rs.getString("student_name"));
                history.setCopyBarcode(rs.getString("copy_barcode"));
                return history;
            }
            return null;
        }
    }
}