package com.perpus.model;

import java.util.Date;

public class History {
    private int id;
    private String copyId;
    private String studentNis;
    private Date borrowDate;
    private Date dueDate;
    private Date returnDate;
    private String status;
    private int lateFee;
    
    // Additional fields for display
    private String bookTitle;
    private String studentName;
    private String copyBarcode;
    
    public History() {}
    
    public History(int id, String copyId, String studentNis, Date borrowDate, 
                   Date dueDate, Date returnDate, String status, int lateFee) {
        this.id = id;
        this.copyId = copyId;
        this.studentNis = studentNis;
        this.borrowDate = borrowDate;
        this.dueDate = dueDate;
        this.returnDate = returnDate;
        this.status = status;
        this.lateFee = lateFee;
    }
    
    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getCopyId() { return copyId; }
    public void setCopyId(String copyId) { this.copyId = copyId; }
    public String getStudentNis() { return studentNis; }
    public void setStudentNis(String studentNis) { this.studentNis = studentNis; }
    public Date getBorrowDate() { return borrowDate; }
    public void setBorrowDate(Date borrowDate) { this.borrowDate = borrowDate; }
    public Date getDueDate() { return dueDate; }
    public void setDueDate(Date dueDate) { this.dueDate = dueDate; }
    public Date getReturnDate() { return returnDate; }
    public void setReturnDate(Date returnDate) { this.returnDate = returnDate; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public int getLateFee() { return lateFee; }
    public void setLateFee(int lateFee) { this.lateFee = lateFee; }
    public String getBookTitle() { return bookTitle; }
    public void setBookTitle(String bookTitle) { this.bookTitle = bookTitle; }
    public String getStudentName() { return studentName; }
    public void setStudentName(String studentName) { this.studentName = studentName; }
    public String getCopyBarcode() { return copyBarcode; }
    public void setCopyBarcode(String copyBarcode) { this.copyBarcode = copyBarcode; }
}