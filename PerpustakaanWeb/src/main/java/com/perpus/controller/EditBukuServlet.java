package com.perpus.controller;

import com.perpus.dao.BookDAO;
import com.perpus.dao.BookCopyDAO;
import com.perpus.model.Book;
import com.perpus.model.BookCopy;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

@WebServlet("/books/edit")
@MultipartConfig(maxFileSize = 1024 * 1024 * 10)
public class EditBukuServlet extends HttpServlet {

    private BookDAO bookDAO = new BookDAO();
    private BookCopyDAO copyDAO = new BookCopyDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/books/data?error=ID buku tidak ditemukan");
            return;
        }

        try {
            int id = Integer.parseInt(idParam);
            Book book = bookDAO.getBookById(id);
            if (book != null) {
                List<BookCopy> copies = copyDAO.getCopiesByBookId(id);
                book.setCopies(copies);
                request.setAttribute("book", book);
                request.getRequestDispatcher("/books/editBuku.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/books/data?error=Buku tidak ditemukan");
            }
        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/books/data?error=" + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Ambil parameter teks
            int id = Integer.parseInt(request.getParameter("id"));
            String title = request.getParameter("title");
            String author = request.getParameter("author");
            String coAuthor = request.getParameter("coAuthor");
            String edition = request.getParameter("edition");
            String isbn = request.getParameter("isbn");
            int tahun = request.getParameter("tahun") != null ? Integer.parseInt(request.getParameter("tahun")) : 0;
            String tipe = request.getParameter("tipe");
            String bahasa = request.getParameter("bahasa");
            String seri = request.getParameter("seri");
            String noPanggil = request.getParameter("noPanggil");
            String type = request.getParameter("type");
            String deskripsi = request.getParameter("deskripsi");
            String penerbit = request.getParameter("penerbit");
            String klasifikasi = request.getParameter("klasifikasi");
            String tipeIsi = request.getParameter("tipeIsi");
            String tipeMedia = request.getParameter("tipeMedia");
            String tipePembawa = request.getParameter("tipePembawa");
            String subjek = request.getParameter("subjek");
            String infoDetailSpesifik = request.getParameter("infoDetailSpesifik");
            String pernyataan = request.getParameter("pernyataan");
            String tanggungJawab = request.getParameter("tanggungJawab");
            String versiLain = request.getParameter("versiLain");

            // Cover
            String existingCover = request.getParameter("existingCover");
            Part coverPart = request.getPart("cover");
            String coverPath = existingCover;
            if (coverPart != null && coverPart.getSize() > 0) {
                String fileName = Paths.get(coverPart.getSubmittedFileName()).getFileName().toString();
                String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads/covers";
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdirs();
                String filePath = uploadPath + File.separator + fileName;
                coverPart.write(filePath);
                coverPath = "uploads/covers/" + fileName;
            }

            // Lampiran
            String existingLampiran = request.getParameter("existingLampiran");
            Part lampiranPart = request.getPart("lampiranBerkas");
            String lampiranPath = existingLampiran;
            if (lampiranPart != null && lampiranPart.getSize() > 0) {
                String fileName = Paths.get(lampiranPart.getSubmittedFileName()).getFileName().toString();
                String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads/lampiran";
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdirs();
                String filePath = uploadPath + File.separator + fileName;
                lampiranPart.write(filePath);
                lampiranPath = "uploads/lampiran/" + fileName;
            }

            Book book = new Book();
            book.setId(id);
            book.setTitle(title);
            book.setAuthor(author);
            book.setCoAuthor(coAuthor);
            book.setEdition(edition);
            book.setIsbn(isbn);
            book.setCover(coverPath);
            book.setTahun(tahun);
            book.setTipe(tipe);
            book.setBahasa(bahasa);
            book.setSeri(seri);
            book.setNoPanggil(noPanggil);
            book.setType(type);
            book.setDeskripsi(deskripsi);
            book.setPenerbit(penerbit);
            book.setKlasifikasi(klasifikasi);
            book.setTipeIsi(tipeIsi);
            book.setTipeMedia(tipeMedia);
            book.setTipePembawa(tipePembawa);
            book.setSubjek(subjek);
            book.setInfoDetailSpesifik(infoDetailSpesifik);
            book.setPernyataan(pernyataan);
            book.setTanggungJawab(tanggungJawab);
            book.setVersiLain(versiLain);
            book.setLampiranBerkas(lampiranPath);
            book.setKetersediaan(0); // akan diupdate nanti

            boolean updated = bookDAO.updateBook(book);
            if (updated) {
                // 1. Hapus copy
                String[] deleteCopyIds = request.getParameterValues("deleteCopyIds");
                if (deleteCopyIds != null) {
                    for (String copyId : deleteCopyIds) {
                        BookCopy check = copyDAO.getCopyById(copyId);
                        if (check != null && !"Dipinjam".equals(check.getStatus())) {
                            copyDAO.deleteCopy(copyId);
                        }
                    }
                }

                // 2. Update copy existing
                String[] copyIds = request.getParameterValues("copyId");
                if (copyIds != null) {
                    for (String copyId : copyIds) {
                        if (copyId.startsWith("new_")) continue;
                        String location = request.getParameter("location_" + copyId);
                        String callNumber = request.getParameter("callNumber_" + copyId);
                        String barcode = request.getParameter("barcode_" + copyId);
                        String status = request.getParameter("status_" + copyId);

                        if (!copyDAO.isBarcodeUnique(barcode, copyId)) {
                            throw new Exception("Barcode " + barcode + " sudah digunakan pada copy lain.");
                        }

                        BookCopy copy = new BookCopy();
                        copy.setId(copyId);
                        copy.setBookId(book.getId());
                        copy.setLocation(location);
                        copy.setCallNumber(callNumber);
                        copy.setBarcode(barcode);
                        copy.setStatus(status);
                        copyDAO.updateCopy(copy);
                    }
                }

                // 3. Tambah copy baru (PERBAIKAN: gunakan getNextCopyIdForBook)
                Map<String, String[]> paramMap = request.getParameterMap();
                for (String paramName : paramMap.keySet()) {
                    if (paramName.startsWith("copyId_new_")) {
                        String index = paramName.substring("copyId_new_".length());
                        String location = request.getParameter("location_new_" + index);
                        String callNumber = request.getParameter("callNumber_new_" + index);
                        String barcode = request.getParameter("barcode_new_" + index);
                        String status = request.getParameter("status_new_" + index);

                        if (copyDAO.isBarcodeExists(barcode)) {
                            throw new Exception("Barcode " + barcode + " sudah digunakan.");
                        }

                        // **** PERUBAHAN DI SINI ****
                        String newCopyId = copyDAO.getNextCopyIdForBook(book.getId());
                        BookCopy newCopy = new BookCopy();
                        newCopy.setId(newCopyId);
                        newCopy.setBookId(book.getId());
                        newCopy.setLocation(location);
                        newCopy.setCallNumber(callNumber);
                        newCopy.setBarcode(barcode);
                        newCopy.setStatus(status != null ? status : "Tersedia");
                        copyDAO.addCopy(newCopy);
                    }
                }

                // 4. Update stok
                int availableCount = copyDAO.getAvailableCopiesCount(book.getId());
                book.setKetersediaan(availableCount);
                bookDAO.updateBook(book);

                response.sendRedirect(request.getContextPath() + "/books/data?success=Buku berhasil diupdate");
            } else {
                request.setAttribute("error", "Gagal mengupdate buku");
                request.setAttribute("book", book);
                request.getRequestDispatcher("/books/editBuku.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Terjadi kesalahan: " + e.getMessage());
            try {
                String idParam = request.getParameter("id");
                if (idParam != null) {
                    Book book = bookDAO.getBookById(Integer.parseInt(idParam));
                    request.setAttribute("book", book);
                }
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            request.getRequestDispatcher("/books/editBuku.jsp").forward(request, response);
        }
    }
}