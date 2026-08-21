package com.assignment.dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.assignment.model.Prefix;
import com.assignment.util.HibernateUtil;

public class PrefixDAO {

    // Save Prefix
    public void savePrefix(Prefix prefix) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            session.save(prefix);

            transaction.commit();

            System.out.println("Prefix Saved Successfully.");

        } catch (Exception e) {

            if (transaction != null) {
                transaction.rollback();
            }

            e.printStackTrace();
        }
    }

    // Get All Prefixes
    public List<Prefix> getAllPrefixes() {

        Transaction transaction = null;
        List<Prefix> prefixList = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            prefixList = session.createQuery("from Prefix", Prefix.class).list();

            transaction.commit();

            System.out.println("Prefix List Size = " + prefixList.size());

            for (Prefix p : prefixList) {
                System.out.println(p.getPrefix());
            }

        } catch (Exception e) {

            if (transaction != null) {
                transaction.rollback();
            }

            e.printStackTrace();
        }

        return prefixList;
    }

    // Delete Prefix
    public void deletePrefix(int id) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            Prefix prefix = session.get(Prefix.class, id);

            if (prefix != null) {
                session.delete(prefix);
            }

            transaction.commit();

            System.out.println("Prefix Deleted Successfully.");

        } catch (Exception e) {

            if (transaction != null) {
                transaction.rollback();
            }

            e.printStackTrace();
        }
    }
}