package com.perpus.controller;

import com.perpus.dao.BookDAO;
import com.perpus.dao.BookCopyDAO;
import com.perpus.model.Book;
import com.perpus.model.BookCopy;
import com.perpus.util.FileUploadUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Map;

@WebServlet("/books/tambah")
public class TambahBukuServlet extends HttpServlet {
    
    private BookDAO bookDAO = new BookDAO();
    private BookCopyDAO copyDAO = new BookCopyDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Dapatkan ID copy terakhir untuk generate ID baru
        try {
            String nextId = copyDAO.getNextCopyId();
            request.setAttribute("nextCopyId", nextId);
        } catch (Exception e) {
            request.setAttribute("nextCopyId", "C001");
        }
        
        request.getRequestDispatcher("/books/tambahBuku.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            Map<String, Object> params = FileUploadUtil.parseMultipartRequest(request, "uploads/covers");
            
            // 1. SIMPAN DATA BUKU
            Book book = new Book();
            book.setTitle((String) params.get("title"));
            book.setAuthor((String) params.get("author"));
            book.setCoAuthor((String) params.get("coAuthor"));
            book.setEdition((String) params.get("edition"));
            book.setIsbn((String) params.get("isbn"));
            book.setCover(params.containsKey("cover") ? (String) params.get("cover") : null);
            
            int jumlahCopy = Integer.parseInt((String) params.get("jumlahCopy"));
            book.setKetersediaan(jumlahCopy);
            
            book.setTahun(Integer.parseInt((String) params.get("tahun")));
            book.setTipe((String) params.get("tipe"));
            book.setBahasa((String) params.get("bahasa"));
            book.setSeri((String) params.get("seri"));
            book.setNoPanggil((String) params.get("noPanggil"));
            book.setType((String) params.get("type"));
            book.setDeskripsi((String) params.get("deskripsi"));
            book.setPenerbit((String) params.get("penerbit"));
            book.setKlasifikasi((String) params.get("klasifikasi"));
            book.setTipeIsi((String) params.get("tipeIsi"));
            book.setTipeMedia((String) params.get("tipeMedia"));
            book.setTipePembawa((String) params.get("tipePembawa"));
            book.setSubjek((String) params.get("subjek"));
            book.setInfoDetailSpesifik((String) params.get("infoDetailSpesifik"));
            book.setPernyataan((String) params.get("pernyataan"));
            book.setTanggungJawab((String) params.get("tanggungJawab"));
            book.setVersiLain((String) params.get("versiLain"));
            book.setLampiranBerkas(params.containsKey("lampiranBerkas") ? (String) params.get("lampiranBerkas") : null);
            
            if (bookDAO.addBook(book)) {
                // 2. SIMPAN DATA COPIES
                for (int i = 0; i < jumlahCopy; i++) {
                    String prefix = (String) params.get("prefixCopyId");
                    String copyId = prefix + String.format("%03d", i + 1);
                    String location = (String) params.get("location_" + i);
                    String callNumber = (String) params.get("callNumber_" + i);
                    String barcode = (String) params.get("barcode_" + i);
                    String status = (String) params.get("status_" + i);
                    
                    BookCopy copy = new BookCopy();
                    copy.setId(copyId);
                    copy.setBookId(book.getId());
                    copy.setLocation(location);
                    copy.setCallNumber(callNumber);
                    copy.setBarcode(barcode);
                    copy.setStatus(status != null ? status : "Tersedia");
                    
                    copyDAO.addCopy(copy);
                }
                
                response.sendRedirect(request.getContextPath() + "/books/data?success=Buku berhasil ditambahkan");
            } else {
                request.setAttribute("error", "Gagal menambahkan buku");
                request.getRequestDispatcher("/books/tambahBuku.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Terjadi kesalahan: " + e.getMessage());
            request.getRequestDispatcher("/books/tambahBuku.jsp").forward(request, response);
        }
    }
}