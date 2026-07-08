<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="HomePage.aspx.cs" Inherits="Mentora.HomePage" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome to Mentora - Your Online Learning Platform</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        /* --- Simple CSS for the Home Page --- */
        body { 
            margin: 0; 
            font-family: 'Segoe UI', sans-serif; 
            color: #334155; /* slate-700 */
            background-color: #ffffff;
        }
        a { text-decoration: none; color: inherit; }
        .container { 
            width: 90%; 
            max-width: 1200px; 
            margin: 0 auto; 
        }

        /* --- Navigation Bar --- */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 0;
            background-color: white;
            border-bottom: 1px solid #f1f5f9;
        }
        .navbar .brand {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 24px;
            font-weight: bold;
            color: #1e293b;
        }
        .navbar .brand i { color: #8b5cf6; }
        .navbar .nav-links a {
            margin-left: 24px;
            font-weight: 600;
            color: #475569;
        }
        .navbar .nav-actions .btn {
            margin-left: 12px;
            padding: 10px 20px;
            border-radius: 8px;
            font-weight: 600;
        }
        .btn-secondary { background-color: #f1f5f9; color: #475569; }
        .btn-primary { background-color: #8b5cf6; color: white; }

        /* --- Hero Section --- */
        .hero-section {
            text-align: center;
            padding: 80px 20px;
            background-color: #f8fafc;
            background-image: url('https://images.unsplash.com/photo-1522202176988-66273c2fd55f?q=80&w=2071&auto=format&fit=crop');
            background-size: cover;
            background-position: center;
            color: white;
        }
        .hero-content {
             background-color: rgba(0,0,0,0.5);
             padding: 40px;
             border-radius: 12px;
             display: inline-block;
        }
        .hero-section h1 {
            font-size: 48px;
            font-weight: bold;
            margin: 0;
        }
        .hero-section p {
            font-size: 18px;
            max-width: 600px;
            margin: 16px auto 32px auto;
        }

        /* --- Features Section --- */
        .features-section {
            padding: 80px 0;
            text-align: center;
        }
        .section-title { font-size: 36px; font-weight: bold; color: #1e293b; margin-bottom: 48px; }
        .features-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 32px;
        }
        .feature-card {
            background-color: #ffffff;
            padding: 32px;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.05);
        }
        .feature-card i { font-size: 40px; color: #8b5cf6; }
        .feature-card h3 { font-size: 20px; font-weight: bold; margin: 16px 0 8px 0; }
        .feature-card p { color: #64748b; }

        /* --- Featured Courses Section --- */
        .courses-section {
            padding: 80px 0;
            background-color: #f8fafc;
        }
        .courses-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 32px;
        }
        .course-card {
            background-color: white;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.05);
            overflow: hidden;
        }
        .course-card img { width: 100%; height: 200px; object-fit: cover; }
        .course-card-content { padding: 20px; }
        .course-card h3 { font-size: 18px; font-weight: 600; margin: 0; }
        .course-card p { font-size: 14px; color: #64748b; margin-top: 4px; }

        /* --- Footer --- */
        .footer {
            background-color: #1e293b;
            color: #cbd5e1;
            text-align: center;
            padding: 40px 20px;
        }
    </style>
</head>
<body>

    <!-- Navigation Bar -->
    <header>
        <div class="container">
            <div class="navbar">
                <a href="./HomePage.aspx" class="brand">
                    <i class="fas fa-graduation-cap"></i>
                    <span>Mentora</span>
                </a>
                <div class="nav-links">
                    <a href="Home.aspx">Home</a>
                    <a href="Courses.aspx">Courses</a>
                    <a href="AboutUs.aspx">About Us</a>
                    <a href="ContactUs.aspx">Contact Us</a>
                </div>
                <div class="nav-actions">
                    <a href="Login.aspx" class="btn btn-secondary">Login</a>
                    <a href="Sign-Up.aspx" class="btn btn-primary">Sign Up</a>
                </div>
            </div>
        </div>
    </header>

    <!-- Hero Section -->
    <main>
        <section class="hero-section">
            <div class="hero-content">
                <h1>Unlock Your Potential with Mentora</h1>
                <p>Join thousands of learners and instructors on a journey to master new skills. High-quality courses at your fingertips.</p>
                <a href="Sign-Up.aspx" class="btn btn-primary" style="font-size: 18px; padding: 14px 28px;">Get Started for Free</a>
            </div>
        </section>

        <!-- Features Section -->
        <section class="features-section">
            <div class="container">
                <h2 class="section-title">Why Choose Mentora?</h2>
                <div class="features-grid">
                    <div class="feature-card">
                        <i class="fas fa-chalkboard-teacher"></i>
                        <h3>Expert Instructors</h3>
                        <p>Learn from industry experts who are passionate about teaching and bring real-world experience to every course.</p>
                    </div>
                    <div class="feature-card">
                        <i class="fas fa-laptop-code"></i>
                        <h3>Interactive Learning</h3>
                        <p>Engage with hands-on projects, quizzes, and assignments that reinforce your learning and build practical skills.</p>
                    </div>
                    <div class="feature-card">
                        <i class="fas fa-clock"></i>
                        <h3>Flexible Schedule</h3>
                        <p>Learn at your own pace with on-demand video lectures and downloadable resources accessible anytime, anywhere.</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- Featured Courses Section -->
        <section class="courses-section">
            <div class="container">
                <h2 class="section-title" style="text-align:center;">Explore Our Popular Courses</h2>
                <div class="courses-grid">
                    <!-- Example Course 1 -->
                    <div class="course-card">
                        <img src="https://placehold.co/600x400/3B82F6/FFFFFF?text=Web+Dev" alt="Web Development">
                        <div class="course-card-content">
                            <h3>Introduction to Web Development</h3>
                            <p>by Prof. Sapna Chavan</p>
                        </div>
                    </div>
                    <!-- Example Course 2 -->
                    <div class="course-card">
                        <img src="https://placehold.co/600x400/10B981/FFFFFF?text=Data+Science" alt="Data Science">
                        <div class="course-card-content">
                            <h3>Advanced Data Analysis</h3>
                            <p>by Dr. Sana Shaikh</p>
                        </div>
                    </div>
                    <!-- Example Course 3 -->
                    <div class="course-card">
                        <img src="https://placehold.co/600x400/F59E0B/FFFFFF?text=Marketing" alt="Marketing">
                        <div class="course-card-content">
                            <h3>Social Media Marketing Masterclass</h3>
                            <p>by Prof. Sapna Chavan</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <p>&copy; 2025 Mentora. All rights reserved.</p>
        </div>
    </footer>

</body>
</html>

