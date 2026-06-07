package com.perpus.dao;

import com.perpus.koneksi.Koneksi;
import com.perpus.model.Borrowing;

import java.sql.*;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;

public class BorrowingDAO {
    
    public boolean borrowBook(Borrowing borrowing) throws SQLException {
        String sql = "INSERT INTO borrowings (copy_id, student_nis, borrow_date, due_date, status) " +
                     "VALUES (?, ?, ?, ?, ?)";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, borrowing.getCopyId());
            stmt.setString(2, borrowing.getStudentNis());
            stmt.setTimestamp(3, new Timestamp(borrowing.getBorrowDate().getTime()));
            stmt.setTimestamp(4, new Timestamp(borrowing.getDueDate().getTime()));
            stmt.setString(5, borrowing.getStatus());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    public boolean returnBook(String copyId, int lateFee) throws SQLException {
        String sql = "UPDATE borrowings SET return_date = ?, status = ?, late_fee = ? " +
                     "WHERE copy_id = ? AND status = 'Dipinjam'";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setTimestamp(1, new Timestamp(System.currentTimeMillis()));
            stmt.setString(2, "Dikembalikan");
            stmt.setInt(3, lateFee);
            stmt.setString(4, copyId);
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    public List<Borrowing> getActiveBorrowings() throws SQLException {
        List<Borrowing> borrowings = new ArrayList<>();
        String sql = "SELECT b.*, bc.barcode as copy_barcode, bc.book_id, bk.title as book_title, " +
                     "s.nama as student_name FROM borrowings b " +
                     "JOIN book_copies bc ON b.copy_id = bc.id " +
                     "JOIN books bk ON bc.book_id = bk.id " +
                     "LEFT JOIN students s ON b.student_nis = s.nis " +
                     "WHERE b.status = 'Dipinjam' ORDER BY b.borrow_date DESC";
        
        try (Connection conn = Koneksi.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Borrowing borrowing = new Borrowing();
                borrowing.setId(rs.getInt("id"));
                borrowing.setCopyId(rs.getString("copy_id"));
                borrowing.setStudentNis(rs.getString("student_nis"));
                borrowing.setBorrowDate(rs.getTimestamp("borrow_date"));
                borrowing.setDueDate(rs.getTimestamp("due_date"));
                borrowing.setReturnDate(rs.getTimestamp("return_date"));
                borrowing.setStatus(rs.getString("status"));
                borrowing.setLateFee(rs.getInt("late_fee"));
                borrowing.setBookTitle(rs.getString("book_title"));
                borrowing.setStudentName(rs.getString("student_name"));
                borrowing.setCopyBarcode(rs.getString("copy_barcode"));
                borrowings.add(borrowing);
            }
        }
        return borrowings;
    }
    
