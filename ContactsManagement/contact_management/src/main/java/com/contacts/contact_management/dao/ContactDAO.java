package com.contacts.contact_management.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.contacts.contact_management.model.Contact;
import com.contacts.contact_management.util.DBUtil;

public class ContactDAO {

    public Contact insertContact(Contact contactRequest)
            throws ClassNotFoundException, SQLException {

        String sql = "INSERT INTO contacts (name, phone, email) VALUES (?, ?, ?)";

        try (
                Connection con = DBUtil.getConnection();
                PreparedStatement pstmt =
                        con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
        ) {
            pstmt.setString(1, contactRequest.getName());
            pstmt.setString(2, contactRequest.getPhone());
            pstmt.setString(3, contactRequest.getEmail());

            pstmt.executeUpdate();

            ResultSet rs = pstmt.getGeneratedKeys();
            if (!rs.next()) {
                throw new SQLException("ID not generated.");
            }

            int id = rs.getInt(1);
            return getContactById(id);
        }
    }

    public List<Contact> getAllContacts()
            throws ClassNotFoundException, SQLException {

        String sql = "SELECT * FROM contacts";
        List<Contact> contacts = new ArrayList<>();

        try (
                Connection con = DBUtil.getConnection();
                Statement stmt = con.createStatement();
                ResultSet rs = stmt.executeQuery(sql);
        ) {
            while (rs.next()) {
                contacts.add(mapRowToContact(rs));
            }
        }
        return contacts;
    }

    public Contact getContactById(int id)
            throws ClassNotFoundException, SQLException {

        String sql = "SELECT * FROM contacts WHERE id = ?";

        try (
                Connection con = DBUtil.getConnection();
                PreparedStatement pstmt = con.prepareStatement(sql);
        ) {
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                return mapRowToContact(rs);
            }
        }
        return null;
    }

    public Contact updateContactById(int id, Contact contactRequest)
            throws ClassNotFoundException, SQLException {

        String sql =
                "UPDATE contacts SET name = ?, phone = ?, email = ? WHERE id = ?";

        try (
                Connection con = DBUtil.getConnection();
                PreparedStatement pstmt = con.prepareStatement(sql);
        ) {
            pstmt.setString(1, contactRequest.getName());
            pstmt.setString(2, contactRequest.getPhone());
            pstmt.setString(3, contactRequest.getEmail());
            pstmt.setInt(4, id);

            pstmt.executeUpdate();
            return getContactById(id);
        }
    }

    public boolean deleteContactById(int id)
            throws ClassNotFoundException, SQLException {

        String sql = "DELETE FROM contacts WHERE id = ?";

        try (
                Connection con = DBUtil.getConnection();
                PreparedStatement pstmt = con.prepareStatement(sql);
        ) {
            pstmt.setInt(1, id);
            int rows = pstmt.executeUpdate();
            return rows > 0;
        }
    }

    private Contact mapRowToContact(ResultSet rs) throws SQLException {
        Contact c = new Contact();

        c.setId(rs.getInt("id"));
        c.setName(rs.getString("name"));
        c.setPhone(rs.getString("phone"));
        c.setEmail(rs.getString("email"));
    
        return c;
    }
}
