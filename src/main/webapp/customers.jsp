<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.List"%>
<%@ page import="com.crm.model.Customer"%>

<%
    List<Customer> customers = (List<Customer>) request.getAttribute("customers");
%>

<!doctype html>
<html>
<head>
<meta charset="utf-8">
<title>Customers - CRM</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>

<body class="bg-light">
	<div class="container py-4">

		<!-- Header -->
		<div class="d-flex justify-content-between align-items-center mb-3">
			<h2>Customers</h2>
			<a href="customers?action=new" class="btn btn-primary">+ New
				Customer</a>
		</div>

		<%
		
	    String msg = (String) session.getAttribute("successMessage");
	    if (msg != null) {
	%>
		<div id="successAlert" class="alert alert-success text-center mb-3">
			<%= msg %>
		</div>
		<%
	        session.removeAttribute("successMessage");
	    }
	%>



		<!-- Table -->
		<table class="table table-striped table-hover">
			<thead class="table-dark">
				<tr>
					<th>ID</th>
					<th>Name</th>
					<th>Email</th>
					<th>Phone</th>
					<th>Company</th>
					<th>Note</th>
					<th>Actions</th>
				</tr>
			</thead>

			<tbody>
				<% 
       if (customers == null || customers.isEmpty()) { 
    %>
				<tr>
					<td colspan="6" class="text-center">No customers available.</td>
				</tr>
				<% 
       } else { 
         for (Customer c : customers) { 
    %>
				<tr>
					<td><%= c.getId() %></td>
					<td><%= c.getFirstName() %> </td>
					<td><%= c.getLastName() %> </td>
					<td><%= c.getEmail() %></td>
					<td><%= c.getPhone() %></td>
					<td><%= c.getCompany() %></td>

					<td><a
						href="<%= request.getContextPath() %>/customers?action=edit&id=<%= c.getId() %>"
						class="btn btn-sm btn-outline-secondary">Edit</a> <a
						href="customers?action=delete&id=<%= c.getId() %>"
						class="btn btn-sm btn-outline-danger"
						onclick="return confirm('Delete this customer?')">Delete</a>
				</tr>
				<% 
         } 
       } 
    %>
			</tbody>

		</table>
	</div>
	<script>
    
    setTimeout(function() {
        let alertBox = document.getElementById("successAlert");
        if (alertBox) {
            alertBox.style.transition = "opacity 1s";
            alertBox.style.opacity = "0";
            setTimeout(() => alertBox.remove(), 1000); 
        }
    }, 3000);
    
</script>


	
</body>
</html>
