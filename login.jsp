<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Login - Women Safety</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

    <style>
        body {
            background: linear-gradient(135deg, #6f42c1, #d63384);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .login-card {
            background: white;
            width: 100%;
            max-width: 430px;
            padding: 35px;
            border-radius: 20px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.2);
        }

        .login-title {
            color: #6f42c1;
            font-weight: bold;
        }

        .form-control {
            padding: 12px;
            border-radius: 10px;
        }

        .login-btn {
            width: 100%;
            background: #6f42c1;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 10px;
            font-weight: bold;
        }

        .login-btn:hover {
            background: #59359a;
            color: white;
        }
    </style>
</head>

<body>

<div class="login-card">

    <div class="text-center mb-4">
        <div style="font-size: 45px;">&#128737;</div>

        <h2 class="login-title">Welcome Back!</h2>

        <p class="text-muted">
            Login to Women Safety &amp; Emergency
        </p>
    </div>

    <form action="LoginServlet" method="post">

        <div class="mb-3">
            <label class="form-label">Email Address</label>

            <input type="email"
                   name="email"
                   class="form-control"
                   placeholder="Enter your email"
                   required>
        </div>

        <div class="mb-4">
            <label class="form-label">Password</label>

            <input type="password"
                   name="password"
                   class="form-control"
                   placeholder="Enter your password"
                   required>
        </div>

        <button type="submit" class="login-btn">
            Login
        </button>

    </form>

    <div class="text-center mt-4">
        <p>Don't have an account?</p>

        <a href="register.jsp"
           class="btn btn-outline-primary">
            Create Account
        </a>
    </div>

    <div class="text-center mt-3">
        <a href="index.html">Back to Home</a>
    </div>

</div>

</body>
</html>