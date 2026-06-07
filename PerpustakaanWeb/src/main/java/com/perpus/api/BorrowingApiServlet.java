package com.perpus.api;

import com.perpus.dao.BookCopyDAO;
import com.perpus.dao.BorrowingDAO;
import com.perpus.dao.StudentDAO;
import com.perpus.model.Borrowing;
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
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/api/borrowings/*")
public class BorrowingApiServlet extends HttpServlet {
    
    private BorrowingDAO borrowingDAO = new BorrowingDAO();
    private StudentDAO studentDAO = new StudentDAO();
    private BookCopyDAO copyDAO = new BookCopyDAO();
    
    // Helper: konversi Borrowing ke Map tanpa field sensitif
    private Map<String, Object> borrowingToMap(Borrowing b) {
        Map<String, Object> map = new HashMap<>();
        map.put("id", b.getId());
        map.put("copyId", b.getCopyId());
        map.put("borrowDate", b.getBorrowDate());
        map.put("dueDate", b.getDueDate());
        map.put("returnDate", b.getReturnDate());
        map.put("status", b.getStatus());
        map.put("lateFee", b.getLateFee());
        map.put("bookTitle", b.getBookTitle());
        map.put("copyBarcode", b.getCopyBarcode());
        // studentNis dan studentName sengaja tidak dimasukkan
        return map;
    }
    
    private List<Map<String, Object>> convertBorrowings(List<Borrowing> list) {
        List<Map<String, Object>> result = new ArrayList<>();
        for (Borrowing b : list) {
            result.add(borrowingToMap(b));
        }
        return result;
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String pathInfo = request.getPathInfo();
        
        try {
            if (pathInfo == null || pathInfo.equals("/")) {
                List<Borrowing> borrowings = borrowingDAO.getActiveBorrowings();
                JsonUtil.sendJson(response, convertBorrowings(borrowings));
            } else if (pathInfo.equals("/history")) {
                List<Borrowing> histories = borrowingDAO.getBorrowingHistory();
                JsonUtil.sendJson(response, convertBorrowings(histories));
            } else if (pathInfo.startsWith("/student/")) {
                String nis = pathInfo.substring(9);
                List<Borrowing> borrowings = borrowingDAO.getBorrowingByStudentNis(nis);
                JsonUtil.sendJson(response, convertBorrowings(borrowings));
            } else {
                JsonUtil.sendError(response, 404, "Endpoint tidak ditemukan");
            }
        } catch (SQLException e) {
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
            @SuppressWarnings("unchecked")
            Map<String, Object> requestMap = JsonUtil.fromJson(sb.toString(), Map.class);
            
            String nis = (String) requestMap.get("nis");
            String copyId = (String) requestMap.get("copyId");
            
            if (nis == null || copyId == null) {
                JsonUtil.sendError(response, 400, "NIS dan Copy ID diperlukan");
                return;
            }
            
            Student student = studentDAO.getStudentByNis(nis);
            if (student == null) {
                JsonUtil.sendError(response, 404, "Siswa dengan NIS " + nis + " tidak ditemukan");
                return;
            }
            
            if (!borrowingDAO.isBookCopyAvailable(copyId)) {
                JsonUtil.sendError(response, 400, "Copy buku sudah dipinjam");
                return;
            }
            
            Borrowing borrowing = new Borrowing();
            borrowing.setCopyId(copyId);
            borrowing.setStudentNis(nis);
            borrowing.setBorrowDate(new Date());
            borrowing.setDueDate(new Date(System.currentTimeMillis() + (7 * 24 * 60 * 60 * 1000L)));
            borrowing.setStatus("Dipinjam");
            
            boolean success = borrowingDAO.borrowBook(borrowing);
            
            if (success) {
                copyDAO.updateCopyStatus(copyId, "Dipinjam");
                
                Map<String, Object> result = new HashMap<>();
                result.put("success", true);
                result.put("message", "Buku berhasil dipinjam");
                result.put("borrowing", borrowingToMap(borrowing));
                JsonUtil.sendJson(response, result);
            } else {
                JsonUtil.sendError(response, 400, "Gagal meminjam buku");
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
        
        if (pathInfo == null || pathInfo.equals("/") || pathInfo.equals("")) {
            JsonUtil.sendError(response, 400, "Copy ID diperlukan");
            return;
        }
        
        String copyId = pathInfo.startsWith("/") ? pathInfo.substring(1) : pathInfo;
        
        if (copyId.isEmpty()) {
            JsonUtil.sendError(response, 400, "Copy ID tidak boleh kosong");
            return;
        }
        
        try {
            Borrowing activeBorrowing = borrowingDAO.getActiveBorrowingByCopyId(copyId);
            if (activeBorrowing == null) {
                JsonUtil.sendError(response, 404, "Tidak ada peminjaman aktif untuk copy ini");
                return;
            }
            
            Date dueDate = activeBorrowing.getDueDate();
            Date now = new Date();
            int lateFee = 0;
            
            if (now.after(dueDate)) {
                long diff = now.getTime() - dueDate.getTime();
                long daysLate = diff / (24 * 60 * 60 * 1000);
                if (daysLate > 0) {
                    lateFee = (int) (daysLate * 1000);
                }
            }
            
            boolean success = borrowingDAO.returnBook(copyId, lateFee);
            
            if (success) {
                copyDAO.updateCopyStatus(copyId, "Tersedia");
                
                Map<String, Object> result = new HashMap<>();
                result.put("success", true);
                result.put("message", "Buku berhasil dikembalikan");
                result.put("lateFee", lateFee);
                JsonUtil.sendJson(response, result);
            } else {
                JsonUtil.sendError(response, 400, "Gagal mengembalikan buku");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            JsonUtil.sendError(response, 500, e.getMessage());
        }
    }
}