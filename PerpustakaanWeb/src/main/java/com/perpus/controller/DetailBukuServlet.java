package com.perpus.controller;

import com.perpus.dao.BookDAO;
import com.perpus.dao.BookCopyDAO;
import com.perpus.model.Book;
import com.perpus.model.BookCopy;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/books/detail")
public class DetailBukuServlet extends HttpServlet {
    
    private BookDAO bookDAO = new BookDAO();
    private BookCopyDAO copyDAO = new BookCopyDAO();
    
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
            Book book = bookDAO.getBookById(id);
            
            if (book != null) {
                List<BookCopy> copies = copyDAO.getCopiesByBookId(id);
                book.setCopies(copies);
                request.setAttribute("book", book);
                request.getRequestDispatcher("/books/detailBuku.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/books/data?error=Buku tidak ditemukan");
            }
        } catch (NumberFormatException | SQLException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/books/data?error=" + e.getMessage());
        }
    }
}