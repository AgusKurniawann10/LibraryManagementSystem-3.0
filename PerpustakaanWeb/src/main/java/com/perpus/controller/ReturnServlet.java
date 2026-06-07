package com.perpus.controller;

import com.perpus.dao.BookCopyDAO;
import com.perpus.dao.BorrowingDAO;
import com.perpus.model.Borrowing;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Date;
import java.util.List;

@WebServlet("/borrowings/pengembalian")
public class ReturnServlet extends HttpServlet {
    
    private BorrowingDAO borrowingDAO = new BorrowingDAO();
    private BookCopyDAO copyDAO = new BookCopyDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            List<Borrowing> activeBorrowings = borrowingDAO.getActiveBorrowings();
            request.setAttribute("activeBorrowings", activeBorrowings);
            request.getRequestDispatcher("/borrowings/pengembalian.jsp").forward(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(500);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String copyId = request.getParameter("copyId");
        
        try {
            Borrowing borrowing = borrowingDAO.getActiveBorrowingByCopyId(copyId);
            if (borrowing != null) {
                Date dueDate = borrowing.getDueDate();
                Date now = new Date();
                int lateFee = 0;
                if (now.after(dueDate)) {
                    long diff = now.getTime() - dueDate.getTime();
                    long daysLate = diff / (24 * 60 * 60 * 1000);
                    if (daysLate > 0) {
                        lateFee = (int) (daysLate * 1000);
                    }
                }
                
                borrowingDAO.returnBook(copyId, lateFee);
                copyDAO.updateCopyStatus(copyId, "Tersedia");
            }
            response.sendRedirect(request.getContextPath() + "/history/riwayat?success=Pengembalian berhasil");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/borrowings/pengembalian?error=Gagal mengembalikan");
        }
    }
}