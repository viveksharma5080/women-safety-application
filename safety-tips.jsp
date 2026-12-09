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

    <title>Safety Tips | Women Safety</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

    <style>
        body {
            background: #f8f5ff;
            font-family: Arial, sans-serif;
        }

        .navbar {
            background: #6f42c1;
            padding: 15px 0;
        }

        .navbar-brand {
            color: white;
            font-size: 24px;
            font-weight: bold;
        }

        .navbar-brand:hover {
            color: white;
        }

        .hero {
            background: linear-gradient(135deg, #6f42c1, #d63384);
            color: white;
            padding: 55px 20px;
            text-align: center;
        }

        .hero h1 {
            font-size: 42px;
            font-weight: bold;
        }

        .tip-card {
            background: white;
            border-radius: 16px;
            padding: 25px;
            height: 100%;
            box-shadow: 0 5px 20px rgba(0,0,0,0.08);
            transition: transform 0.2s;
        }

        .tip-card:hover {
            transform: translateY(-5px);
        }

        .tip-icon {
            font-size: 42px;
            margin-bottom: 15px;
        }

        .tip-card h3 {
            color: #6f42c1;
            font-size: 23px;
            margin-bottom: 15px;
        }

        .tip-card ul {
            padding-left: 20px;
        }

        .tip-card li {
            margin-bottom: 10px;
            line-height: 1.5;
        }

        .emergency-box {
            background: #fff0f0;
            border-left: 5px solid #dc3545;
            border-radius: 10px;
            padding: 25px;
        }

        .footer {
            background: #6f42c1;
            color: white;
            padding: 20px;
            text-align: center;
            margin-top: 40px;
        }

        @media (max-width: 576px) {
            .hero h1 {
                font-size: 30px;
            }
        }
    </style>
</head>

<body>

<!-- Navigation -->
<nav class="navbar">
    <div class="container d-flex justify-content-between align-items-center">

        <a class="navbar-brand" href="dashboard.jsp">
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

        <h1>🛡️ Safety Tips</h1>

        <p class="lead mt-3">
            Stay Alert, Stay Confident, Stay Safe.
        </p>

        <p>
            Simple safety practices for everyday life.
        </p>

    </div>

</section>

<!-- Safety Tips -->
<section class="container py-5">

    <div class="row g-4">

        <!-- Home Safety -->
        <div class="col-md-6 col-lg-4">

            <div class="tip-card">

                <div class="tip-icon">🏠</div>

                <h3>Home Safety</h3>

                <ul>
                    <li>Keep doors and windows locked when needed.</li>
                    <li>Do not share your home access details with strangers.</li>
                    <li>Verify visitors before opening the door.</li>
                    <li>Keep emergency contacts easily accessible.</li>
                </ul>

            </div>

        </div>

        <!-- Travel Safety -->
        <div class="col-md-6 col-lg-4">

            <div class="tip-card">

                <div class="tip-icon">🚕</div>

                <h3>Travel Safety</h3>

                <ul>
                    <li>Plan your route before travelling.</li>
                    <li>Use trusted transport services whenever possible.</li>
                    <li>Share your trip details with a trusted person.</li>
                    <li>If you feel unsafe, move towards a public place.</li>
                </ul>

            </div>

        </div>

        <!-- Online Safety -->
        <div class="col-md-6 col-lg-4">

            <div class="tip-card">

                <div class="tip-icon">📱</div>

                <h3>Online Safety</h3>

                <ul>
                    <li>Never share passwords or OTPs with anyone.</li>
                    <li>Use strong and unique passwords.</li>
                    <li>Review privacy settings on social media.</li>
                    <li>Block and report threatening online accounts.</li>
                </ul>

            </div>

        </div>

        <!-- Emergency Safety -->
        <div class="col-md-6 col-lg-4">

            <div class="tip-card">

                <div class="tip-icon">🚨</div>

                <h3>Emergency Safety</h3>

                <ul>
                    <li>Keep important emergency numbers available.</li>
                    <li>Contact a trusted person if you feel threatened.</li>
                    <li>Move to a safer public location if possible.</li>
                    <li>Call emergency services when immediate help is needed.</li>
                </ul>

            </div>

        </div>

        <!-- Public Place Safety -->
        <div class="col-md-6 col-lg-4">

            <div class="tip-card">

                <div class="tip-icon">🏙️</div>

                <h3>Public Place Safety</h3>

                <ul>
                    <li>Stay aware of your surroundings.</li>
                    <li>Keep your phone charged when travelling.</li>
                    <li>Seek help from trusted staff or authorities if needed.</li>
                    <li>Trust your instincts and leave uncomfortable situations.</li>
                </ul>

            </div>

        </div>

        <!-- Digital Privacy -->
        <div class="col-md-6 col-lg-4">

            <div class="tip-card">

                <div class="tip-icon">🔐</div>

                <h3>Digital Privacy</h3>

                <ul>
                    <li>Check app permissions regularly.</li>
                    <li>Turn off unnecessary location sharing.</li>
                    <li>Avoid sharing sensitive personal information publicly.</li>
                    <li>Use two-factor authentication where available.</li>
                </ul>

            </div>

        </div>

    </div>

</section>

<!-- Emergency Notice -->
<section class="container">

    <div class="emergency-box">

        <h3 class="text-danger">🚨 Need Emergency Help?</h3>

        <p class="mb-3">
            If you are in immediate danger in India, call
            <strong>112</strong> for emergency assistance.
        </p>

        <a href="emergency.jsp"
           class="btn btn-danger">
            Open Emergency Help
        </a>

    </div>

</section>

<!-- Footer -->
<footer class="footer">

    <p class="mb-1">
        🛡️ Women Safety & Emergency
    </p>

    <small>
        Awareness, preparedness and support.
    </small>

</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>