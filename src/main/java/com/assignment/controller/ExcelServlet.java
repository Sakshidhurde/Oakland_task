package com.assignment.controller;

import java.io.*;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import com.assignment.dao.PrefixDAO;
import com.assignment.model.Prefix;

@WebServlet("/excel")
@MultipartConfig   // ✅ REQUIRED for file upload
public class ExcelServlet extends HttpServlet {

    PrefixDAO dao = new PrefixDAO();

    // ==========================
    // DOWNLOAD EXCEL (DB DATA)
    // ==========================
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        List<Prefix> list = dao.getAllPrefixes();

        Workbook workbook = new XSSFWorkbook();
        Sheet sheet = workbook.createSheet("Prefixes");

        // Header Row
        Row header = sheet.createRow(0);
        header.createCell(0).setCellValue("ID");
        header.createCell(1).setCellValue("Prefix");
        header.createCell(2).setCellValue("Gender");
        header.createCell(3).setCellValue("Prefix Of");

        int rowNum = 1;

        for (Prefix p : list) {
            Row row = sheet.createRow(rowNum++);
            row.createCell(0).setCellValue(p.getId());
            row.createCell(1).setCellValue(p.getPrefix());
            row.createCell(2).setCellValue(p.getGender());
            row.createCell(3).setCellValue(p.getPrefixOf());
        }

        res.setContentType(
                "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
        );
        res.setHeader("Content-Disposition", "attachment; filename=prefixes.xlsx");

        workbook.write(res.getOutputStream());
        workbook.close();
    }

    // ==========================
    // UPLOAD EXCEL (SAVE TO DB)
    // ==========================
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException, ServletException {

        Part filePart = req.getPart("file");
        InputStream inputStream = filePart.getInputStream();

        Workbook workbook = new XSSFWorkbook(inputStream);
        Sheet sheet = workbook.getSheetAt(0);

        for (int i = 1; i <= sheet.getLastRowNum(); i++) {

            Row row = sheet.getRow(i);
            if (row == null) continue;

            Prefix p = new Prefix();

            p.setPrefix(getCellValue(row.getCell(1)));
            p.setGender(getCellValue(row.getCell(2)));
            p.setPrefixOf(getCellValue(row.getCell(3)));

            dao.savePrefix(p);
        }

        workbook.close();

        res.sendRedirect(req.getContextPath() + "/home");
    }

    // ==========================
    // SAFE CELL READER (IMPORTANT)
    // ==========================
    private String getCellValue(Cell cell) {
        if (cell == null) return "";

        switch (cell.getCellType()) {
            case STRING:
                return cell.getStringCellValue();

            case NUMERIC:
                return String.valueOf((long) cell.getNumericCellValue());

            case BOOLEAN:
                return String.valueOf(cell.getBooleanCellValue());

            default:
                return "";
        }
    }
}