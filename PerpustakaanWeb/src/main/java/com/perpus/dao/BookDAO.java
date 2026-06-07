package com.perpus.dao;

import com.perpus.koneksi.Koneksi;
import com.perpus.model.Book;
import com.perpus.model.BookCopy;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookDAO {
    
    public boolean addBook(Book book) throws SQLException {
        String sql = "INSERT INTO books (title, author, coAuthor, edition, isbn, cover, " +
                     "ketersediaan, tahun, tipe, bahasa, seri, noPanggil, type, deskripsi, " +
                     "penerbit, klasifikasi, tipeIsi, tipeMedia, tipePembawa, subjek, " +
                     "infoDetailSpesifik, pernyataan, tanggungJawab, versiLain, lampiranBerkas) " +
                     "VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            stmt.setString(1, book.getTitle());
            stmt.setString(2, book.getAuthor());
            stmt.setString(3, book.getCoAuthor());
            stmt.setString(4, book.getEdition());
            stmt.setString(5, book.getIsbn());
            stmt.setString(6, book.getCover());
            stmt.setInt(7, book.getKetersediaan());
            stmt.setInt(8, book.getTahun());
            stmt.setString(9, book.getTipe());
            stmt.setString(10, book.getBahasa());
            stmt.setString(11, book.getSeri());
            stmt.setString(12, book.getNoPanggil());
            stmt.setString(13, book.getType());
            stmt.setString(14, book.getDeskripsi());
            stmt.setString(15, book.getPenerbit());
            stmt.setString(16, book.getKlasifikasi());
            stmt.setString(17, book.getTipeIsi());
            stmt.setString(18, book.getTipeMedia());
            stmt.setString(19, book.getTipePembawa());
            stmt.setString(20, book.getSubjek());
            stmt.setString(21, book.getInfoDetailSpesifik());
            stmt.setString(22, book.getPernyataan());
            stmt.setString(23, book.getTanggungJawab());
            stmt.setString(24, book.getVersiLain());
            stmt.setString(25, book.getLampiranBerkas());
            
            int affected = stmt.executeUpdate();
            if (affected > 0) {
                ResultSet rs = stmt.getGeneratedKeys();
                if (rs.next()) {
                    book.setId(rs.getInt(1));
                }
                return true;
            }
            return false;
        }
    }
    
    public List<Book> getAllBooks() throws SQLException {
        List<Book> books = new ArrayList<>();
        String sql = "SELECT * FROM books ORDER BY id DESC";
        
        try (Connection conn = Koneksi.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Book book = new Book();
                book.setId(rs.getInt("id"));
                book.setTitle(rs.getString("title"));
                book.setAuthor(rs.getString("author"));
                book.setCoAuthor(rs.getString("coAuthor"));
                book.setEdition(rs.getString("edition"));
                book.setIsbn(rs.getString("isbn"));
                book.setCover(rs.getString("cover"));
                book.setKetersediaan(rs.getInt("ketersediaan"));
                book.setTahun(rs.getInt("tahun"));
                book.setTipe(rs.getString("tipe"));
                book.setBahasa(rs.getString("bahasa"));
                book.setSeri(rs.getString("seri"));
                book.setNoPanggil(rs.getString("noPanggil"));
                book.setType(rs.getString("type"));
                book.setDeskripsi(rs.getString("deskripsi"));
                book.setPenerbit(rs.getString("penerbit"));
                book.setKlasifikasi(rs.getString("klasifikasi"));
                book.setTipeIsi(rs.getString("tipeIsi"));
                book.setTipeMedia(rs.getString("tipeMedia"));
                book.setTipePembawa(rs.getString("tipePembawa"));
                book.setSubjek(rs.getString("subjek"));
                book.setInfoDetailSpesifik(rs.getString("infoDetailSpesifik"));
                book.setPernyataan(rs.getString("pernyataan"));
                book.setTanggungJawab(rs.getString("tanggungJawab"));
                book.setVersiLain(rs.getString("versiLain"));
                book.setLampiranBerkas(rs.getString("lampiranBerkas"));
                book.setCreatedAt(rs.getTimestamp("createdAt"));
                books.add(book);
            }
        }
        return books;
    }
    
    public Book getBookById(int id) throws SQLException {
        String sql = "SELECT * FROM books WHERE id = ?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                Book book = new Book();
                book.setId(rs.getInt("id"));
                book.setTitle(rs.getString("title"));
                book.setAuthor(rs.getString("author"));
                book.setCoAuthor(rs.getString("coAuthor"));
                book.setEdition(rs.getString("edition"));
                book.setIsbn(rs.getString("isbn"));
                book.setCover(rs.getString("cover"));
                book.setKetersediaan(rs.getInt("ketersediaan"));
                book.setTahun(rs.getInt("tahun"));
                book.setTipe(rs.getString("tipe"));
                book.setBahasa(rs.getString("bahasa"));
                book.setSeri(rs.getString("seri"));
                book.setNoPanggil(rs.getString("noPanggil"));
                book.setType(rs.getString("type"));
                book.setDeskripsi(rs.getString("deskripsi"));
                book.setPenerbit(rs.getString("penerbit"));
                book.setKlasifikasi(rs.getString("klasifikasi"));
                book.setTipeIsi(rs.getString("tipeIsi"));
                book.setTipeMedia(rs.getString("tipeMedia"));
                book.setTipePembawa(rs.getString("tipePembawa"));
                book.setSubjek(rs.getString("subjek"));
                book.setInfoDetailSpesifik(rs.getString("infoDetailSpesifik"));
                book.setPernyataan(rs.getString("pernyataan"));
                book.setTanggungJawab(rs.getString("tanggungJawab"));
                book.setVersiLain(rs.getString("versiLain"));
                book.setLampiranBerkas(rs.getString("lampiranBerkas"));
                book.setCreatedAt(rs.getTimestamp("createdAt"));
                return book;
            }
            return null;
        }
    }
    
    public boolean updateBook(Book book) throws SQLException {
        String sql = "UPDATE books SET title=?, author=?, coAuthor=?, edition=?, isbn=?, " +
                     "cover=?, ketersediaan=?, tahun=?, tipe=?, bahasa=?, seri=?, noPanggil=?, " +
                     "type=?, deskripsi=?, penerbit=?, klasifikasi=?, tipeIsi=?, tipeMedia=?, " +
                     "tipePembawa=?, subjek=?, infoDetailSpesifik=?, pernyataan=?, " +
                     "tanggungJawab=?, versiLain=?, lampiranBerkas=? WHERE id=?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, book.getTitle());
            stmt.setString(2, book.getAuthor());
            stmt.setString(3, book.getCoAuthor());
            stmt.setString(4, book.getEdition());
            stmt.setString(5, book.getIsbn());
            stmt.setString(6, book.getCover());
            stmt.setInt(7, book.getKetersediaan());
            stmt.setInt(8, book.getTahun());
            stmt.setString(9, book.getTipe());
            stmt.setString(10, book.getBahasa());
            stmt.setString(11, book.getSeri());
            stmt.setString(12, book.getNoPanggil());
            stmt.setString(13, book.getType());
            stmt.setString(14, book.getDeskripsi());
            stmt.setString(15, book.getPenerbit());
            stmt.setString(16, book.getKlasifikasi());
            stmt.setString(17, book.getTipeIsi());
            stmt.setString(18, book.getTipeMedia());
            stmt.setString(19, book.getTipePembawa());
            stmt.setString(20, book.getSubjek());
            stmt.setString(21, book.getInfoDetailSpesifik());
            stmt.setString(22, book.getPernyataan());
            stmt.setString(23, book.getTanggungJawab());
            stmt.setString(24, book.getVersiLain());
            stmt.setString(25, book.getLampiranBerkas());
            stmt.setInt(26, book.getId());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    public boolean deleteBook(int id) throws SQLException {
        String sql = "DELETE FROM books WHERE id = ?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        }
    }
    
    public List<Book> searchBooks(String keyword) throws SQLException {
        List<Book> books = new ArrayList<>();
        String sql = "SELECT * FROM books WHERE title LIKE ? OR author LIKE ? OR isbn LIKE ?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            String searchPattern = "%" + keyword + "%";
            stmt.setString(1, searchPattern);
            stmt.setString(2, searchPattern);
            stmt.setString(3, searchPattern);
            
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Book book = new Book();
                book.setId(rs.getInt("id"));
                book.setTitle(rs.getString("title"));
                book.setAuthor(rs.getString("author"));
                book.setKetersediaan(rs.getInt("ketersediaan"));
                books.add(book);
            }
        }
        return books;
    }
}