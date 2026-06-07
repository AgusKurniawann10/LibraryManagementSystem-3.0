package com.perpus.controller;

import com.perpus.dao.BookDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/books/hapus")
public class HapusBukuServlet extends HttpServlet {
    
    private BookDAO bookDAO = new BookDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        
        if (idParam == null || idParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/books/data?error=ID buku tidak ditemukan");
            return;
        }
        
        try {
            int id = Integer.parseInt(idParam);
            boolean deleted = bookDAO.deleteBook(id);
            
            if (deleted) {
                response.sendRedirect(request.getContextPath() + "/books/data?success=Buku berhasil dihapus");
            } else {
                response.sendRedirect(request.getContextPath() + "/books/data?error=Gagal menghapus buku");
            }
        } catch (NumberFormatException | SQLException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/books/data?error=" + e.getMessage());
        }
    }
}