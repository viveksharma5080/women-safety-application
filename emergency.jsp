<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Emergency Help | Women Safety</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

    <style>
        body {
            background: #f8f5ff;
            font-family: Arial, sans-serif;
        }

        .hero {
            background: linear-gradient(135deg, #6f42c1, #d63384);
            color: white;
            padding: 40px 15px;
            text-align: center;
        }

        .help-card {
            background: white;
            border: none;
            border-radius: 18px;
            padding: 25px;
            height: 100%;
            box-shadow: 0 5px 18px rgba(0, 0, 0, 0.10);
            transition: transform 0.2s;
        }

        .help-card:hover {
            transform: translateY(-5px);
        }

        .help-icon {
            font-size: 45px;
        }

        .sos-btn {
            background: #dc3545;
            color: white;
            font-size: 20px;
            font-weight: bold;
            border-radius: 12px;
            padding: 15px 30px;
            border: none;
        }

        .sos-btn:hover {
            background: #bb2d3b;
            color: white;
        }

        .section-title {
            color: #6f42c1;
            font-weight: bold;
        }

        footer {
            background: #29233a;
            color: white;
            padding: 20px;
            text-align: center;
            margin-top: 40px;
        }
    </style>
</head>

<body>

<!-- Header -->
<nav class="navbar navbar-dark"
     style="background:#6f42c1;">

    <div class="container">

        <a class="navbar-brand fw-bold"
           href="dashboard.jsp">
            🛡️ Women Safety
        </a>

        <a href="dashboard.jsp"
           class="btn btn-light">
            Back to Dashboard
        </a>

    </div>

</nav>


<!-- Hero Section -->
<section class="hero">

    <div class="container">

        <h1>🆘 Emergency Help</h1>

        <p class="lead mt-3">
            Your safety matters. Get help when you need it.
        </p>

        <p>
            In an emergency in India, call 112.
        </p>

        <a href="tel:112"
           class="btn sos-btn mt-3">
            📞 CALL EMERGENCY 112
        </a>

        <p class="mt-3 mb-0">
            Calling works only on a device with calling capability.
        </p>

    </div>

</section>


<!-- Emergency Services -->
<div class="container py-5">

    <h2 class="section-title text-center mb-4">
        Emergency Services
    </h2>

    <div class="row g-4">

        <!-- Police -->
        <div class="col-md-4">

            <div class="help-card text-center">

                <div class="help-icon">👮</div>

                <h4 class="mt-3">Police</h4>

                <p>
                    Contact emergency services when you face
                    immediate danger.
                </p>

                <h3 class="text-danger">112</h3>

                <a href="tel:112"
                   class="btn btn-danger">
                    Call Emergency
                </a>

            </div>

        </div>


        <!-- Ambulance -->
        <div class="col-md-4">

            <div class="help-card text-center">

                <div class="help-icon">🚑</div>

                <h4 class="mt-3">Medical Emergency</h4>

                <p>
                    For urgent medical assistance, contact
                    the appropriate local emergency service.
                </p>

                <h3 class="text-success">108</h3>

                <a href="tel:108"
                   class="btn btn-success">
                    Call Ambulance
                </a>

                <p class="small text-muted mt-2">
                    Availability may vary by location.
                </p>

            </div>

        </div>


        <!-- Women Helpline -->
        <div class="col-md-4">

            <div class="help-card text-center">

                <div class="help-icon">👩</div>

                <h4 class="mt-3">Women Helpline</h4>

                <p>
                    Seek assistance for women-related safety
                    concerns and emergencies.
                </p>

                <h3 class="text-primary">181</h3>

                <a href="tel:181"
                   class="btn btn-primary">
                    Call Women Helpline
                </a>

                <p class="small text-muted mt-2">
                    Service availability varies by state.
                </p>

            </div>

        </div>

    </div>


    <!-- Safety Tips -->
    <div class="mt-5">

        <h2 class="section-title text-center mb-4">
            Important Safety Tips
        </h2>

        <div class="alert alert-info">

            <ul class="mb-0">

                <li class="mb-2">
                    In immediate danger, move to a safer public
                    place if possible.
                </li>

                <li class="mb-2">
                    Call 112 when you need emergency assistance.
                </li>

                <li class="mb-2">
                    Share your location with a trusted person
                    when it is safe to do so.
                </li>

                <li class="mb-2">
                    Keep important emergency contacts accessible.
                </li>

                <li>
                    Do not put yourself at further risk to collect
                    evidence or use this application.
                </li>

            </ul>

        </div>

    </div>


    <!-- Personal Safety Reminder -->
    <div class="alert alert-warning mt-4">

        <h5>⚠️ Important Notice</h5>

        <p class="mb-0">
            This website is a safety-support tool. It does not
            automatically alert the police, send your live location,
            or guarantee emergency assistance. For immediate danger,
            contact the appropriate emergency service directly.
        </p>

    </div>


    <div class="text-center mt-4">

        <a href="dashboard.jsp"
           class="btn btn-outline-secondary">
            ← Return to Dashboard
        </a>

    </div>

</div>


<!-- Footer -->
<footer>

    <p class="mb-1">
        Women Safety &amp; Emergency Web Application
    </p>

    <p class="mb-0">
        Stay Alert • Stay Connected • Stay Safe
    </p>

</footer>

</body>
</html>