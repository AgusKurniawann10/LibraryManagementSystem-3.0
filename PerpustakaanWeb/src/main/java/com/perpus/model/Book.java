package com.perpus.model;

import java.util.Date;
import java.util.List;

public class Book {
    private int id;
    private String title;
    private String author;
    private String coAuthor;
    private String edition;
    private String isbn;
    private String cover;
    private int ketersediaan;
    private int tahun;
    private String tipe;
    private String bahasa;
    private String seri;
    private String noPanggil;
    private String type;
    private String deskripsi;
    private String penerbit;
    private String klasifikasi;
    private String tipeIsi;
    private String tipeMedia;
    private String tipePembawa;
    private String subjek;
    private String infoDetailSpesifik;
    private String pernyataan;
    private String tanggungJawab;
    private String versiLain;
    private String lampiranBerkas;
    private Date createdAt;
    private List<BookCopy> copies;

    // Constructors, Getters, and Setters
    public Book() {}

    public Book(int id, String title, String author, String coAuthor, String edition, 
                String isbn, String cover, int ketersediaan, int tahun, String tipe, 
                String bahasa, String seri, String noPanggil, String type, String deskripsi, 
                String penerbit, String klasifikasi, String tipeIsi, String tipeMedia, 
                String tipePembawa, String subjek, String infoDetailSpesifik, 
                String pernyataan, String tanggungJawab, String versiLain, 
                String lampiranBerkas, Date createdAt) {
        this.id = id;
        this.title = title;
        this.author = author;
        this.coAuthor = coAuthor;
        this.edition = edition;
        this.isbn = isbn;
        this.cover = cover;
        this.ketersediaan = ketersediaan;
        this.tahun = tahun;
        this.tipe = tipe;
        this.bahasa = bahasa;
        this.seri = seri;
        this.noPanggil = noPanggil;
        this.type = type;
        this.deskripsi = deskripsi;
        this.penerbit = penerbit;
        this.klasifikasi = klasifikasi;
        this.tipeIsi = tipeIsi;
        this.tipeMedia = tipeMedia;
        this.tipePembawa = tipePembawa;
        this.subjek = subjek;
        this.infoDetailSpesifik = infoDetailSpesifik;
        this.pernyataan = pernyataan;
        this.tanggungJawab = tanggungJawab;
        this.versiLain = versiLain;
        this.lampiranBerkas = lampiranBerkas;
        this.createdAt = createdAt;
    }

    // Getters and Setters (generate all)
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getAuthor() { return author; }
    public void setAuthor(String author) { this.author = author; }
    public String getCoAuthor() { return coAuthor; }
    public void setCoAuthor(String coAuthor) { this.coAuthor = coAuthor; }
    public String getEdition() { return edition; }
    public void setEdition(String edition) { this.edition = edition; }
    public String getIsbn() { return isbn; }
    public void setIsbn(String isbn) { this.isbn = isbn; }
    public String getCover() { return cover; }
    public void setCover(String cover) { this.cover = cover; }
    public int getKetersediaan() { return ketersediaan; }
    public void setKetersediaan(int ketersediaan) { this.ketersediaan = ketersediaan; }
    public int getTahun() { return tahun; }
    public void setTahun(int tahun) { this.tahun = tahun; }
    public String getTipe() { return tipe; }
    public void setTipe(String tipe) { this.tipe = tipe; }
    public String getBahasa() { return bahasa; }
    public void setBahasa(String bahasa) { this.bahasa = bahasa; }
    public String getSeri() { return seri; }
    public void setSeri(String seri) { this.seri = seri; }
    public String getNoPanggil() { return noPanggil; }
    public void setNoPanggil(String noPanggil) { this.noPanggil = noPanggil; }
    public String getType() { return type; }
    public void setType(String type) { this.type = type; }
    public String getDeskripsi() { return deskripsi; }
    public void setDeskripsi(String deskripsi) { this.deskripsi = deskripsi; }
    public String getPenerbit() { return penerbit; }
    public void setPenerbit(String penerbit) { this.penerbit = penerbit; }
    public String getKlasifikasi() { return klasifikasi; }
    public void setKlasifikasi(String klasifikasi) { this.klasifikasi = klasifikasi; }
    public String getTipeIsi() { return tipeIsi; }
    public void setTipeIsi(String tipeIsi) { this.tipeIsi = tipeIsi; }
    public String getTipeMedia() { return tipeMedia; }
    public void setTipeMedia(String tipeMedia) { this.tipeMedia = tipeMedia; }
    public String getTipePembawa() { return tipePembawa; }
    public void setTipePembawa(String tipePembawa) { this.tipePembawa = tipePembawa; }
    public String getSubjek() { return subjek; }
    public void setSubjek(String subjek) { this.subjek = subjek; }
    public String getInfoDetailSpesifik() { return infoDetailSpesifik; }
    public void setInfoDetailSpesifik(String infoDetailSpesifik) { this.infoDetailSpesifik = infoDetailSpesifik; }
    public String getPernyataan() { return pernyataan; }
    public void setPernyataan(String pernyataan) { this.pernyataan = pernyataan; }
    public String getTanggungJawab() { return tanggungJawab; }
    public void setTanggungJawab(String tanggungJawab) { this.tanggungJawab = tanggungJawab; }
    public String getVersiLain() { return versiLain; }
    public void setVersiLain(String versiLain) { this.versiLain = versiLain; }
    public String getLampiranBerkas() { return lampiranBerkas; }
    public void setLampiranBerkas(String lampiranBerkas) { this.lampiranBerkas = lampiranBerkas; }
    public Date getCreatedAt() { return createdAt; }
    public void setCreatedAt(Date createdAt) { this.createdAt = createdAt; }
    public List<BookCopy> getCopies() { return copies; }
    public void setCopies(List<BookCopy> copies) { this.copies = copies; }
}