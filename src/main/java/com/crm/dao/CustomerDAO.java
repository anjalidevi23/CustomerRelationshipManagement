package com.crm.dao;

import com.crm.model.Customer;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CustomerDAO implements CustomerDAOInterface {

	public List<Customer> getAllCustomers() throws SQLException {
		List<Customer> list = new ArrayList<>();
		String sql = "SELECT * FROM customers ORDER BY created_at DESC";
		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {
			while (rs.next()) {
				Customer c = new Customer();
				c.setId(rs.getInt("id"));
				c.setFirstName(rs.getString("first_name"));
				c.setLastName(rs.getString("last_name"));
				c.setEmail(rs.getString("email"));
				c.setPhone(rs.getString("phone"));
				c.setCompany(rs.getString("company"));
				c.setNotes(rs.getString("notes"));
				list.add(c);
			}
		}
		return list;
	}

	public Customer getCustomerById(int id) throws SQLException {
		String sql = "SELECT * FROM customers WHERE id = ?";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, id);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					Customer c = new Customer();
					c.setId(rs.getInt("id"));
					c.setFirstName(rs.getString("first_name"));
					c.setLastName(rs.getString("last_name"));
					c.setEmail(rs.getString("email"));
					c.setPhone(rs.getString("phone"));
					c.setCompany(rs.getString("company"));
					c.setNotes(rs.getString("notes"));
					return c;
				}
			}
		}
		return null;
	}

	public boolean addCustomer(Customer c) throws SQLException {
		String sql = "INSERT INTO customers (first_name,last_name,email,phone,company,notes) VALUES (?,?,?,?,?,?)";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, c.getFirstName());
			ps.setString(2, c.getLastName());
			ps.setString(3, c.getEmail());
			ps.setString(4, c.getPhone());
			ps.setString(5, c.getCompany());
			ps.setString(6, c.getNotes());
			int result = ps.executeUpdate();

			if (result > 0) {
				return true;
			} else {
				return false;
			}

		}
	}

	public void updateCustomer(Customer c) throws SQLException {
		String sql = "UPDATE customers SET first_name=?, last_name=?, email=?, phone=?, company=?, notes=? WHERE id=?";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, c.getFirstName());
			ps.setString(2, c.getLastName());
			ps.setString(3, c.getEmail());
			ps.setString(4, c.getPhone());
			ps.setString(5, c.getCompany());
			ps.setString(6, c.getNotes());
			ps.setInt(7, c.getId());
			ps.executeUpdate();
		}
	}

	public void deleteCustomer(int id) throws SQLException {
		String sql = "DELETE FROM customers WHERE id = ?";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, id);
			ps.executeUpdate();
		}
	}
}
