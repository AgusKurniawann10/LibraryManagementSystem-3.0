package com.perpus.util;

import com.perpus.dao.BookCopyDAO;
import com.perpus.model.BookCopy;

import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CopyGenerator {
    
    public static List<BookCopy> generateCopies(int bookId, int jumlah, String location, 
                                                  String callNumber, String barcodePrefix) throws SQLException {
        List<BookCopy> copies = new ArrayList<>();
        BookCopyDAO copyDAO = new BookCopyDAO();
        
        String nextId = copyDAO.getNextCopyId();
        int startNum = Integer.parseInt(nextId.substring(1));
        
        for (int i = 0; i < jumlah; i++) {
            BookCopy copy = new BookCopy();
            String copyId = String.format("C%03d", startNum + i);
            copy.setId(copyId);
            copy.setBookId(bookId);
            copy.setLocation(location);
            copy.setCallNumber(callNumber);
            copy.setBarcode(barcodePrefix + "-" + copyId);
            copy.setStatus("Tersedia");
            
            copies.add(copy);
        }
        
        return copies;
    }
}