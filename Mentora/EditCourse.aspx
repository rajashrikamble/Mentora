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
    if (string.IsNullOrEmpty(courseId))
    {
        Response.Redirect("MyCourses.aspx");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Course - Mentora</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        /* This page uses the same simple CSS as your MyCourses page for consistency */
        body { margin: 0; background-color: #f1f5f9; font-family: sans-serif; color: #334155; }
        a { text-decoration: none; color: inherit; }
        .dashboard-layout { display: flex; min-height: 100vh; }
        .sidebar { width: 256px; background-color: #ffffff; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); flex-shrink: 0; position: relative; }
        .sidebar-header { padding: 24px; display: flex; align-items: center; }
        .sidebar-header .fa-graduation-cap { font-size: 30px; color: #8b5cf6; margin-right: 12px; }
        .sidebar-header .brand-name { font-size: 24px; font-weight: bold; color: #1e293b; }
        .sidebar-nav { margin-top: 24px; }
        .sidebar-nav a { display: flex; align-items: center; padding: 12px 24px; color: #475569; }
        .main-content { flex-grow: 1; padding: 32px; overflow-y: auto; }
        .page-header h1 { font-size: 30px; font-weight: bold; color: #1e293b; }
        .form-container { background-color: white; border-radius: 12px; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); padding: 32px; }
        .form-group { margin-bottom: 24px; }
        .form-label { display: block; font-weight: 600; margin-bottom: 8px; }
        .form-input, .form-textarea, .form-select { width: 100%; padding: 12px; border: 1px solid #d1d5db; border-radius: 6px; box-sizing: border-box; font-size: 16px; }
        .form-textarea { min-height: 150px; resize: vertical; }
        .form-actions { text-align: right; margin-top: 24px; }
        .update-btn { background-color: #8b5cf6; color: white; font-weight: 600; padding: 10px 24px; border-radius: 6px; border: none; cursor: pointer; }
    </style>
</head>
<body>
    <div class="dashboard-layout">
        <!-- Sidebar Navigation -->
        <aside class="sidebar">
            <!-- The sidebar content is the same as your other pages -->
            <div class="sidebar-header"><i class="fas fa-graduation-cap"></i><span class="brand-name">Mentora</span></div>
             <nav class="sidebar-nav">
                <a href="./InstructorDashboard.aspx"><i class="fas fa-tachometer-alt"></i><span>Dashboard</span></a>
                <a href="./CreateCourse.aspx"><i class="fas fa-plus-circle"></i><span>Create Course</span></a>
                <a href="./MyCourses.aspx"><i class="fas fa-book-open"></i><span>My Courses</span></a>
                <a href="./CreateAssignment.aspx"><i class="fas fa-tasks"></i><span>Assignments</span></a>
                <a href="./CreateQuiz.aspx"><i class="fas fa-question-circle"></i><span>Quizzes</span></a>
                <a href="#"><i class="fas fa-chart-line"></i><span>Student Analytics</span></a>
            </nav>
        </aside>

        <!-- Main Content Area -->
        <main class="main-content">
            <div class="page-header"><h1>Edit Course</h1></div>
            
            <div class="form-container">
                <% 
                    string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";
                    using (SqlConnection con = new SqlConnection(connectionString))
                    {
                        string query = "SELECT * FROM Courses WHERE CourseID = @CourseID AND InstructorID = @InstructorID";
                        using (SqlCommand cmd = new SqlCommand(query, con))
                        {
                            cmd.Parameters.AddWithValue("@CourseID", courseId);
                            cmd.Parameters.AddWithValue("@InstructorID", Session["UserID"]);
                            con.Open();
                            using (SqlDataReader reader = cmd.ExecuteReader())
                            {
                                if (reader.Read())
                                {
                %>
                                    <form method="post" action="SaveEditCourse.aspx">
                                        <!-- Hidden field to pass the course ID to the processing page -->
                                        <input type="hidden" name="courseId" value="<%= courseId %>" />

                                        <div class="form-group">
                                            <label for="courseTitle" class="form-label">Course Title</label>
                                            <input type="text" id="courseTitle" name="courseTitle" class="form-input" value="<%= reader["Title"] %>" required>
                                        </div>
                                        <div class="form-group">
                                            <label for="courseCategory" class="form-label">Category</label>
                                            <input type="text" id="courseCategory" name="courseCategory" class="form-input" value="<%= reader["Category"] %>" required>
                                        </div>
                                        <div class="form-group">
                                            <label for="courseDescription" class="form-label">Description</label>
                                            <textarea id="courseDescription" name="courseDescription" class="form-textarea" rows="5"><%= reader["Description"] %></textarea>
                                        </div>
                                        <div class="form-group">
                                            <label for="courseLevel" class="form-label">Level</label>
                                            <input type="text" id="courseLevel" name="courseLevel" class="form-input" value="<%= reader["CourseLevel"] %>" required>
                                        </div>
                                        <div class="form-group">
                                            <label for="coursePrice" class="form-label">Price ($)</label>
                                            <input type="number" step="0.01" id="coursePrice" name="coursePrice" class="form-input" value='<%= string.Format("{0:F2}", reader["Price"]) %>' required>
                                        </div>
                                        <div class="form-actions">
                                            <button type="submit" class="update-btn">Update Course</button>
                                        </div>
                                    </form>
                <%
                                }
                                else
                                {
                                    Response.Write("<p>Course not found or you do not have permission to edit it.</p>");
                                }
                            }
                        }
                    }
                %>
            </div>
        </main>
    </div>
</body>
</html>


