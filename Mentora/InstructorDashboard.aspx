<%@ Page Language="C#" AutoEventWireup="true" %>

<%
    // --- PAGE PROTECTION ---
    if (Session["UserID"] == null || Session["Role"] == null || Session["Role"].ToString() != "Instructor")
    {
        Response.Redirect("Login.aspx");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Instructor Dashboard - Mentora</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        /* --- Simple CSS for the Instructor Dashboard --- */
        body {
            margin: 0;
            background-color: #f1f5f9; /* slate-100 */
            font-family: sans-serif;
            color: #334155; /* slate-700 */
        }
        a { text-decoration: none; color: inherit; }

        /* --- Main Layout --- */
        .dashboard-layout { display: flex; min-height: 100vh; }

        /* --- Sidebar --- */
        .sidebar {
            width: 256px;
            background-color: #ffffff;
            box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1);
            flex-shrink: 0;
            position: relative;
        }
        .sidebar-header {
            padding: 24px;
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .sidebar-header .fa-graduation-cap { font-size: 30px; color: #8b5cf6; }
        .sidebar-header .brand-name { font-size: 24px; font-weight: bold; color: #1e293b; }
        .sidebar-nav { margin-top: 24px; }
        .sidebar-nav a {
            display: flex;
            align-items: center;
            padding: 12px 24px;
            color: #475569;
            gap: 16px;
        }
        .sidebar-nav a:hover { background-color: #f8fafc; }
        .sidebar-nav a.active {
            background-color: #ede9fe;
            color: #8b5cf6;
            font-weight: 600;
            border-right: 4px solid #8b5cf6;
        }
        .sidebar-nav i { width: 24px; text-align: center; }
        .sidebar-footer {
            position: absolute;
            bottom: 0;
            width: 100%;
            padding: 24px;
            box-sizing: border-box;
        }
        .sidebar-footer a:hover { color: #8b5cf6; }

        /* --- Main Content --- */
        .main-content {
            flex-grow: 1;
            padding: 32px;
            overflow-y: auto;
        }
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 32px;
        }
        .search-bar { position: relative; width: 100%; max-width: 448px; }
        .search-bar i { position: absolute; left: 16px; top: 50%; transform: translateY(-50%); color: #9ca3af; }
        .search-bar input {
            width: 100%; background-color: white; border-radius: 8px;
            padding: 12px 16px 12px 48px; border: 1px solid #e5e7eb; outline: none; box-sizing: border-box;
        }
        .search-bar input:focus { border-color: #a78bfa; box-shadow: 0 0 0 2px #c4b5fd; }
        .header-profile { display: flex; align-items: center; gap: 12px; }
        .header-profile img { width: 40px; height: 40px; border-radius: 50%; }
        .header-profile .user-name { font-weight: 600; color: #1e293b; }
        .header-profile .user-role { font-size: 14px; color: #64748b; }

        /* --- Welcome Banner & Cards --- */
        .welcome-banner {
            background-color: #8b5cf6;
            color: white;
            padding: 32px;
            border-radius: 12px;
            box-shadow: 0 10px 15px -3px rgb(0 0 0 / 0.1);
            margin-bottom: 40px;
        }
        .welcome-banner h1 { font-size: 30px; font-weight: bold; margin: 0; }
        .welcome-banner p { margin: 8px 0 0 0; color: #ddd6fe; }

        .actions-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 32px;
        }
        .action-card {
            background-color: white;
            padding: 24px;
            border-radius: 12px;
            box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1);
            transition: all 0.3s;
            display: block; /* To make the whole card a link */
        }
        .action-card:hover {
            box-shadow: 0 10px 15px -3px rgb(0 0 0 / 0.1);
            transform: translateY(-4px);
        }
        .action-card-content { display: flex; align-items: center; gap: 16px; }
        .action-card-icon { padding: 12px; border-radius: 50%; }
        .action-card h3 { font-size: 20px; font-weight: 600; color: #1e293b; margin: 0; }
        .action-card p { color: #64748b; margin: 4px 0 0 0; }

        /* Icon background and text colors */
        .icon-green { background-color: #dcfce7; color: #16a34a; }
        .icon-blue { background-color: #dbeafe; color: #2563eb; }
        .icon-yellow { background-color: #fef9c3; color: #ca8a04; }
        .icon-red { background-color: #fee2e2; color: #dc2626; }
        .icon-indigo { background-color: #e0e7ff; color: #4f46e5; }
        .icon-pink { background-color: #fce7f3; color: #db2777; }
        
        /* Responsive Grid for tablets and mobile */
        @media (max-width: 1024px) {
            .actions-grid { grid-template-columns: repeat(2, 1fr); }
        }
        @media (max-width: 768px) {
            .actions-grid { grid-template-columns: 1fr; }
        }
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
                <a href="./InstructorDashboard.aspx" class="active"><i class="fas fa-tachometer-alt"></i><span>Dashboard</span></a>
                <a href="./CreateCourse.aspx"><i class="fas fa-plus-circle"></i><span>Create Course</span></a>
                <a href="./MyCourses.aspx"><i class="fas fa-book-open"></i><span>My Courses</span></a>
                <a href="./CreateAssignment.aspx"><i class="fas fa-tasks"></i><span>Assignments</span></a>
                <a href="./CreateQuiz.aspx"><i class="fas fa-question-circle"></i><span>Quizzes</span></a>
                <a href="#"><i class="fas fa-chart-line"></i><span>Student Analytics</span></a>
            </nav>
            <div class="sidebar-footer">
                <a href="Logout.aspx" class="sidebar-nav-item">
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
                    <input type="text" placeholder="Search here...">
                </div>
                <div class="header-profile">
                    <img src="https://i.pravatar.cc/40?u=instructor" alt="Instructor">
                    <div>
                        <p class="user-name"><%= Session["FullName"] %></p>
                        <p class="user-role"><%= Session["Role"] %></p>
                    </div>
                </div>
            </header>

            <div class="welcome-banner">
                <h1>Welcome back, <%= Session["FullName"].ToString().Split(' ')[0] %>!</h1>
                <p>Manage your courses, create assignments, and track student progress all in one place.</p>
            </div>

            <div class="actions-grid">
                <a href="./CreateCourse.aspx" class="action-card">
                    <div class="action-card-content">
                        <div class="action-card-icon icon-green"><i class="fas fa-plus-circle fa-2x"></i></div>
                        <div>
                            <h3>Create a New Course</h3>
                            <p>Start building a new course from scratch.</p>
                        </div>
                    </div>
                </a>
                <a href="./MyCourses.aspx" class="action-card">
                    <div class="action-card-content">
                        <div class="action-card-icon icon-blue"><i class="fas fa-edit fa-2x"></i></div>
                        <div>
                            <h3>Manage Existing Courses</h3>
                            <p>Edit content, settings, and enrollment.</p>
                        </div>
                    </div>
                </a>
                <a href="./CreateAssignment.aspx" class="action-card">
                    <div class="action-card-content">
                        <div class="action-card-icon icon-yellow"><i class="fas fa-file-alt fa-2x"></i></div>
                        <div>
                            <h3>Create an Assignment</h3>
                            <p>Design a new assignment for your students.</p>
                        </div>
                    </div>
                </a>
                <a href="./CreateQuiz.aspx" class="action-card">
                    <div class="action-card-content">
                        <div class="action-card-icon icon-red"><i class="fas fa-question-circle fa-2x"></i></div>
                        <div>
                            <h3>Create a Quiz</h3>
                            <p>Build a new quiz with various question types.</p>
                        </div>
                    </div>
                </a>
                <a href="#" class="action-card">
                    <div class="action-card-content">
                        <div class="action-card-icon icon-indigo"><i class="fas fa-chart-bar fa-2x"></i></div>
                        <div>
                            <h3>View Student Progress</h3>
                            <p>Track grades and analytics for your students.</p>
                        </div>
                    </div>
                </a>
                <a href="#" class="action-card">
                    <div class="action-card-content">
                        <div class="action-card-icon icon-pink"><i class="fas fa-bullhorn fa-2x"></i></div>
                        <div>
                            <h3>Post an Announcement</h3>
                            <p>Communicate with all students in a course.</p>
                        </div>
                    </div>
                </a>
            </div>
        </main>
    </div>

</body>
</html>

