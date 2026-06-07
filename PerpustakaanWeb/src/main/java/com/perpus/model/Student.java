package com.perpus.model;

public class Student {
    private int id;
    private String nis;
    private String nama;
    private String jurusan;
    
    public Student() {}
    
    public Student(int id, String nis, String nama, String jurusan) {
        this.id = id;
        this.nis = nis;
        this.nama = nama;
        this.jurusan = jurusan;
    }
    
    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getNis() { return nis; }
    public void setNis(String nis) { this.nis = nis; }
    public String getNama() { return nama; }
    public void setNama(String nama) { this.nama = nama; }
    public String getJurusan() { return jurusan; }
    public void setJurusan(String jurusan) { this.jurusan = jurusan; }
}