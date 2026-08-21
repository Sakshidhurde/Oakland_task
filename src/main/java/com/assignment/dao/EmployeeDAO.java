package com.assignment.dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.assignment.model.Employee;
import com.assignment.util.HibernateUtil;

public class EmployeeDAO {

    public List<Employee> getAllEmployees() {

        Transaction transaction = null;
        List<Employee> employeeList = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            employeeList = session.createQuery("from Employee", Employee.class).list();

            transaction.commit();

            System.out.println("Employee List Size = " + employeeList.size());

            for (Employee emp : employeeList) {
                System.out.println(emp.getName());
            }

        } catch (Exception e) {

            if (transaction != null) {
                transaction.rollback();
            }

            e.printStackTrace();
        }

        return employeeList;
    }
}