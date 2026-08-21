package com.assignment.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.assignment.model.Prefix;
import com.assignment.service.PrefixService;

import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfWriter;
import com.itextpdf.layout.Document;
import com.itextpdf.layout.element.Paragraph;
import com.itextpdf.layout.element.Table;

@WebServlet("/generate-pdf")
public class GeneratePdfServlet extends HttpServlet {

    PrefixService service = new PrefixService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        resp.setContentType("application/pdf");
        resp.setHeader("Content-Disposition", "attachment; filename=prefix_report.pdf");

        try {

            List<Prefix> list = service.getAllPrefixes();

            PdfWriter writer = new PdfWriter(resp.getOutputStream());
            PdfDocument pdf = new PdfDocument(writer);
            Document document = new Document(pdf);

            // ===== TITLE =====
            document.add(new Paragraph("PREFIX TABLE REPORT"));
            document.add(new Paragraph("================================\n"));

            // ===== TABLE (3 columns) =====
            float[] columnWidth = {150f, 150f, 200f};
            Table table = new Table(columnWidth);

            // Header
            table.addHeaderCell("Prefix");
            table.addHeaderCell("Gender");
            table.addHeaderCell("Prefix Of");

            // Data rows
            for (Prefix p : list) {

                table.addCell(p.getPrefix());
                table.addCell(p.getGender());
                table.addCell(p.getPrefixOf());
            }

            document.add(table);

            document.add(new Paragraph("\nGenerated Successfully ✔"));

            document.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}