package com.perpus.controller;

import com.perpus.dao.BookDAO;
import com.perpus.model.Book;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/books/search")
public class SearchBukuServlet extends HttpServlet {
    
    private BookDAO bookDAO = new BookDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String keyword = request.getParameter("keyword");
        
        try {
            List<Book> books;
            if (keyword != null && !keyword.trim().isEmpty()) {
                books = bookDAO.searchBooks(keyword);
                request.setAttribute("keyword", keyword);
            } else {
                books = bookDAO.getAllBooks();
            }
            
            request.setAttribute("books", books);
            request.getRequestDispatcher("/books/dataBuku.jsp").forward(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(500);
        }
    }
}