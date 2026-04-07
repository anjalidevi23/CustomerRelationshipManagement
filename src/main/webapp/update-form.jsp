<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="com.crm.model.Customer"%>

<%
    Customer customer = (Customer) request.getAttribute("customer");
%>

<!doctype html>
<html>
<head>
<meta charset="utf-8">
<title>Edit Customer</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>

<body class="bg-light">
	<div class="container py-4">

		<div class="d-flex justify-content-between mb-3">
			<h2>Edit Customer</h2>

			<form action="customers" method="get">
				<button type="submit" class="btn btn-outline-secondary">Back
					to list</button>
			</form>
		</div>

		<form action="customers" method="post">

			<!-- Hidden fields -->
			<input type="hidden" name="action" value="update"> <input
				type="hidden" name="id" value="<%= customer.getId() %>">

			<div class="row g-3">

				<div class="col-md-6">
					<label class="form-label">First Name</label> <input type="text"
						name="firstName" class="form-control"
						value="<%= customer.getFirstName() %>" required>
				</div>

				<div class="col-md-6">
					<label class="form-label">Last Name</label> <input type="text"
						name="lastName" class="form-control"
						value="<%= customer.getLastName() %>">
				</div>

				<div class="col-md-6">
					<label class="form-label">Email</label> <input type="email"
						name="email" class="form-control"
						value="<%= customer.getEmail() %>" required>
				</div>

				<div class="col-md-6">
					<label class="form-label">Phone</label> <input type="text"
						name="phone" class="form-control"
						value="<%= customer.getPhone() %>">
				</div>

				<div class="col-12">
					<label class="form-label">Company</label> <input type="text"
						name="company" class="form-control"
						value="<%= customer.getCompany() %>">
				</div>

				<div class="col-12">
					<label class="form-label">Notes</label>
					<textarea name="notes" class="form-control" rows="4"><%= customer.getNotes() %></textarea>
				</div>

				<div class="col-12">
					<button type="submit" class="btn btn-success">Update</button>
				</div>

			</div>
		</form>

	</div>

	
</body>
</html>
