package com.perpus.controller;

import com.perpus.dao.BookDAO;
import com.perpus.dao.BookCopyDAO;
import com.perpus.model.Book;
import com.perpus.model.BookCopy;
import com.perpus.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/books/data")
public class DataBukuServlet extends HttpServlet {
    
    private BookDAO bookDAO = new BookDAO();
    private BookCopyDAO copyDAO = new BookCopyDAO();
    
    private void createDummySession(HttpServletRequest request) {
        HttpSession session = request.getSession(true);
        if (session.getAttribute("user") == null) {
            User dummyUser = new User();
            dummyUser.setId(1);
            dummyUser.setUsername("admin");
            dummyUser.setNamaLengkap("Administrator");
            dummyUser.setRole("admin");
            session.setAttribute("user", dummyUser);
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        createDummySession(request);
        
        try {
            List<Book> books = bookDAO.getAllBooks();
            for (Book book : books) {
                List<BookCopy> copies = copyDAO.getCopiesByBookId(book.getId());
                book.setCopies(copies);
            }
            request.setAttribute("books", books);
            request.getRequestDispatcher("/books/dataBuku.jsp").forward(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(500);
        }
    }
}