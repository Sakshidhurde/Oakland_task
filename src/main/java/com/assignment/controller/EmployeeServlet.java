package com.assignment.controller;




import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.assignment.dao.PrefixDAO;
import com.assignment.model.Prefix;
import com.assignment.dao.EmployeeDAO;
import com.assignment.model.Employee;
@WebServlet("/home")
public class EmployeeServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private EmployeeDAO employeeDAO;

    @Override
    public void init() {
        employeeDAO = new EmployeeDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<Employee> employeeList = employeeDAO.getAllEmployees();

        PrefixDAO prefixDAO = new PrefixDAO();
        List<Prefix> prefixList = prefixDAO.getAllPrefixes();

        request.setAttribute("employees", employeeList);
        request.setAttribute("prefixList", prefixList);

        RequestDispatcher dispatcher =
                request.getRequestDispatcher("/home.jsp");

        dispatcher.forward(request, response);
    }
}