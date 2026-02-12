package com.contacts.contact_management.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.contacts.contact_management.dao.ContactDAO;
import com.contacts.contact_management.model.Contact;
import com.google.gson.Gson;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/contacts")
public class ContactServlet extends HttpServlet {

    private ContactDAO contactDAO;
    private Gson gson;

    @Override
    public void init() {
        contactDAO = new ContactDAO();
        gson = new Gson();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");

        String action = request.getParameter("action");

        try {
            if (action == null || action.equals("list")) {
                List<Contact> contacts = contactDAO.getAllContacts();
                response.getWriter().print(gson.toJson(contacts));
            }
            else if (action.equals("get")) {
                int id = Integer.parseInt(request.getParameter("id"));
                Contact contact = contactDAO.getContactById(id);
                response.getWriter().print(gson.toJson(contact));
            }
        } catch (Exception e) {
            response.setStatus(500);
            response.getWriter().print("{\"error\":\"" + e.getMessage() + "\"}");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        String action = request.getParameter("action");

        try {
            if ("insert".equals(action)) {

                Contact contact = new Contact();
                contact.setName(request.getParameter("name"));
                contact.setPhone(request.getParameter("phone"));
                contact.setEmail(request.getParameter("email"));

                contactDAO.insertContact(contact);

                response.getWriter().print("{\"message\":\"Contact saved successfully\"}");
            }
            else if ("update".equals(action)) {

                int id = Integer.parseInt(request.getParameter("id"));

                Contact contact = new Contact();
                contact.setName(request.getParameter("name"));
                contact.setPhone(request.getParameter("phone"));
                contact.setEmail(request.getParameter("email"));

                contactDAO.updateContactById(id, contact);

                response.getWriter().print("{\"message\":\"Contact updated successfully\"}");
            }
            else if ("delete".equals(action)) {

                int id = Integer.parseInt(request.getParameter("id"));
                contactDAO.deleteContactById(id);

                response.getWriter().print("{\"message\":\"Contact deleted successfully\"}");
            }

        } catch (Exception e) {
            response.setStatus(500);
            response.getWriter().print("{\"error\":\"" + e.getMessage() + "\"}");
        }
    }
}
