<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AboutUs.aspx.cs" Inherits="Mentora.AboutUs" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Mentora</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        /* This uses the same simple CSS from your HomePage.aspx */
        body { margin: 0; font-family: 'Segoe UI', sans-serif; color: #334155; }
        a { text-decoration: none; color: inherit; }
        .container { width: 90%; max-width: 1200px; margin: 0 auto; }
        .navbar { display: flex; justify-content: space-between; align-items: center; padding: 20px 0; border-bottom: 1px solid #f1f5f9; }
        .navbar .brand { display: flex; align-items: center; gap: 10px; font-size: 24px; font-weight: bold; }
        .navbar .brand i { color: #8b5cf6; }
        .navbar .nav-links a { margin-left: 24px; font-weight: 600; }
        .navbar .nav-actions .btn { margin-left: 12px; padding: 10px 20px; border-radius: 8px; font-weight: 600; }
        .btn-secondary { background-color: #f1f5f9; }
        .btn-primary { background-color: #8b5cf6; color: white; }
        
        .page-header { padding: 60px 20px; text-align: center; background-color: #f8fafc; }
        .page-header h1 { font-size: 40px; font-weight: bold; color: #1e293b; }
        
        .content-section { padding: 60px 0; max-width: 800px; }
        .content-section h2 { font-size: 28px; font-weight: bold; color: #1e293b; }
        .content-section p { font-size: 16px; line-height: 1.7; color: #475569; }

        .footer { background-color: #1e293b; color: #cbd5e1; text-align: center; padding: 40px 20px; }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <header>
        <div class="container">
            <div class="navbar">
                <a href="HomePage.aspx" class="brand"><i class="fas fa-graduation-cap"></i><span>Mentora</span></a>
                <div class="nav-links">
                    <a href="Home.aspx">Home</a>
                    <a href="HomePage.aspx">Courses</a>
                    <a href="Courses.aspx">Courses</a>
                    <a href="AboutUs.aspx">About Us</a>
                    <a href="ContactUs.aspx">Contact</a>
                </div>
                <div class="nav-actions">
                    <a href="Login.aspx" class="btn btn-secondary">Login</a>
                    <a href="Signup.aspx" class="btn btn-primary">Sign Up</a>
                </div>
            </div>
        </div>
    </header>

    <main>
        <section class="page-header">
            <h1>About Mentora</h1>
        </section>

        <section class="container content-section">
            <h2>Our Mission</h2>
            <p>At Mentora, our mission is to make quality education accessible to everyone, everywhere. We believe that learning is a lifelong journey, and we are committed to providing a platform that empowers both learners and instructors to achieve their full potential. We strive to create an engaging and interactive learning environment where knowledge can be shared and new skills can be mastered.</p>
            
            <h2>Our Vision</h2>
            <p>Our vision is to become a leading global destination for online learning, renowned for our expert-led courses and supportive community. We aim to bridge the gap between traditional education and the demands of the modern workforce by offering practical, real-world skills that are immediately applicable. We envision a world where anyone with an internet connection can unlock new opportunities through education.</p>
        </section>
    </main>

    <!-- Footer -->
    <footer class="footer">
        <div class="container"><p>&copy; 2025 Mentora. All rights reserved.</p></div>
    </footer>
</body>
</html>
