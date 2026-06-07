package com.perpus.controller;

import com.perpus.util.FileUploadUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.IOException;
import java.util.Map;

@WebServlet("/uploadCover")
public class UploadCoverServlet extends HttpServlet {
    
    private static final String UPLOAD_DIR = "uploads/covers";
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            Map<String, Object> params = FileUploadUtil.parseMultipartRequest(request, UPLOAD_DIR);
            
            String coverPath = (String) params.get("cover");
            String bookId = (String) params.get("bookId");
            
            if (coverPath != null && bookId != null) {
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("{\"success\": true, \"coverPath\": \"" + coverPath + "\"}");
            } else {
                response.setStatus(400);
                response.getWriter().write("{\"success\": false, \"message\": \"Gagal upload cover\"}");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(500);
            response.getWriter().write("{\"success\": false, \"message\": \"" + e.getMessage() + "\"}");
        }
    }
}