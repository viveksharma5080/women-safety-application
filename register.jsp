<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Register - Women Safety</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

    <style>
        body {
            background: linear-gradient(135deg, #6f42c1, #d63384);
            min-height: 100vh;
        }

        .register-container {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px 15px;
        }

        .register-card {
            background: white;
            width: 100%;
            max-width: 550px;
            padding: 35px;
            border-radius: 20px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.2);
        }

        .register-title {
            font-weight: bold;
            color: #6f42c1;
        }

        .form-control {
            border-radius: 10px;
            padding: 11px;
        }

        .register-btn {
            background: #6f42c1;
            color: white;
            border: none;
            border-radius: 10px;
            padding: 12px;
            font-weight: bold;
        }

        .register-btn:hover {
            background: #59359a;
            color: white;
        }

        .home-link {
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="register-container">
    <div class="register-card">

        <div class="text-center mb-4">
            <div style="font-size: 50px;">&#128737;</div>

            <h2 class="register-title">Create Your Account</h2>

            <p class="text-muted">
                Register for Women Safety &amp; Emergency
            </p>
        </div>

        <form action="RegisterServlet"
              method="post"
              accept-charset="UTF-8">

            <div class="mb-3">
                <label class="form-label">Full Name</label>

                <input type="text"
                       name="name"
                       class="form-control"
                       placeholder="Enter your full name"
                       maxlength="100"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Email Address</label>

                <input type="email"
                       name="email"
                       class="form-control"
                       placeholder="Enter your email"
                       maxlength="100"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Mobile Number</label>

                <input type="tel"
                       name="mobile"
                       class="form-control"
                       placeholder="Enter 10-digit mobile number"
                       pattern="[0-9]{10}"
                       maxlength="10"
                       inputmode="numeric"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Address</label>

                <textarea name="address"
                          class="form-control"
                          rows="3"
                          maxlength="255"
                          placeholder="Enter your address"
                          required></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">Password</label>

                <input type="password"
                       id="password"
                       name="password"
                       class="form-control"
                       minlength="8"
                       placeholder="Create a password"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Confirm Password</label>

                <input type="password"
                       id="confirmPassword"
                       name="confirmPassword"
                       class="form-control"
                       minlength="8"
                       placeholder="Confirm your password"
                       required>
            </div>

            <div class="form-check mb-3">
                <input class="form-check-input"
                       type="checkbox"
                       id="terms"
                       required>

                <label class="form-check-label" for="terms">
                    I agree to the terms and conditions.
                </label>
            </div>

            <div class="d-grid">
                <button type="submit" class="register-btn">
                    Create Account
                </button>
            </div>

        </form>

        <div class="text-center mt-4">
            <p class="mb-2">Already have an account?</p>

            <a href="login.jsp" class="btn btn-outline-primary">
                Login
            </a>
        </div>

        <div class="text-center mt-3">
            <a href="index.html" class="home-link">
                &larr; Back to Home
            </a>
        </div>

    </div>
</div>

<script>
    document.querySelector("form").addEventListener("submit", function(event) {
        var password = document.getElementById("password").value;
        var confirmPassword =
                document.getElementById("confirmPassword").value;

        if (password !== confirmPassword) {
            event.preventDefault();
            alert("Passwords do not match!");
        }
    });
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>