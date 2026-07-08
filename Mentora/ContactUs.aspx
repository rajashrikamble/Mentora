<%@ Page Language="C#" AutoEventWireup="true" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us - Mentora</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        /* A simpler version of the CSS */
        body { margin: 0; font-family: 'Segoe UI', sans-serif; color: #334155; }
        a { text-decoration: none; color: inherit; }
        .container { width: 90%; max-width: 900px; margin: 0 auto; }

        /* Header and Footer Styles (same as before) */
        .navbar { display: flex; justify-content: space-between; align-items: center; padding: 20px 0; border-bottom: 1px solid #f1f5f9; }
        .navbar .brand { display: flex; align-items: center; gap: 10px; font-size: 24px; font-weight: bold; }
        .navbar .brand i { color: #8b5cf6; }
        .navbar .nav-links a { margin-left: 24px; font-weight: 600; }
        .navbar .nav-actions .btn { margin-left: 12px; padding: 10px 20px; border-radius: 8px; font-weight: 600; }
        .btn-secondary { background-color: #f1f5f9; }
        .btn-primary { background-color: #8b5cf6; color: white; }
        .footer { background-color: #1e293b; color: #cbd5e1; text-align: center; padding: 40px 20px; }

        /* Page Content Styles */
        .page-header { padding: 60px 20px; text-align: center; background-color: #f8fafc; }
        .page-header h1 { font-size: 40px; font-weight: bold; color: #1e293b; }
        
        .content-section { padding: 60px 0; }
        .content-block { margin-bottom: 48px; }
        .content-block h2 { font-size: 28px; font-weight: bold; color: #1e293b; margin-top: 0; }
        .content-block p { font-size: 16px; line-height: 1.7; color: #475569; }
        .content-block i { color: #8b5cf6; width: 20px; margin-right: 10px; }

        /* Form Styles */
        .form-group { margin-bottom: 20px; }
        .form-label { display: block; font-weight: 600; margin-bottom: 8px; }
        .form-input, .form-textarea { width: 100%; padding: 12px; border: 1px solid #d1d5db; border-radius: 6px; box-sizing: border-box; font-size: 16px; }
        .form-textarea { min-height: 120px; resize: vertical; }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <header>
        <div class="container">
            <div class="navbar">
                <a href="HomePage.aspx" class="brand"><i class="fas fa-graduation-cap"></i><span>Mentora</span></a>
                <div class="nav-links">
                    <a href="HomePage.aspx">Home</a>
                    <a href="Courses.aspx">Courses</a>
                    <a href="AboutUs.aspx">About Us</a>
                    <a href="ContactUs.aspx">Contact</a>
                </div>
                <div class="nav-actions">
                    <a href="Login.aspx" class="btn btn-secondary">Login</a>
                    <a href="Sign-Up.aspx" class="btn btn-primary">Sign Up</a>
                </div>
            </div>
        </div>
    </header>

    <main>
        <section class="page-header">
            <h1>Get In Touch</h1>
        </section>

        <section class="container content-section">
            <!-- Contact Details Block -->
            <div class="content-block">
                <h2>Contact Information</h2>
                <p>Have a question or need support? Reach out to us through any of the channels below.</p>
                <p><i class="fas fa-map-marker-alt"></i> 123 Learning Lane, Pune, MH, India</p>
                <p><i class="fas fa-envelope"></i> <a href="mailto:shaikhmehtab2779@gmail.com">shaikhmehtab2779@gmail.com</a></p>
                <p><i class="fas fa-phone"></i> +91 81778270303</p>
            </div>

            <!-- Contact Form Block -->
            <div class="content-block">
                <h2>Send Us a Message</h2>
                <form action="https://formspree.io/f/mblzyqdz" method="post">
                    <div class="form-group">
                        <label for="name" class="form-label">Full Name</label>
                        <input type="text" id="name" name="Name" class="form-input" required>
                    </div>
                    <div class="form-group">
                        <label for="email" class="form-label">Email Address</label>
                        <input type="email" id="email" name="Email" class="form-input" required>
                    </div>
                    <div class="form-group">
                        <label for="message" class="form-label">Message</label>
                        <textarea id="message" name="Message"class="form-textarea" required></textarea>
                    </div>
                    <button type="submit" class="btn btn-primary" style="width: 100%; padding: 14px;">Send Message</button>
                </form>
            </div>
        </section>
    </main>

    <!-- Footer -->
    <footer class="footer">
        <div class="container"><p>&copy; 2025 Mentora. All rights reserved.</p></div>
    </footer>
</body>
</html>

