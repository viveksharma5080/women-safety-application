<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8" %>

<%
if (session.getAttribute("userId") == null) {
response.sendRedirect("login.jsp");
return;
}


String message = request.getParameter("message");


%>

<!DOCTYPE html>

<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

```
<title>Manage Emergency Contacts</title>

<link rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

<style>
    body {
        background: #f7f3ff;
        font-family: Arial, sans-serif;
    }

    .contact-box {
        max-width: 650px;
        margin: 45px auto;
        background: white;
        padding: 30px;
        border-radius: 18px;
        box-shadow: 0 4px 18px rgba(0,0,0,0.08);
    }

    h2 {
        color: #6f42c1;
    }
</style>
```

</head>

<body>

<div class="container">

```
<div class="contact-box">

    <h2 class="text-center mb-3">
        📞 Emergency Contacts
    </h2>

    <p class="text-center text-muted">
        Add your trusted family members and friends.
    </p>

    <% if ("saved".equals(message)) { %>
        <div class="alert alert-success">
            Contact saved successfully!
        </div>
    <% } else if ("error".equals(message)) { %>
        <div class="alert alert-danger">
            Unable to save contact. Please check the details.
        </div>
    <% } %>

    <form action="SaveContactServlet" method="post">

        <div class="mb-3">
            <label for="contactName" class="form-label">
                Contact Name
            </label>

            <input type="text"
                   id="contactName"
                   name="contactName"
                   class="form-control"
                   maxlength="100"
                   required>
        </div>

        <div class="mb-3">
            <label for="mobileNumber" class="form-label">
                Mobile Number
            </label>

            <input type="tel"
                   id="mobileNumber"
                   name="mobileNumber"
                   class="form-control"
                   pattern="[0-9+() -]{7,20}"
                   maxlength="20"
                   required>
        </div>

        <div class="mb-4">
            <label for="relationship" class="form-label">
                Relationship
            </label>

            <select id="relationship"
                    name="relationship"
                    class="form-select"
                    required>

                <option value="">Select relationship</option>
                <option value="Family">Family</option>
                <option value="Friend">Friend</option>
                <option value="Relative">Relative</option>
                <option value="Other">Other</option>

            </select>
        </div>

        <button type="submit" class="btn btn-danger w-100">
            Save Emergency Contact
        </button>

    </form>

    <div class="text-center mt-4">

        <a href="contacts.jsp"
           class="btn btn-outline-primary">
            View Contacts
        </a>

        <a href="dashboard.jsp"
           class="btn btn-secondary">
            Back to Dashboard
        </a>

    </div>

</div>
```

</div>

</body>
</html>
