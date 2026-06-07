package com.perpus.util;

import com.perpus.dao.StudentDAO;
import com.perpus.model.Student;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;

public class ExcelImporter {

    public static List<Student> importStudents(InputStream inputStream) throws Exception {
        List<Student> students = new ArrayList<>();
        StudentDAO studentDAO = new StudentDAO();

        try (Workbook workbook = new XSSFWorkbook(inputStream)) {
            Sheet sheet = workbook.getSheetAt(0);
            int totalRows = sheet.getLastRowNum();
            System.out.println("Jumlah baris: " + (totalRows + 1));

            for (int rowIndex = 1; rowIndex <= totalRows; rowIndex++) {
                Row row = sheet.getRow(rowIndex);
                if (row == null) continue;

                String nis = getCellStringValue(row.getCell(0));
                String nama = getCellStringValue(row.getCell(1));
                String jurusan = getCellStringValue(row.getCell(2));

                System.out.println("Baris " + (rowIndex + 1) + ": NIS=" + nis + ", Nama=" + nama + ", Jurusan=" + jurusan);

                if (nis != null && !nis.trim().isEmpty() && nama != null && !nama.trim().isEmpty()) {
                    Student student = new Student();
                    student.setNis(nis.trim());
                    student.setNama(nama.trim());
                    student.setJurusan(jurusan == null ? "" : jurusan.trim());

                    if (!studentDAO.isNisExists(student.getNis())) {
                        students.add(student);
                    } else {
                        System.out.println("NIS " + nis + " sudah ada, dilewati");
                    }
                } else {
                    System.out.println("Baris " + (rowIndex + 1) + " tidak valid: NIS atau Nama kosong");
                }
            }
        }
        System.out.println("Total students yang akan diimport: " + students.size());
        return students;
    }

    private static String getCellStringValue(Cell cell) {
        if (cell == null) return "";
        switch (cell.getCellType()) {
            case STRING:
                return cell.getStringCellValue();
            case NUMERIC:
                // Gunakan DateUtil dari Apache POI (bukan java.util.DateUtil)
                if (org.apache.poi.ss.usermodel.DateUtil.isCellDateFormatted(cell)) {
                    return cell.getDateCellValue().toString();
                } else {
                    double val = cell.getNumericCellValue();
                    if (val == (long) val) {
                        return String.valueOf((long) val);
                    } else {
                        return String.valueOf(val);
                    }
                }
            case BOOLEAN:
                return String.valueOf(cell.getBooleanCellValue());
            case FORMULA:
                try {
                    FormulaEvaluator evaluator = cell.getSheet().getWorkbook().getCreationHelper().createFormulaEvaluator();
                    CellValue cellValue = evaluator.evaluate(cell);
                    if (cellValue.getCellType() == CellType.NUMERIC) {
                        double val = cellValue.getNumberValue();
                        if (val == (long) val) return String.valueOf((long) val);
                        else return String.valueOf(val);
                    } else {
                        return cellValue.getStringValue();
                    }
                } catch (Exception e) {
                    return "";
                }
            case BLANK:
                return "";
            default:
                return "";
        }
    }
}