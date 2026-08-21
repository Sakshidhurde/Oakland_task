package com.assignment.service;

import java.util.List;

import com.assignment.dao.PrefixDAO;
import com.assignment.model.Prefix;

public class PrefixService {

    PrefixDAO dao = new PrefixDAO();

    // Save Prefix
    public void savePrefix(String prefix, String gender, String prefixOf) {

        Prefix p = new Prefix();

        p.setPrefix(prefix);
        p.setGender(gender);
        p.setPrefixOf(prefixOf);

        dao.savePrefix(p);
    }

    // Get All Prefixes
    public List<Prefix> getAllPrefixes() {
        return dao.getAllPrefixes();
    }

    // Delete Prefix
    public void deletePrefix(int id) {
        dao.deletePrefix(id);
    }
}