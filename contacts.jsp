

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>

<%
    Object sessionUserId = session.getAttribute("userId");

    if (sessionUserId == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<String[]> contacts =
        (List<String[]>) request.getAttribute("savedContacts");

    String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Emergency Contacts - Women Safety</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f6fb;
            color: #333;
        }

        header {
            background: #8e244d;
            color: white;
            text-align: center;
            padding: 25px 10px;
        }

        header h1 {
            margin: 0 0 8px;
        }

        .container {
            width: 92%;
            max-width: 1000px;
            margin: 25px auto;
        }

        .buttons {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 20px;
        }

        .btn {
            display: inline-block;
            border: none;
            border-radius: 5px;
            padding: 11px 16px;
            background: #8e244d;
            color: white;
            text-decoration: none;
            cursor: pointer;
            font-size: 14px;
        }

        .add {
            background: #198754;
        }

        .call {
            background: #087f5b;
        }

        .delete {
            background: #dc3545;
        }

        .panel {
            background: white;
            padding: 20px;
            border-radius: 9px;
            margin-bottom: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
        }

        .panel h2 {
            color: #8e244d;
            margin-top: 0;
        }

        .contact-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
            gap: 15px;
        }

        .contact {
            border: 1px solid #ddd;
            border-left: 5px solid #8e244d;
            padding: 16px;
            border-radius: 7px;
            overflow-wrap: anywhere;
        }

        .contact h3 {
            color: #8e244d;
            margin-top: 0;
        }

        .contact form {
            display: inline-block;
            margin-left: 5px;
        }

        .empty {
            background: #f8f9fa;
            padding: 20px;
            text-align: center;
            border-radius: 6px;
        }

        .helpline {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            padding: 13px 0;
            border-bottom: 1px solid #eee;
        }

        .helpline:last-child {
            border-bottom: none;
        }

        footer {
            text-align: center;
            padding: 20px;
            color: #666;
        }
    </style>
</head>

<body>

<header>
    <h1>Emergency Contacts</h1>
    <p>Your safety contacts in one place</p>
</header>

<div class="container">

    <div class="buttons">
        <a href="<%= contextPath %>/dashboard.jsp" class="btn">
            Back to Dashboard
        </a>

        <a href="<%= contextPath %>/manage-contacts.jsp" class="btn add">
            + Add Contact
        </a>
    </div>

    <div class="panel">
        <h2>My Emergency Contacts</h2>

        <% if (contacts == null || contacts.isEmpty()) { %>

            <div class="empty">
                <p>No emergency contacts found.</p>
                <p>Add a contact to see it here.</p>

                <a href="<%= contextPath %>/manage-contacts.jsp"
                   class="btn add">
                    Add Contact
                </a>
            </div>

        <% } else { %>

            <div class="contact-grid">

                <% for (String[] contact : contacts) {

                    if (contact == null || contact.length < 4) {
                        continue;
                    }

                    String id = contact[0] == null ? "" : contact[0];
                    String name = contact[1] == null ? "" : contact[1];
                    String mobile = contact[2] == null ? "" : contact[2];
                    String relationship = contact[3] == null ? "" : contact[3];

                    String safePhone = mobile.replaceAll("[^0-9+]", "");

                    String safeId = id.replaceAll("[^0-9]", "");

                    String safeName = name.replace("&", "&amp;")
                                           .replace("<", "&lt;")
                                           .replace(">", "&gt;")
                                           .replace("\"", "&quot;")
                                           .replace("'", "&#39;");

                    String safeRelationship = relationship.replace("&", "&amp;")
                                           .replace("<", "&lt;")
                                           .replace(">", "&gt;")
                                           .replace("\"", "&quot;")
                                           .replace("'", "&#39;");

                    String safeMobile = mobile.replace("&", "&amp;")
                                           .replace("<", "&lt;")
                                           .replace(">", "&gt;")
                                           .replace("\"", "&quot;")
                                           .replace("'", "&#39;");
                %>

                    <div class="contact">

                        <h3><%= safeName %></h3>

                        <p>
                            <strong>Relationship:</strong>
                            <%= safeRelationship %>
                        </p>

                        <p>
                            <strong>Mobile:</strong>
                            <%= safeMobile %>
                        </p>

                        <a class="btn call"
                           href="tel:<%= safePhone %>">
                            Call
                        </a>

                        <form
                            action="<%= contextPath %>/DeleteContactServlet"
                            method="post"
                            onsubmit="return confirm('Are you sure you want to delete this contact?');">

                            <input type="hidden"
                                   name="id"
                                   value="<%= safeId %>">

                            <button type="submit" class="btn delete">
                                Delete
                            </button>

                        </form>

                    </div>

                <% } %>

            </div>

        <% } %>
    </div>

    <div class="panel">
        <h2>Emergency Helplines</h2>

        <div class="helpline">
            <div>
                <strong>Emergency Response</strong><br>
                <span>112</span>
            </div>
            <a href="tel:112" class="btn call">Call</a>
        </div>

        <div class="helpline">
            <div>
                <strong>Women Helpline</strong><br>
                <span>181</span>
            </div>
            <a href="tel:181" class="btn call">Call</a>
        </div>

        <div class="helpline">
            <div>
                <strong>Police</strong><br>
                <span>100</span>
            </div>
            <a href="tel:100" class="btn call">Call</a>
        </div>
    </div>

</div>

<footer>
    Women Safety &amp; Emergency Web Application
</footer>

</body>
</html>

