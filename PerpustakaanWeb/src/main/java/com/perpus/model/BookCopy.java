package com.perpus.model;

public class BookCopy {
    private String id;
    private int bookId;
    private String location;
    private String callNumber;
    private String barcode;
    private String status;
    private String bookTitle;
    
    public BookCopy() {}
    
    public BookCopy(String id, int bookId, String location, String callNumber, 
                    String barcode, String status) {
        this.id = id;
        this.bookId = bookId;
        this.location = location;
        this.callNumber = callNumber;
        this.barcode = barcode;
        this.status = status;
    }
    
    // Getters and Setters
    public String getId() { return id; }
    public void setId(String id) { this.id = id; }
    public int getBookId() { return bookId; }
    public void setBookId(int bookId) { this.bookId = bookId; }
    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }
    public String getCallNumber() { return callNumber; }
    public void setCallNumber(String callNumber) { this.callNumber = callNumber; }
    public String getBarcode() { return barcode; }
    public void setBarcode(String barcode) { this.barcode = barcode; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public String getBookTitle() { return bookTitle; }
    public void setBookTitle(String bookTitle) { this.bookTitle = bookTitle; }
}