
<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String userName = (String) session.getAttribute("userName");

    if (userName == null || userName.trim().isEmpty()) {
        userName = "User";
    }

    // Escape HTML special characters in the username
    String safeUserName = userName.replace("&", "&amp;")
                                  .replace("<", "&lt;")
                                  .replace(">", "&gt;")
                                  .replace("\"", "&quot;")
                                  .replace("'", "&#39;");
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Women Safety Dashboard</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

    <style>
        body {
            background: #f7f3ff;
            font-family: Arial, sans-serif;
        }

        .header {
            background: linear-gradient(135deg, #6f42c1, #d63384);
            color: white;
            padding: 30px 15px;
            border-radius: 0 0 25px 25px;
        }

        .feature-card {
            border: none;
            border-radius: 16px;
            padding: 25px;
            height: 100%;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
            transition: transform 0.2s;
        }

        .feature-card:hover {
            transform: translateY(-4px);
        }

        .feature-icon {
            font-size: 38px;
        }

        .sos-card {
            border: 2px solid #dc3545;
            border-radius: 18px;
            padding: 30px 20px;
            background: white;
            box-shadow: 0 4px 15px rgba(220, 53, 69, 0.12);
        }

        .sos-button {
            background: #dc3545;
            color: white;
            border: none;
            border-radius: 12px;
            padding: 15px 35px;
            font-size: 20px;
            font-weight: bold;
            cursor: pointer;
        }

        .sos-button:hover {
            background: #bb2d3b;
        }

        .sos-button:focus {
            outline: 3px solid #f5a6ad;
            outline-offset: 3px;
        }

        .footer-text {
            color: #6c757d;
        }

        .feature-card .btn {
            margin-top: 8px;
        }

        @media (max-width: 576px) {
            .header {
                padding: 24px 12px;
            }

            .sos-button {
                padding: 12px 20px;
                font-size: 18px;
            }

            .feature-card {
                padding: 20px;
            }
        }
    </style>
</head>

<body>

    <!-- Dashboard Header -->
    <header class="header">
        <div class="container">
            <h2>🛡️ Women Safety &amp; Emergency</h2>

            <h4 class="mt-3">
                Welcome, <%= safeUserName %>!
            </h4>

            <p class="mb-0">
                Your safety matters to us. Stay alert and stay safe.
            </p>
        </div>
    </header>

    <main class="container py-5">

        <!-- SOS Emergency Section -->
        <section class="row mb-5">
            <div class="col-12">

                <div class="sos-card text-center">

                    <h3 class="text-danger">
                        🚨 Emergency SOS
                    </h3>

                    <p class="mt-3">
                        If you feel unsafe, use the emergency assistance option.
                    </p>

                    <button type="button"
                            class="sos-button"
                            onclick="showSOSConfirmation()">
                        🆘 SOS EMERGENCY
                    </button>

                    <p class="footer-text mt-3 mb-0">
                        This demo button does not automatically send alerts
                        or share your location.
                    </p>

                    <div id="sosMessage"
                         class="mt-3"
                         role="status"
                         aria-live="polite">
                    </div>

                </div>

            </div>
        </section>

        <!-- Dashboard Features -->
        <section class="row g-4">

            <!-- Emergency Help -->
            <div class="col-md-4">

                <div class="card feature-card">

                    <div class="feature-icon">🆘</div>

                    <h5 class="mt-3">Emergency Help</h5>

                    <p>
                        Access emergency assistance information and helplines.
                    </p>

                    <a href="emergency.jsp"
                       class="btn btn-danger">
                        Emergency Help
                    </a>

                </div>

            </div>

            <!-- Emergency Contacts -->
            <div class="col-md-4">

                <div class="card feature-card">

                    <div class="feature-icon">📞</div>

                    <h5 class="mt-3">Emergency Contacts</h5>

                    <p>
                        View, call and manage your saved emergency contacts.
                    </p>

                    <!-- Load contacts through the servlet -->
                    <a href="<%= request.getContextPath() %>/ContactListServlet"
                       class="btn btn-outline-primary w-100">
                        View Contacts
                    </a>

                    <!-- Open the contact management form -->
                    <a href="manage-contacts.jsp"
                       class="btn btn-primary w-100">
                        + Manage Emergency Contacts
                    </a>

                </div>

            </div>

            <!-- Safety Tips -->
            <div class="col-md-4">

                <div class="card feature-card">

                    <div class="feature-icon">🛡️</div>

                    <h5 class="mt-3">Safety Tips</h5>

                    <p>
                        Learn practical personal safety measures.
                    </p>

                    <a href="safety-tips.jsp"
                       class="btn btn-outline-success">
                        Read Safety Tips
                    </a>

                </div>

            </div>

        </section>

        <!-- Footer and Logout -->
        <footer class="text-center mt-5">

            <p class="footer-text">
                Stay alert. Stay connected. Stay safe.
            </p>

            <a href="<%= request.getContextPath() %>/LogoutServlet"
               class="btn btn-secondary">
                Logout
            </a>

        </footer>

    </main>

    <!-- SOS Confirmation Script -->
    <script>
        function showSOSConfirmation() {

            var confirmed = confirm(
                "Are you in an emergency? Press OK to continue."
            );

            var message = document.getElementById("sosMessage");

            if (confirmed) {

                message.innerHTML =
                    "<div class='alert alert-warning'>" +
                    "<strong>Emergency assistance information</strong><br>" +
                    "This demo has not sent an alert or shared your location." +
                    "<br>If you need immediate emergency assistance in India, " +
                    "call 112." +
                    "<br><a href='tel:112' class='btn btn-danger mt-2'>" +
                    "Call 112</a></div>";

            } else {

                message.innerHTML =
                    "<div class='alert alert-info'>" +
                    "SOS action cancelled." +
                    "</div>";
            }
        }
    </script>

</body>
</html>

