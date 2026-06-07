package com.perpus.api;

import com.perpus.dao.BorrowingDAO;
import com.perpus.model.Borrowing;
import com.perpus.util.JsonUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.*;

@WebServlet("/api/statistics/*")
public class StatisticsApiServlet extends HttpServlet {

    private BorrowingDAO borrowingDAO = new BorrowingDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String pathInfo = request.getPathInfo();
        if (pathInfo == null || !pathInfo.equals("/borrowings-per-month")) {
            JsonUtil.sendError(response, 404, "Endpoint tidak ditemukan");
            return;
        }

        try {
            List<Borrowing> allHistory = borrowingDAO.getBorrowingHistory();
            // Kelompokkan per bulan (tahun-bulan) untuk 6 bulan terakhir
            Map<String, Integer> monthlyCount = new LinkedHashMap<>();
            Calendar cal = Calendar.getInstance();
            // Reset ke awal bulan lalu, lalu mundur 5 bulan
            cal.add(Calendar.MONTH, -5);
            cal.set(Calendar.DAY_OF_MONTH, 1);
            for (int i = 0; i < 6; i++) {
                String key = String.format("%d-%02d", cal.get(Calendar.YEAR), cal.get(Calendar.MONTH) + 1);
                monthlyCount.put(key, 0);
                cal.add(Calendar.MONTH, 1);
            }

            for (Borrowing b : allHistory) {
                if (b.getBorrowDate() != null) {
                    cal.setTime(b.getBorrowDate());
                    String key = String.format("%d-%02d", cal.get(Calendar.YEAR), cal.get(Calendar.MONTH) + 1);
                    if (monthlyCount.containsKey(key)) {
                        monthlyCount.put(key, monthlyCount.get(key) + 1);
                    }
                }
            }

            List<String> labels = new ArrayList<>();
            List<Integer> data = new ArrayList<>();
            for (Map.Entry<String, Integer> entry : monthlyCount.entrySet()) {
                labels.add(entry.getKey());
                data.add(entry.getValue());
            }

            Map<String, Object> result = new HashMap<>();
            result.put("labels", labels);
            result.put("data", data);

            JsonUtil.sendJson(response, result);

        } catch (SQLException e) {
            e.printStackTrace();
            JsonUtil.sendError(response, 500, e.getMessage());
        }
    }
}