package com.perpus.api;

import com.perpus.dao.HistoryDAO;
import com.perpus.model.Borrowing;
import com.perpus.util.JsonUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/api/history/*")
public class HistoryApiServlet extends HttpServlet {
    
    private HistoryDAO historyDAO = new HistoryDAO();
    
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
        // studentNis dan studentName tidak disertakan
        return map;
    }
    
    private List<Map<String, Object>> convertHistories(List<Borrowing> list) {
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
                List<Borrowing> histories = historyDAO.getAllHistory();
                JsonUtil.sendJson(response, convertHistories(histories));
            } else if (pathInfo.equals("/search")) {
                String keyword = request.getParameter("keyword");
                List<Borrowing> histories;
                if (keyword != null && !keyword.trim().isEmpty()) {
                    histories = historyDAO.searchHistory(keyword);
                } else {
                    histories = historyDAO.getAllHistory();
                }
                JsonUtil.sendJson(response, convertHistories(histories));
            } else {
                String idStr = pathInfo.substring(1);
                int id = Integer.parseInt(idStr);
                Borrowing history = historyDAO.getHistoryById(id);
                if (history != null) {
                    JsonUtil.sendJson(response, borrowingToMap(history));
                } else {
                    JsonUtil.sendError(response, 404, "Riwayat tidak ditemukan");
                }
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
        
        try {
            if (pathInfo != null && pathInfo.equals("/multiple")) {
                String idsParam = request.getParameter("ids");
                if (idsParam == null || idsParam.isEmpty()) {
                    JsonUtil.sendError(response, 400, "ID riwayat diperlukan");
                    return;
                }
                
                String[] idArray = idsParam.split(",");
                List<Integer> ids = new java.util.ArrayList<>();
                for (String id : idArray) {
                    ids.add(Integer.parseInt(id.trim()));
                }
                
                boolean success = historyDAO.deleteMultipleHistory(ids);
                if (success) {
                    Map<String, Object> result = new HashMap<>();
                    result.put("success", true);
                    result.put("message", ids.size() + " riwayat berhasil dihapus");
                    JsonUtil.sendJson(response, result);
                } else {
                    JsonUtil.sendError(response, 400, "Gagal menghapus riwayat");
                }
            } else if (pathInfo != null && !pathInfo.equals("/")) {
                int id = Integer.parseInt(pathInfo.substring(1));
                boolean success = historyDAO.deleteHistory(id);
                if (success) {
                    Map<String, Object> result = new HashMap<>();
                    result.put("success", true);
                    result.put("message", "Riwayat berhasil dihapus");
                    JsonUtil.sendJson(response, result);
                } else {
                    JsonUtil.sendError(response, 404, "Riwayat tidak ditemukan");
                }
            } else {
                JsonUtil.sendError(response, 400, "ID riwayat diperlukan");
            }
        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
            JsonUtil.sendError(response, 500, e.getMessage());
        }
    }
}