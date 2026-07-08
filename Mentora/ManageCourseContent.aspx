<%@ Page Language="C#" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<%
    // --- PAGE PROTECTION ---
    if (Session["UserID"] == null || Session["Role"] == null || Session["Role"].ToString() != "Instructor")
    {
        Response.Redirect("Login.aspx");
    }

    string courseId = Request.QueryString["CourseID"];
    string courseTitle = "Course";

    if (string.IsNullOrEmpty(courseId))
    {
        Response.Redirect("MyCourses.aspx");
    }

    string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";
    using (SqlConnection con = new SqlConnection(connectionString))
    {
        string query = "SELECT Title FROM Courses WHERE CourseID = @CourseID AND InstructorID = @InstructorID";
        using (SqlCommand cmd = new SqlCommand(query, con))
        {
            cmd.Parameters.AddWithValue("@CourseID", courseId);
            cmd.Parameters.AddWithValue("@InstructorID", Session["UserID"]);
            con.Open();
            object result = cmd.ExecuteScalar();
            if (result != null)
            {
                courseTitle = result.ToString();
            }
            else
            {
                Response.Redirect("MyCourses.aspx");
            }
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Content - Mentora</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        /* Same simple CSS as your other pages */
        body { margin: 0; background-color: #f1f5f9; font-family: sans-serif; }
        a { text-decoration: none; color: inherit; }
        .dashboard-layout { display: flex; min-height: 100vh; }
        .sidebar { width: 256px; background-color: #ffffff; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); flex-shrink: 0; position: relative; }
        .main-content { flex-grow: 1; padding: 32px; }
        .sidebar-header { padding: 24px; display: flex; align-items: center; }
        .sidebar-header .fa-graduation-cap { font-size: 30px; color: #8b5cf6; margin-right: 12px; }
        .sidebar-header .brand-name { font-size: 24px; font-weight: bold; }
        .sidebar-nav { margin-top: 24px; }
        .sidebar-nav a { display: flex; align-items: center; padding: 12px 24px; color: #475569; }
        .sidebar-nav a.active { background-color: #ede9fe; color: #8b5cf6; font-weight: 600; border-right: 4px solid #8b5cf6; }
        .sidebar-nav i { width: 24px; text-align: center; margin-right: 16px; }
        .page-header { margin-bottom: 24px; }
        .page-header h1 { font-size: 30px; font-weight: bold; }
        .page-header p { color: #64748b; }
        .content-container { background-color: white; border-radius: 12px; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); padding: 32px; margin-bottom: 32px; }
        .content-container h2 { font-size: 20px; font-weight: bold; margin-top: 0; margin-bottom: 16px; border-bottom: 1px solid #e5e7eb; padding-bottom: 16px; }
        
        /* UPDATED: Styles for the chapter list with delete button */
        .chapter-list-item { display: flex; justify-content: space-between; align-items: center; padding: 16px 0; border-bottom: 1px solid #f3f4f6; }
        .chapter-list-item:last-child { border-bottom: none; }
        .chapter-info { display: flex; align-items: center; }
        .chapter-number { font-weight: bold; color: #8b5cf6; margin-right: 16px; }
        .delete-btn { background-color: #fee2e2; color: #b91c1c; font-size: 12px; font-weight: 600; padding: 6px 12px; border-radius: 6px; }
        
        .form-group { margin-bottom: 24px; }
        .form-label { display: block; font-weight: 600; margin-bottom: 8px; }
        .form-input, .form-textarea { width: 100%; padding: 12px; border: 1px solid #d1d5db; border-radius: 6px; box-sizing: border-box; font-size: 16px; }
        .form-textarea { min-height: 100px; }
        .upload-btn { background-color: #8b5cf6; color: white; font-weight: 600; padding: 10px 24px; border-radius: 6px; border: none; cursor: pointer; }
    </style>
</head>
<body>
    <div class="dashboard-layout">
        <!-- Sidebar Navigation -->
        <aside class="sidebar">
            <div class="sidebar-header"><i class="fas fa-graduation-cap"></i><span class="brand-name">Mentora</span></div>
            <nav class="sidebar-nav">
                 <a href="./InstructorDashboard.aspx"><i class="fas fa-tachometer-alt"></i><span>Dashboard</span></a>
                <a href="./CreateCourse.aspx"><i class="fas fa-plus-circle"></i><span>Create Course</span></a>
                <a href="./MyCourses.aspx" class="active"><i class="fas fa-book-open"></i><span>My Courses</span></a>
                <a href="./CreateAssignment.aspx"><i class="fas fa-tasks"></i><span>Assignments</span></a>
                <a href="./CreateQuiz.aspx"><i class="fas fa-question-circle"></i><span>Quizzes</span></a>
                <a href="#"><i class="fas fa-chart-line"></i><span>Student Analytics</span></a>
            </nav>
        </aside>

        <!-- Main Content Area -->
        <main class="main-content">
            <div class="page-header">
                <h1>Manage Content</h1>
                <p>Course: <strong><%= courseTitle %></strong></p>
            </div>

            <div class="content-container">
                <h2>Existing Chapters</h2>
                <%
                    bool hasContent = false;
                    using (SqlConnection con = new SqlConnection(connectionString))
                    {
                        // UPDATED: Query now fetches ContentID for the delete link
                        string query = "SELECT ContentID, ChapterNumber, Title FROM CourseContent WHERE CourseID = @CourseID ORDER BY ChapterNumber";
                        using (SqlCommand cmd = new SqlCommand(query, con))
                        {
                            cmd.Parameters.AddWithValue("@CourseID", courseId);
                            con.Open();
                            using (SqlDataReader reader = cmd.ExecuteReader())
                            {
                                if (reader.HasRows)
                                {
                                    hasContent = true;
                                    while (reader.Read())
                                    {
                %>
                                        <div class="chapter-list-item">
                                            <div class="chapter-info">
                                                <span class="chapter-number">Chapter <%= reader["ChapterNumber"] %>:</span>
                                                <span><%= reader["Title"] %></span>
                                            </div>
                                            <!-- UPDATED: Added delete button that links to the processing page -->
                                            <a href="DeleteCourseContent.aspx?ContentID=<%= reader["ContentID"] %>&CourseID=<%= courseId %>" class="delete-btn" onclick="return confirm('Are you sure you want to delete this chapter?');">
                                                <i class="fas fa-trash-alt" style="margin-right: 4px;"></i> Delete
                                            </a>
                                        </div>
                <%
                                    }
                                }
                            }
                        }
                    }
                    if (!hasContent)
                    {
                        Response.Write("<p>No content has been uploaded for this course yet.</p>");
                    }
                %>
            </div>

            <div class="content-container">
                <h2>Upload New Chapter</h2>
                <form method="post" action="SaveCourseContent.aspx" enctype="multipart/form-data">
                    <input type="hidden" name="courseId" value="<%= courseId %>" />
                    <div class="form-group">
                        <label for="chapterTitle" class="form-label">Chapter Title</label>
                        <input type="text" id="chapterTitle" name="chapterTitle" class="form-input" required>
                    </div>
                    <div class="form-group">
                        <label for="chapterDescription" class="form-label">Description</label>
                        <textarea id="chapterDescription" name="chapterDescription" class="form-textarea" rows="4"></textarea>
                    </div>
                    <div class="form-group">
                        <label for="chapterVideo" class="form-label">Chapter Video</label>
                        <input type="file" id="chapterVideo" name="chapterVideo" class="form-input" accept="video/*" required>
                    </div>
                    <div style="text-align: right;">
                        <button type="submit" class="upload-btn">Upload Chapter</button>
                    </div>
                </form>
            </div>
        </main>
    </div>
</body>
</html>

