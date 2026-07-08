<%@ Page Language="C#" AutoEventWireup="true" %>

<%
    // --- PAGE PROTECTION ---
    if (Session["UserID"] == null || Session["Role"] == null || Session["Role"].ToString() != "Student")
    {
        Response.Redirect("../Login.aspx");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard - Mentora</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        /* --- Simple CSS for the Student Dashboard (Consistent with Instructor) --- */
        body { margin: 0; background-color: #f1f5f9; font-family: sans-serif; color: #334155; }
        a { text-decoration: none; color: inherit; }
        .dashboard-layout { display: flex; min-height: 100vh; }
        .sidebar { width: 256px; background-color: #ffffff; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); flex-shrink: 0; position: relative; }
        .sidebar-header { padding: 24px; display: flex; align-items: center; gap: 12px; }
        .sidebar-header .fa-graduation-cap { font-size: 30px; color: #8b5cf6; }
        .sidebar-header .brand-name { font-size: 24px; font-weight: bold; color: #1e293b; }
        .sidebar-nav { margin-top: 24px; }
        .sidebar-nav a { display: flex; align-items: center; padding: 12px 24px; color: #475569; gap: 16px; }
        .sidebar-nav a:hover { background-color: #f8fafc; }
        .sidebar-nav a.active { background-color: #ede9fe; color: #8b5cf6; font-weight: 600; border-right: 4px solid #8b5cf6; }
        .sidebar-nav i { width: 24px; text-align: center; }
        .sidebar-footer { position: absolute; bottom: 0; width: 100%; padding: 24px; box-sizing: border-box; }
        .sidebar-footer a { display: flex; align-items: center; gap: 16px; }
        .main-content { flex-grow: 1; padding: 32px; overflow-y: auto; }
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 32px; }
        .search-bar { position: relative; width: 100%; max-width: 448px; }
        .search-bar i { position: absolute; left: 16px; top: 50%; transform: translateY(-50%); color: #9ca3af; }
        .search-bar input { width: 100%; background-color: white; border-radius: 8px; padding: 12px 16px 12px 48px; border: 1px solid #e5e7eb; outline: none; box-sizing: border-box; }
        .header-profile { display: flex; align-items: center; gap: 12px; }
        .header-profile img { width: 40px; height: 40px; border-radius: 50%; }
        .header-profile .user-name { font-weight: 600; color: #1e293b; }
        .header-profile .user-role { font-size: 14px; color: #64748b; }
        .welcome-banner { background-color: #8b5cf6; color: white; padding: 32px; border-radius: 12px; box-shadow: 0 10px 15px -3px rgb(0 0 0 / 0.1); margin-bottom: 40px; }
        .welcome-banner h1 { font-size: 30px; font-weight: bold; margin: 0; }
        .welcome-banner p { margin: 8px 0 0 0; color: #ddd6fe; }
        .section-title { font-size: 24px; font-weight: bold; color: #1e293b; margin-bottom: 24px; }
        .courses-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 24px; }
        .course-card { background-color: white; border-radius: 12px; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); overflow: hidden; transition: all 0.3s; }
        .course-card:hover { transform: translateY(-4px); box-shadow: 0 10px 15px -3px rgb(0 0 0 / 0.1); }
        .course-card img { width: 100%; height: 160px; object-fit: cover; }
        .course-card-content { padding: 20px; }
        .course-card h3 { font-size: 18px; font-weight: 600; margin: 0; }
        .course-card .instructor-name { font-size: 14px; color: #64748b; margin-top: 4px; }
        .progress-bar-container { background-color: #e5e7eb; border-radius: 999px; height: 8px; margin-top: 16px; }
        .progress-bar { background-color: #8b5cf6; height: 100%; border-radius: 999px; }
        .continue-btn { display: block; background-color: #ede9fe; color: #8b5cf6; text-align: center; font-weight: 600; padding: 12px; margin-top: 20px; border-radius: 8px; }
        .continue-btn:hover { background-color: #ddd6fe; }
    </style>
</head>
<body>

    <div class="dashboard-layout">
        <!-- Sidebar Navigation -->
        <aside class="sidebar">
            <div class="sidebar-header">
                <i class="fas fa-graduation-cap"></i>
                <span class="brand-name">Mentora</span>
            </div>
            <nav class="sidebar-nav">
                <a href="./StudentDashboard.aspx" class="active"><i class="fas fa-tachometer-alt"></i><span>Dashboard</span></a>
                <a href="./MyCourses.aspx"><i class="fas fa-book-open"></i><span>My Courses</span></a>
                <a href="./BrowseCourses.aspx"><i class="fas fa-store"></i><span>Browse Courses</span></a>
                <a href="./MyAssignments.aspx"><i class="fas fa-tasks"></i><span>Assignments</span></a>
                <a href="MyQuizzes.aspx"><i class="fas fa-question-circle"></i><span>Quizzes</span></a>
                <a href="MyResults.aspx"><i class="fas fa-poll"></i><span>Results</span></a>
            </nav>
            <div class="sidebar-footer">
                <a href="../Logout.aspx">
                    <i class="fas fa-sign-out-alt"></i>
                    <span>Logout</span>
                </a>
            </div>
        </aside>

        <!-- Main Content Area -->
        <main class="main-content">
            <header class="header">
                <div class="search-bar">
                    <i class="fas fa-search"></i>
                    <input type="text" placeholder="Search your courses...">
                </div>
                <div class="header-profile">
                    <img src="https://i.pravatar.cc/40?u=student" alt="Student">
                    <div>
                        <p class="user-name"><%= Session["FullName"] %></p>
                        <p class="user-role"><%= Session["Role"] %></p>
                    </div>
                </div>
            </header>

            <div class="welcome-banner">
                <h1>Welcome back, <%= Session["FullName"].ToString().Split(' ')[0] %>!</h1>
                <p>Keep up the great work and continue your learning journey.</p>
            </div>

            <h2 class="section-title">My Enrolled Courses</h2>
            <div class="courses-grid">
                <!-- Example Course Card 1 (This would be generated from the database) -->
                <div class="course-card">
                    <img src="https://images.unsplash.com/photo-1542831371-29b0f74f9713?q=80&w=2070&auto=format&fit=crop" alt="Course Thumbnail">
                    <div class="course-card-content">
                        <h3>Introduction to Web Development</h3>
                        <p class="instructor-name">by Prof. Sapna Chavan</p>
                        <div class="progress-bar-container">
                            <div class="progress-bar" style="width: 75%;"></div>
                        </div>
                        <a href="#" class="continue-btn">Continue Learning</a>
                    </div>
                </div>

                <!-- Example Course Card 2 -->
                <div class="course-card">
                    <img src="https://images.unsplash.com/photo-1551288049-bebda4e38f71?q=80&w=2070&auto=format&fit=crop" alt="Course Thumbnail">
                    <div class="course-card-content">
                        <h3>Advanced Data Analysis</h3>
                        <p class="instructor-name">by Dr. Sana Shaikh</p>
                        <div class="progress-bar-container">
                            <div class="progress-bar" style="width: 30%;"></div>
                        </div>
                        <a href="#" class="continue-btn">Continue Learning</a>
                    </div>
                </div>
                <!-- More course cards would be added here dynamically -->
            </div>
        </main>
    </div>

</body>
</html>

