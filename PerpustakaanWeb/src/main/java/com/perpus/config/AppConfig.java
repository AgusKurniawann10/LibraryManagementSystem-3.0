package com.perpus.config;

import java.io.IOException;
import java.io.InputStream;
import java.util.Properties;

public class AppConfig {
    
    private static Properties properties = new Properties();
    
    static {
        try (InputStream input = AppConfig.class.getClassLoader()
                .getResourceAsStream("application.properties")) {
            if (input != null) {
                properties.load(input);
            }
        } catch (IOException e) {
            e.printStackTrace();
            // Set default values
            properties.setProperty("db.url", "jdbc:mysql://localhost:3306/perpustakaan_smk");
            properties.setProperty("db.username", "root");
            properties.setProperty("db.password", "");
            properties.setProperty("upload.path", "uploads");
            properties.setProperty("max.borrow.days", "7");
            properties.setProperty("late.fee.per.day", "1000");
        }
    }
    
    public static String getDbUrl() {
        return properties.getProperty("db.url", "jdbc:mysql://localhost:3306/perpustakaan_smk");
    }
    
    public static String getDbUsername() {
        return properties.getProperty("db.username", "root");
    }
    
    public static String getDbPassword() {
        return properties.getProperty("db.password", "");
    }
    
    public static String getUploadPath() {
        return properties.getProperty("upload.path", "uploads");
    }
    
    public static int getMaxBorrowDays() {
        return Integer.parseInt(properties.getProperty("max.borrow.days", "7"));
    }
    
    public static int getLateFeePerDay() {
        return Integer.parseInt(properties.getProperty("late.fee.per.day", "1000"));
    }
    
    public static String getProperty(String key) {
        return properties.getProperty(key);
    }
    
    public static String getProperty(String key, String defaultValue) {
        return properties.getProperty(key, defaultValue);
    }
}