    public List<Borrowing> getBorrowingHistory() throws SQLException {
        List<Borrowing> borrowings = new ArrayList<>();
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
                Borrowing borrowing = new Borrowing();
                borrowing.setId(rs.getInt("id"));
                borrowing.setCopyId(rs.getString("copy_id"));
                borrowing.setStudentNis(rs.getString("student_nis"));
                borrowing.setBorrowDate(rs.getTimestamp("borrow_date"));
                borrowing.setDueDate(rs.getTimestamp("due_date"));
                borrowing.setReturnDate(rs.getTimestamp("return_date"));
                borrowing.setStatus(rs.getString("status"));
                borrowing.setLateFee(rs.getInt("late_fee"));
                borrowing.setBookTitle(rs.getString("book_title"));
                borrowing.setStudentName(rs.getString("student_name"));
                borrowing.setCopyBarcode(rs.getString("copy_barcode"));
                borrowings.add(borrowing);
            }
        }
        return borrowings;
    }
    
    public List<Borrowing> getBorrowingByStudentNis(String nis) throws SQLException {
        List<Borrowing> borrowings = new ArrayList<>();
        String sql = "SELECT b.*, bc.barcode as copy_barcode, bc.book_id, bk.title as book_title, " +
                     "s.nama as student_name FROM borrowings b " +
                     "JOIN book_copies bc ON b.copy_id = bc.id " +
                     "JOIN books bk ON bc.book_id = bk.id " +
                     "LEFT JOIN students s ON b.student_nis = s.nis " +
                     "WHERE b.student_nis = ? ORDER BY b.borrow_date DESC";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, nis);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Borrowing borrowing = new Borrowing();
                borrowing.setId(rs.getInt("id"));
                borrowing.setCopyId(rs.getString("copy_id"));
                borrowing.setStudentNis(rs.getString("student_nis"));
                borrowing.setBorrowDate(rs.getTimestamp("borrow_date"));
                borrowing.setDueDate(rs.getTimestamp("due_date"));
                borrowing.setReturnDate(rs.getTimestamp("return_date"));
                borrowing.setStatus(rs.getString("status"));
                borrowing.setLateFee(rs.getInt("late_fee"));
                borrowing.setBookTitle(rs.getString("book_title"));
                borrowing.setStudentName(rs.getString("student_name"));
                borrowing.setCopyBarcode(rs.getString("copy_barcode"));
                borrowings.add(borrowing);
            }
        }
        return borrowings;
    }
    
    public boolean isBookCopyAvailable(String copyId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM borrowings WHERE copy_id = ? AND status = 'Dipinjam'";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, copyId);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) == 0;
            }
            return true;
        }
    }
    
    public Borrowing getActiveBorrowingByCopyId(String copyId) throws SQLException {
        String sql = "SELECT b.*, bc.barcode as copy_barcode, bc.book_id, bk.title as book_title, " +
                     "s.nama as student_name FROM borrowings b " +
                     "JOIN book_copies bc ON b.copy_id = bc.id " +
                     "JOIN books bk ON bc.book_id = bk.id " +
                     "LEFT JOIN students s ON b.student_nis = s.nis " +
                     "WHERE b.copy_id = ? AND b.status = 'Dipinjam'";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, copyId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                Borrowing borrowing = new Borrowing();
                borrowing.setId(rs.getInt("id"));
                borrowing.setCopyId(rs.getString("copy_id"));
                borrowing.setStudentNis(rs.getString("student_nis"));
                borrowing.setBorrowDate(rs.getTimestamp("borrow_date"));
                borrowing.setDueDate(rs.getTimestamp("due_date"));
                borrowing.setReturnDate(rs.getTimestamp("return_date"));
                borrowing.setStatus(rs.getString("status"));
                borrowing.setLateFee(rs.getInt("late_fee"));
                borrowing.setBookTitle(rs.getString("book_title"));
                borrowing.setStudentName(rs.getString("student_name"));
                borrowing.setCopyBarcode(rs.getString("copy_barcode"));
                return borrowing;
            }
            return null;
        }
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
        String sql = "DELETE FROM borrowings WHERE id IN (" + 
                     String.join(",", ids.stream().map(String::valueOf).toArray(String[]::new)) + ")";
        
        try (Connection conn = Koneksi.getConnection();
             Statement stmt = conn.createStatement()) {
            return stmt.executeUpdate(sql) > 0;
        }
    }
    
    public List<Borrowing> searchHistory(String keyword) throws SQLException {
        List<Borrowing> borrowings = new ArrayList<>();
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
                Borrowing borrowing = new Borrowing();
                borrowing.setId(rs.getInt("id"));
                borrowing.setCopyId(rs.getString("copy_id"));
                borrowing.setStudentNis(rs.getString("student_nis"));
                borrowing.setBorrowDate(rs.getTimestamp("borrow_date"));
                borrowing.setDueDate(rs.getTimestamp("due_date"));
                borrowing.setReturnDate(rs.getTimestamp("return_date"));
                borrowing.setStatus(rs.getString("status"));
                borrowing.setLateFee(rs.getInt("late_fee"));
                borrowing.setBookTitle(rs.getString("book_title"));
                borrowing.setStudentName(rs.getString("student_name"));
                borrowing.setCopyBarcode(rs.getString("copy_barcode"));
                borrowings.add(borrowing);
            }
        }
        return borrowings;
    }
    
 // Di BorrowingDAO.java, ubah method calculateLateFee menjadi:

    public int calculateLateFee(java.util.Date dueDate) {
        if (dueDate == null) return 0;
        java.util.Date now = new java.util.Date();
        if (now.after(dueDate)) {
            long diff = now.getTime() - dueDate.getTime();
            long daysLate = diff / (24 * 60 * 60 * 1000);
            if (daysLate > 0) {
                return (int) (daysLate * 1000); // Rp 1000 per day
            }
        }
        return 0;
    }

    // Hapus method calculateLateFee dengan parameter java.sql.Date jika ada
}