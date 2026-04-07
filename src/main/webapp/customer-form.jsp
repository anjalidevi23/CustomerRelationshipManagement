<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="com.crm.model.Customer"%>

<%
Customer customer = (Customer) request.getAttribute("customer");

if (customer == null) {
	customer = new Customer();
}

boolean isNew = (customer.getId() == 0);
%>

<!doctype html>
<html>
<head>
<meta charset="utf-8">
<title><%=isNew ? "New Customer" : "Edit Customer"%></title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>




<body class="bg-light">

	<div class="container py-4">

		<div class="d-flex justify-content-between mb-3">
			<h2><%=isNew ? "New Customer" : "Edit Customer"%></h2>

			<!-- Back to list -->
			<form action="customers" method="get">
				<button type="submit" class="btn btn-outline-secondary">Back
					to list</button>
			</form>
		</div>

		<!-- FORM START -->
		<form action="customers" method="post">

			<!-- Hidden fields -->
			<input type="hidden" name="action"
				value="<%=isNew ? "insert" : "update"%>">

			<%
			if (!isNew) {
			%>
			<input type="hidden" name="id" value="<%=customer.getId()%>">
			<%
			}
			%>

			<div class="row g-3">

				<!-- First Name -->
				<div class="col-md-6">
					<label class="form-label">First name</label> <input required
						name="firstName" class="form-control"
						value="<%=customer.getFirstName() == null ? "" : customer.getFirstName()%>">
				</div>

				<!-- Last Name -->
				<div class="col-md-6">
					<label class="form-label">Last name</label> <input name="lastName"
						class="form-control"
						value="<%=customer.getLastName() == null ? "" : customer.getLastName()%>">
				</div>

				<!-- Email -->
				<div class="col-md-6">
					<label class="form-label">Email</label> <input required
						type="email" name="email" class="form-control"
						value="<%=customer.getEmail() == null ? "" : customer.getEmail()%>">
				</div>

				<!-- Phone -->
				<div class="col-md-6">
					<label class="form-label">Phone</label> <input name="phone"
						class="form-control"
						value="<%=customer.getPhone() == null ? "" : customer.getPhone()%>">
				</div>

				<!-- Company -->
				<div class="col-12">
					<label class="form-label">Company</label> <input name="company"
						class="form-control"
						value="<%=customer.getCompany() == null ? "" : customer.getCompany()%>">
				</div>

				<!-- Notes -->
				<div class="col-12">
					<label class="form-label">Notes</label>
					<textarea name="notes" class="form-control" rows="4"><%=customer.getNotes() == null ? "" : customer.getNotes()%></textarea>
				</div>

				<!-- Submit button -->
				<div class="col-12">
					<button type="submit" class="btn btn-success"><%=isNew ? "Create" : "Update"%></button>
				</div>

			</div>
		</form>
	</div>

	
</body>
</html>
