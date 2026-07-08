<%@ Page Language="C#" AutoEventWireup="true" %>

<%
    // This C# block checks for the error flag in the URL
    string errorMessage = "";
    if (Request.QueryString["error"] == "1")
    {
        errorMessage = "Invalid email/password, or your account is not verified. Please try again.";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Mentora</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background-image: url('https://images.unsplash.com/photo-1522202176988-66273c2fd55f?q=80&w=2071&auto=format&fit=crop');
            background-size: cover;
            background-position: center;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 24px;
        }

        .login-card {
            width: 100%;
            max-width: 420px;
            padding: 40px;
            border-radius: 20px;
            background-color: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.37);
            border: 1px solid rgba(255, 255, 255, 0.18);
            box-sizing: border-box;
        }

        .login-header {
            text-align: center;
            margin-bottom: 32px;
        }

        .login-header .fa-graduation-cap {
            font-size: 32px;
            color: #334155;
            margin-right: 8px;
        }

        .login-header h1 {
            font-size: 28px;
            font-weight: 700;
            color: #1e293b;
            display: inline-block;
            vertical-align: middle;
            margin: 0;
        }

        .form-group {
            margin-bottom: 24px;
        }

        .form-label {
            display: block;
            font-weight: 600;
            color: #475569;
            margin-bottom: 8px;
        }

        .form-input {
            width: 100%;
            padding: 12px 16px;
            font-size: 16px;
            border-radius: 8px;
            border: 1px solid #d1d5db;
            background-color: #f9fafb;
            outline: none;
            transition: box-shadow 0.2s;
            box-sizing: border-box;
        }
        
        .form-input:focus {
             border-color: #8b5cf6;
             box-shadow: 0 0 0 3px #c4b5fd;
        }

        .login-btn {
            width: 100%;
            padding: 14px;
            font-size: 16px;
            font-weight: 600;
            color: white;
            background-color: #8b5cf6;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .login-btn:hover {
            background-color: #7c3aed;
        }

        .register-link {
            text-align: center;
            margin-top: 24px;
            color: #475569;
        }

        .register-link a {
            color: #8b5cf6;
            font-weight: 600;
            text-decoration: none;
        }

        .register-link a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <!-- UPDATED: Added method and action to the form tag -->
    <form id="loginForm" method="post" action="SaveLogin.aspx" runat="server">
        <div class="login-card">
            <div class="login-header">
                <i class="fas fa-graduation-cap"></i>
                <h1>Mentora Login</h1>
            </div>

            <div class="form-group">
                <label for="email" class="form-label">Email</label>
                <!-- UPDATED: Changed id to 'email' and added name='email' -->
                <input type="text" id="email" name="email" class="form-input" placeholder="xyz@gmail.com" />
            </div>

            <div class="form-group">
                <label for="password" class="form-label">Password</label>
                <!-- UPDATED: Added name='password' -->
                <input type="password" id="password" name="password" class="form-input" placeholder="••••••••" />
            </div>
            
            <button type="submit" class="login-btn">Login</button>

            <div class="register-link">
                Don't have an account? <a href="Sign-UP.aspx">Register</a>
            </div>
        </div>
    </form>
</body>
</html>

