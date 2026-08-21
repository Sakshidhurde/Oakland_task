package com.assignment.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.assignment.service.PrefixService;

@WebServlet("/prefix")
public class PrefixServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    PrefixService service = new PrefixService();

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String prefix = request.getParameter("prefix");
        String gender = request.getParameter("gender");
        String prefixOf = request.getParameter("prefixOf");

        service.savePrefix(prefix, gender, prefixOf);

        response.sendRedirect(request.getContextPath() + "/home");
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("delete".equals(action)) {

            int id = Integer.parseInt(request.getParameter("id"));

            service.deletePrefix(id);
        }

        response.sendRedirect(request.getContextPath() + "/home");
    }
}