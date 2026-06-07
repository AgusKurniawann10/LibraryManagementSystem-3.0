package com.perpus.controller;

import com.perpus.dao.HistoryDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/history/deleteMultiple")
public class DeleteHistoryServlet extends HttpServlet {
    
    private HistoryDAO historyDAO = new HistoryDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String[] deleteIds = request.getParameterValues("deleteIds");
        
        if (deleteIds == null || deleteIds.length == 0) {
            response.sendRedirect(request.getContextPath() + "/history/riwayat?error=Tidak ada data yang dipilih");
            return;
        }
        
        try {
            List<Integer> ids = new ArrayList<>();
            for (String id : deleteIds) {
                ids.add(Integer.parseInt(id));
            }
            
            boolean success = historyDAO.deleteMultipleHistory(ids);
            
            if (success) {
                response.sendRedirect(request.getContextPath() + "/history/riwayat?success=" + ids.size() + " riwayat berhasil dihapus");
            } else {
                response.sendRedirect(request.getContextPath() + "/history/riwayat?error=Gagal menghapus riwayat");
            }
        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/history/riwayat?error=" + e.getMessage());
        }
    }
    
    // Untuk hapus satu-satu
    @WebServlet("/history/hapus")
    public static class DeleteSingleHistoryServlet extends HttpServlet {
        private HistoryDAO historyDAO = new HistoryDAO();
        
        @Override
        protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
            String idParam = request.getParameter("id");
            if (idParam != null) {
                try {
                    int id = Integer.parseInt(idParam);
                    historyDAO.deleteHistory(id);
                    response.sendRedirect(request.getContextPath() + "/history/riwayat?success=Riwayat berhasil dihapus");
                } catch (Exception e) {
                    response.sendRedirect(request.getContextPath() + "/history/riwayat?error=" + e.getMessage());
                }
            } else {
                response.sendRedirect(request.getContextPath() + "/history/riwayat?error=ID tidak ditemukan");
            }
        }
    }
}