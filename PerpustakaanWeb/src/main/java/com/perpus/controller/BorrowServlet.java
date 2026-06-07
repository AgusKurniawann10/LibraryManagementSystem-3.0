package com.perpus.controller;

import com.perpus.dao.BookCopyDAO;
import com.perpus.dao.BookDAO;
import com.perpus.dao.BorrowingDAO;
import com.perpus.dao.StudentDAO;
import com.perpus.model.Book;
import com.perpus.model.Borrowing;
import com.perpus.model.Student;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Date;
import java.util.List;
import java.util.HashMap;
import java.util.Map;


@WebServlet("/borrowings/peminjaman")
public class BorrowServlet extends HttpServlet {
    
    private BookCopyDAO copyDAO = new BookCopyDAO();
    private BookDAO bookDAO = new BookDAO();
    private StudentDAO studentDAO = new StudentDAO();
    private BorrowingDAO borrowingDAO = new BorrowingDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            List<Book> books = bookDAO.getAllBooks();
            Map<Integer, Integer> availableCountMap = new HashMap<>();
            for (Book book : books) {
                int count = copyDAO.getAvailableCopiesCount(book.getId());
                availableCountMap.put(book.getId(), count);
            }
            request.setAttribute("books", books);
            request.setAttribute("availableCountMap", availableCountMap);
            request.getRequestDispatcher("/borrowings/peminjaman.jsp").forward(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(500);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String[] selectedCopies = request.getParameterValues("selectedCopies");
        String nis = request.getParameter("nis");
        
        if (selectedCopies == null || selectedCopies.length == 0 || nis == null || nis.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/borrowings/peminjaman?error=Pilih minimal satu buku dan masukkan NIS siswa");
            return;
        }
        
        try {
            Student student = studentDAO.getStudentByNis(nis);
            if (student == null) {
                response.sendRedirect(request.getContextPath() + "/borrowings/peminjaman?error=Siswa dengan NIS " + nis + " tidak ditemukan");
                return;
            }
            
            for (String copyId : selectedCopies) {
                if (!borrowingDAO.isBookCopyAvailable(copyId)) {
                    response.sendRedirect(request.getContextPath() + "/borrowings/peminjaman?error=Copy buku " + copyId + " sudah dipinjam");
                    return;
                }
                
                Borrowing borrowing = new Borrowing();
                borrowing.setCopyId(copyId);
                borrowing.setStudentNis(nis);
                borrowing.setBorrowDate(new Date());
                borrowing.setDueDate(new Date(System.currentTimeMillis() + (7 * 24 * 60 * 60 * 1000L)));
                borrowing.setStatus("Dipinjam");
                
                borrowingDAO.borrowBook(borrowing);
                copyDAO.updateCopyStatus(copyId, "Dipinjam");
            }
            
            response.sendRedirect(request.getContextPath() + "/history/riwayat?success=Peminjaman berhasil");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/borrowings/peminjaman?error=Terjadi kesalahan: " + e.getMessage());
        }
    }
}