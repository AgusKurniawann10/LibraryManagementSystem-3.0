package com.perpus.util;

import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

import javax.servlet.http.HttpServletRequest;
import java.io.File;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class FileUploadUtil {
    
    private static final String UPLOAD_DIR = "uploads";
    
    public static Map<String, Object> parseMultipartRequest(HttpServletRequest request, String uploadPath) throws Exception {
        Map<String, Object> params = new HashMap<>();
        
        if (!ServletFileUpload.isMultipartContent(request)) {
            return params;
        }
        
        DiskFileItemFactory factory = new DiskFileItemFactory();
        ServletFileUpload upload = new ServletFileUpload(factory);
        
        List<FileItem> items = upload.parseRequest(request);
        
        for (FileItem item : items) {
            if (item.isFormField()) {
                params.put(item.getFieldName(), item.getString("UTF-8"));
            } else {
                String fileName = new File(item.getName()).getName();
                if (!fileName.isEmpty()) {
                    String uploadDirPath = request.getServletContext().getRealPath("") + File.separator + uploadPath;
                    File uploadDir = new File(uploadDirPath);
                    if (!uploadDir.exists()) {
                        uploadDir.mkdirs();
                    }
                    
                    String filePath = uploadDirPath + File.separator + fileName;
                    File storeFile = new File(filePath);
                    item.write(storeFile);
                    params.put(item.getFieldName(), uploadPath + "/" + fileName);
                }
            }
        }
        
        return params;
    }
}