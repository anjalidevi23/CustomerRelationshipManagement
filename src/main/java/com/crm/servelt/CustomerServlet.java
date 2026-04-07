package com.crm.servelt;

import com.crm.dao.CustomerDAO;
import com.crm.dao.CustomerDAOInterface;
import com.crm.model.Customer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/customers")
public class CustomerServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private CustomerDAOInterface dao;

    @Override
    public void init() {
        dao = new CustomerDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        if (action == null)
            action = "list";

        try {
            switch (action) {

                case "new":
                    showNewForm(request, response);
                    break;

                case "insert":
                    insertCustomer(request, response);
                    break;

                case "edit":
                    showEditForm(request, response);
                    break;

                case "update":
                    updateCustomer(request, response);
                    break;

                case "delete":
                    deleteCustomer(request, response);
                    break;

                default:
                    listCustomers(request, response);
                    break;
            }

        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    // List customers
    private void listCustomers(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        List<Customer> list = dao.getAllCustomers();
        request.setAttribute("customers", list);
        request.getRequestDispatcher("customers.jsp").forward(request, response);
    }

    // Show new customer form
    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("customer", new Customer());
        request.getRequestDispatcher("customer-form.jsp").forward(request, response);
    }

    // Show edit customer form
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        Customer customer = dao.getCustomerById(id);

        request.setAttribute("customer", customer);
        request.getRequestDispatcher("customer-form.jsp").forward(request, response);
    }

    // Insert customer
    private void insertCustomer(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {

        Customer c = mapRequestToCustomer(request);
        dao.addCustomer(c);

        request.getSession().setAttribute("successMessage", "Customer added successfully!");
        response.sendRedirect(request.getContextPath() + "/customers");
    }

    // Update customer
    private void updateCustomer(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {

        Customer c = mapRequestToCustomer(request);
        c.setId(Integer.parseInt(request.getParameter("id")));

        dao.updateCustomer(c);
        response.sendRedirect(request.getContextPath() + "/customers");
    }

    // Delete customer
    private void deleteCustomer(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        dao.deleteCustomer(id);

        response.sendRedirect(request.getContextPath() + "/customers");
    }

    // Map request parameters to Customer object
    private Customer mapRequestToCustomer(HttpServletRequest request) {

        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String company = request.getParameter("company");
        String notes = request.getParameter("notes");

        return new Customer(firstName, lastName, email, phone, company, notes);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
