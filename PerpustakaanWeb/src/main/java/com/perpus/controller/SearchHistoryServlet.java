package com.perpus.controller;

import com.perpus.dao.HistoryDAO;
import com.perpus.model.Borrowing;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/history/search")
public class SearchHistoryServlet extends HttpServlet {
    
    private HistoryDAO historyDAO = new HistoryDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String keyword = request.getParameter("keyword");
        
        try {
            List<Borrowing> histories;
            if (keyword != null && !keyword.trim().isEmpty()) {
                histories = historyDAO.searchHistory(keyword);
                request.setAttribute("keyword", keyword);
            } else {
                histories = historyDAO.getAllHistory();
            }
            
            request.setAttribute("histories", histories);
            request.getRequestDispatcher("/history/riwayat.jsp").forward(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(500);
        }
    }
}