<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Courses.aspx.cs" Inherits="Mentora.Courses" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Our Courses - Mentora</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        /* This uses the same simple CSS from your HomePage.aspx */
        body { margin: 0; font-family: 'Segoe UI', sans-serif; color: #334155; }
        a { text-decoration: none; color: inherit; }
        .container { width: 90%; max-width: 1200px; margin: 0 auto; }
        
        /* Header and Footer */
        .navbar { display: flex; justify-content: space-between; align-items: center; padding: 20px 0; border-bottom: 1px solid #f1f5f9; }
        .navbar .brand { display: flex; align-items: center; gap: 10px; font-size: 24px; font-weight: bold; }
        .navbar .brand i { color: #8b5cf6; }
        .navbar .nav-links a { margin-left: 24px; font-weight: 600; }
        .navbar .nav-actions .btn { margin-left: 12px; padding: 10px 20px; border-radius: 8px; font-weight: 600; }
        .btn-secondary { background-color: #f1f5f9; }
        .btn-primary { background-color: #8b5cf6; color: white; }
        .footer { background-color: #1e293b; color: #cbd5e1; text-align: center; padding: 40px 20px; }

        /* Page Content */
        .page-header { padding: 60px 20px; text-align: center; background-color: #f8fafc; }
        .page-header h1 { font-size: 40px; font-weight: bold; color: #1e293b; }
        
        .courses-section { padding: 60px 0; }
        .courses-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(320px, 1fr)); gap: 32px; }
        .course-card { background-color: white; border-radius: 12px; box-shadow: 0 4px 10px rgba(0,0,0,0.05); overflow: hidden; display: flex; flex-direction: column; }
        .course-card img { width: 100%; height: 200px; object-fit: cover; }
        .course-card-content { padding: 24px; flex-grow: 1; display: flex; flex-direction: column; }
        .course-card h3 { font-size: 20px; font-weight: 600; margin: 0; }
        .course-card .instructor-name { font-size: 14px; color: #64748b; margin: 8px 0 16px 0; }
        .course-card .description { color: #475569; flex-grow: 1; }
        .course-card .enroll-btn { display: block; background-color: #8b5cf6; color: white; text-align: center; font-weight: 600; padding: 12px; margin-top: 20px; border-radius: 8px; }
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
                    <a href="Courses.aspx">Courses</a>
                    <a href="AboutUs.aspx">About Us</a>
                    <a href="Contact.aspx">Contact</a>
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
            <h1>Our Courses</h1>
        </section>

        <section class="container courses-section">
            <div class="courses-grid">
                <!-- Sample Course 1 -->
                <div class="course-card">
                    <!-- UPDATED: Relevant image for Web Development -->
                    <img src="https://images.unsplash.com/photo-1542831371-29b0f74f9713?q=80&w=2070&auto=format&fit=crop" alt="Web Development Course">
                    <div class="course-card-content">
                        <h3>Introduction to Web Development</h3>
                        <p class="instructor-name">by Prof. Sapna Chavan</p>
                        <p class="description">Learn the fundamentals of HTML, CSS, and JavaScript to build modern, responsive websites from scratch.</p>
                        <a href="Signup.aspx" class="enroll-btn">Enroll Now</a>
                    </div>
                </div>

                <!-- Sample Course 2 -->
                <div class="course-card">
                    <!-- UPDATED: Relevant image for Data Science -->
                    <img src="https://images.unsplash.com/photo-1551288049-bebda4e38f71?q=80&w=2070&auto=format&fit=crop" alt="Data Science Course">
                    <div class="course-card-content">
                        <h3>Advanced Data Analysis with Python</h3>
                        <p class="instructor-name">by Dr. Sana Shaikh</p>
                        <p class="description">Dive deep into data analysis using Python libraries like Pandas, NumPy, and Matplotlib to uncover insights.</p>
                        <a href="Signup.aspx" class="enroll-btn">Enroll Now</a>
                    </div>
                </div>

                <!-- Sample Course 3 -->
                <div class="course-card">
                    <!-- UPDATED: Relevant image for C# -->
                    <img src="https://images.unsplash.com/photo-1579820010410-c10411aaaa88?q=80&w=2070&auto=format&fit=crop" alt="C# Development Course">
                    <div class="course-card-content">
                        <h3>Learn C# in 30 Days</h3>
                        <p class="instructor-name">by Prof. Sapna Chavan</p>
                        <p class="description">A comprehensive guide to mastering the C# language, from basic syntax to advanced object-oriented concepts.</p>
                        <a href="Signup.aspx" class="enroll-btn">Enroll Now</a>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <!-- Footer -->
    <footer class="footer">
        <div class="container"><p>&copy; 2025 Mentora. All rights reserved.</p></div>
    </footer>
</body>
</html>


