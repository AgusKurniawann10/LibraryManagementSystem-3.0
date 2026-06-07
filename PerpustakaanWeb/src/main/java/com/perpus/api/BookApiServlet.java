package com.perpus.api;

import com.perpus.dao.BookDAO;
import com.perpus.dao.BookCopyDAO;
import com.perpus.model.Book;
import com.perpus.model.BookCopy;
import com.perpus.util.JsonUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.BufferedReader;
import java.io.IOException;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/api/books/*")
public class BookApiServlet extends HttpServlet {

    private BookDAO bookDAO = new BookDAO();
    private BookCopyDAO copyDAO = new BookCopyDAO();

    // HANYA SATU method doGet
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String pathInfo = request.getPathInfo();

        try {
            // 1. GET all books: /api/books/
            if (pathInfo == null || pathInfo.equals("/")) {
                List<Book> books = bookDAO.getAllBooks();
                for (Book book : books) {
                    List<BookCopy> copies = copyDAO.getCopiesByBookId(book.getId());
                    book.setCopies(copies);
                }
                JsonUtil.sendJson(response, books);
                return;
            }

            // 2. GET copies by bookId: /api/books/123/copies
            if (pathInfo.matches("/\\d+/copies")) {
                String[] parts = pathInfo.split("/");
                int bookId = Integer.parseInt(parts[1]);
                List<BookCopy> copies = copyDAO.getCopiesByBookId(bookId);
                JsonUtil.sendJson(response, copies);
                return;
            }

            // 3. GET book by ID: /api/books/123
            String idStr = pathInfo.substring(1);
            if (idStr.matches("\\d+")) {
                int id = Integer.parseInt(idStr);
                Book book = bookDAO.getBookById(id);
                if (book != null) {
                    List<BookCopy> copies = copyDAO.getCopiesByBookId(id);
                    book.setCopies(copies);
                    JsonUtil.sendJson(response, book);
                } else {
                    JsonUtil.sendError(response, 404, "Buku tidak ditemukan");
                }
                return;
            }

            JsonUtil.sendError(response, 404, "Endpoint tidak ditemukan");

        } catch (SQLException | NumberFormatException e) {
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
            Book book = JsonUtil.fromJson(sb.toString(), Book.class);
            boolean success = bookDAO.addBook(book);

            if (success) {
                Map<String, Object> result = new HashMap<>();
                result.put("success", true);
                result.put("message", "Buku berhasil ditambahkan");
                result.put("book", book);
                JsonUtil.sendJson(response, result);
            } else {
                JsonUtil.sendError(response, 400, "Gagal menambahkan buku");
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
        if (pathInfo == null || pathInfo.equals("/")) {
            JsonUtil.sendError(response, 400, "ID buku diperlukan");
            return;
        }

        StringBuilder sb = new StringBuilder();
        BufferedReader reader = request.getReader();
        String line;
        while ((line = reader.readLine()) != null) {
            sb.append(line);
        }

        try {
            int id = Integer.parseInt(pathInfo.substring(1));
            Book book = JsonUtil.fromJson(sb.toString(), Book.class);
            book.setId(id);

            boolean success = bookDAO.updateBook(book);
            if (success) {
                Map<String, Object> result = new HashMap<>();
                result.put("success", true);
                result.put("message", "Buku berhasil diupdate");
                result.put("book", book);
                JsonUtil.sendJson(response, result);
            } else {
                JsonUtil.sendError(response, 400, "Gagal mengupdate buku");
            }
        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
            JsonUtil.sendError(response, 500, e.getMessage());
        }
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String pathInfo = request.getPathInfo();
        if (pathInfo == null || pathInfo.equals("/")) {
            JsonUtil.sendError(response, 400, "ID buku diperlukan");
            return;
        }

        try {
            int id = Integer.parseInt(pathInfo.substring(1));
            boolean success = bookDAO.deleteBook(id);

            if (success) {
                Map<String, Object> result = new HashMap<>();
                result.put("success", true);
                result.put("message", "Buku berhasil dihapus");
                JsonUtil.sendJson(response, result);
            } else {
                JsonUtil.sendError(response, 404, "Buku tidak ditemukan");
            }
        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
            JsonUtil.sendError(response, 500, e.getMessage());
        }
    }
}