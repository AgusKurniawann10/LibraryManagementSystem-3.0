package com.perpus.util;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.concurrent.TimeUnit;

public class DateUtil {
    
    private static final SimpleDateFormat DATE_FORMAT = new SimpleDateFormat("dd/MM/yyyy HH:mm:ss");
    private static final SimpleDateFormat DATE_ONLY_FORMAT = new SimpleDateFormat("dd/MM/yyyy");
    
    public static String formatDateTime(Date date) {
        if (date == null) return "-";
        return DATE_FORMAT.format(date);
    }
    
    public static String formatDateOnly(Date date) {
        if (date == null) return "-";
        return DATE_ONLY_FORMAT.format(date);
    }
    
    public static long getDaysDifference(Date date1, Date date2) {
        long diff = date2.getTime() - date1.getTime();
        return TimeUnit.DAYS.convert(diff, TimeUnit.MILLISECONDS);
    }
    
    public static Date addDays(Date date, int days) {
        return new Date(date.getTime() + (days * 24 * 60 * 60 * 1000L));
    }
    
    public static boolean isOverdue(Date dueDate) {
        return new Date().after(dueDate);
    }
}