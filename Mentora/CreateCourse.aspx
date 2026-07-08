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
    <title>Create New Course - Mentora</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        /* --- Simple CSS for consistency --- */
        body { margin: 0; background-color: #f1f5f9; font-family: sans-serif; color: #334155; }
        a { text-decoration: none; color: inherit; }
        .dashboard-layout { display: flex; min-height: 100vh; }

        /* Sidebar */
        .sidebar { width: 256px; background-color: #ffffff; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); flex-shrink: 0; position: relative; }
        .sidebar-header { padding: 24px; display: flex; align-items: center; gap: 12px; }
        .sidebar-header .fa-graduation-cap { font-size: 30px; color: #8b5cf6; }
        .sidebar-header .brand-name { font-size: 24px; font-weight: bold; }
        .sidebar-nav { margin-top: 24px; }
        .sidebar-nav a { display: flex; align-items: center; padding: 12px 24px; color: #475569; gap: 16px; }
        .sidebar-nav a:hover { background-color: #f8fafc; }
        .sidebar-nav a.active { background-color: #ede9fe; color: #8b5cf6; font-weight: 600; border-right: 4px solid #8b5cf6; }
        .sidebar-nav i { width: 24px; text-align: center; }
        .sidebar-footer { position: absolute; bottom: 0; width: 100%; padding: 24px; box-sizing: border-box; }
        .sidebar-footer a { display: flex; align-items: center; color: #475569; gap: 16px; }

        /* Main Content */
        .main-content { flex-grow: 1; padding: 32px; }
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 32px; }
        .header-profile { display: flex; align-items: center; gap: 12px; }
        .header-profile img { width: 40px; height: 40px; border-radius: 50%; }
        .header-profile .user-name { font-weight: 600; }
        .header-profile .user-role { font-size: 14px; color: #64748b; }
        .page-header { font-size: 30px; font-weight: bold; color: #1e293b; margin-bottom: 24px; }
        
        /* Form Styles */
        .form-container { background-color: white; border-radius: 12px; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); padding: 32px; }
        .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 24px; }
        .form-group { margin-bottom: 16px; }
        .form-group.full-width { grid-column: 1 / -1; }
        .form-label { display: block; font-weight: 600; color: #475569; margin-bottom: 8px; }
        .form-input, .form-textarea, .form-select { width: 100%; padding: 12px; border: 1px solid #d1d5db; border-radius: 6px; box-sizing: border-box; font-size: 16px; }
        .form-textarea { min-height: 120px; resize: vertical; }
        .form-actions { text-align: right; margin-top: 24px; }
        .submit-btn { background-color: #8b5cf6; color: white; padding: 12px 24px; border: none; border-radius: 6px; font-size: 16px; font-weight: 600; cursor: pointer; }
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
                <a href="InstructorDashboard.aspx"><i class="fas fa-tachometer-alt"></i><span>Dashboard</span></a>
                <a href="CreateCourse.aspx" class="active"><i class="fas fa-plus-circle"></i><span>Create Course</span></a>
                <a href="MyCourses.aspx"><i class="fas fa-book-open"></i><span>My Courses</span></a>
                <a href="CreateAssignment.aspx"><i class="fas fa-tasks"></i><span>Assignments</span></a>
                <a href="CreateQuiz.aspx"><i class="fas fa-question-circle"></i><span>Quizzes</span></a>
                <a href="#"><i class="fas fa-chart-line"></i><span>Student Analytics</span></a>
            </nav>
            <div class="sidebar-footer">
                <a href="Logout.aspx"><i class="fas fa-sign-out-alt"></i><span>Logout</span></a>
            </div>
        </aside>

        <!-- Main Content Area -->
        <main class="main-content">
            <header class="header">
                 <div></div> <!-- Spacer -->
                 <div class="header-profile">
                    <img src="https://i.pravatar.cc/40?u=instructor" alt="Instructor">
                    <div>
                        <p class="user-name"><%= Session["FullName"] %></p>
                        <p class="user-role">Instructor</p>
                    </div>
                </div>
            </header>

            <h1 class="page-header">Create a New Course</h1>

            <div class="form-container">
                <form action="SaveCourse.aspx" method="post" enctype="multipart/form-data">
                    <div class="form-grid">
                        <div class="form-group">
                            <label for="courseTitle" class="form-label">Course Title</label>
                            <input type="text" id="courseTitle" name="courseTitle" class="form-input" required>
                        </div>
                        <div class="form-group">
                            <label for="courseCategory" class="form-label">Course Category</label>
                            <select id="courseCategory" name="courseCategory" class="form-select">
                                <option>Web Development</option>
                                <option>Data Science</option>
                                <option>Digital Marketing</option>
                            </select>
                        </div>
                        <div class="form-group full-width">
                            <label for="courseDescription" class="form-label">Course Description</label>
                            <textarea id="courseDescription" name="courseDescription" rows="5" class="form-textarea"></textarea>
                        </div>
                        <div class="form-group">
                            <label for="courseLevel" class="form-label">Course Level</label>
                            <select id="courseLevel" name="courseLevel" class="form-select">
                                <option>Beginner</option>
                                <option>Intermediate</option>
                                <option>Advanced</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="coursePrice" class="form-label">Course Price ($)</label>
                            <input type="number" id="coursePrice" name="coursePrice" min="0" step="0.01" class="form-input" required>
                        </div>
                        <div class="form-group full-width">
                            <label for="courseThumbnail" class="form-label">Course Thumbnail</label>
                            <input type="file" id="courseThumbnail" name="courseThumbnail" class="form-input">
                        </div>
                    </div>
                    <div class="form-actions">
                        <button type="submit" class="submit-btn">
                            <i class="fas fa-check-circle" style="margin-right: 8px;"></i>Create Course
                        </button>
                    </div>
                </form>
            </div>
        </main>
    </div>
</body>
</html>

