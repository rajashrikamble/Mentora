<%@ Page Language="C#" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>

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
    <title>Create Assignment - Mentora</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        /* This uses the same simple CSS as your other pages */
        body { margin: 0; background-color: #f1f5f9; font-family: sans-serif; color: #334155; overflow-x: hidden; }
        a { text-decoration: none; color: inherit; }
        .dashboard-layout { display: flex; min-height: 100vh; }
        .sidebar { width: 256px; background-color: #ffffff; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); flex-shrink: 0; position: relative; }
        .sidebar-header { padding: 24px; display: flex; align-items: center; }
        .sidebar-header .fa-graduation-cap { font-size: 30px; color: #8b5cf6; margin-right: 12px; }
        .sidebar-header .brand-name { font-size: 24px; font-weight: bold; color: #1e293b; }
        .sidebar-nav { margin-top: 24px; }
        .sidebar-nav a { display: flex; align-items: center; padding: 12px 24px; color: #475569; }
        .sidebar-nav a:hover { background-color: #f8fafc; }
        .sidebar-nav a.active { background-color: #ede9fe; color: #8b5cf6; font-weight: 600; border-right: 4px solid #8b5cf6; }
        .sidebar-nav i { width: 24px; text-align: center; margin-right: 16px; }
        .sidebar-footer { position: absolute; bottom: 0; width: 100%; padding: 24px; box-sizing: border-box; }
        .main-content { flex-grow: 1; padding: 32px; overflow-y: auto; }
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 32px; }
        .form-container { background-color: #ffffff; padding: 32px; border-radius: 12px; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); }
        .form-header h1 { font-size: 24px; font-weight: bold; color: #1e293b; margin: 0 0 24px 0; }
        .form-group { margin-bottom: 24px; }
        .form-label { display: block; font-weight: 600; color: #475569; margin-bottom: 8px; }
        .form-input, .form-textarea, .form-select { width: 100%; padding: 12px; border: 1px solid #d1d5db; border-radius: 6px; box-sizing: border-box; font-size: 16px; }
        .form-textarea { min-height: 150px; resize: vertical; }
        .form-row { display: flex; gap: 24px; }
        .form-row .form-group { flex: 1; }
        .form-actions { margin-top: 32px; text-align: right; }
        .submit-btn { background-color: #8b5cf6; color: white; padding: 12px 24px; border: none; border-radius: 6px; font-size: 16px; font-weight: 600; cursor: pointer; }
        @media (max-width: 768px) {
            .form-row { flex-direction: column; gap: 0; }
        }
    </style>
</head>
<body>
    <div class="dashboard-layout">
        <!-- Sidebar Navigation -->
        <aside class="sidebar">
            <div class="sidebar-header"><i class="fas fa-graduation-cap"></i><span class="brand-name">My LMS</span></div>
            <nav class="sidebar-nav">
                <a href="./InstructorDashboard.aspx"><i class="fas fa-tachometer-alt"></i><span>Dashboard</span></a>
                <a href="./CreateCourse.aspx"><i class="fas fa-plus-circle"></i><span>Create Course</span></a>
                <a href="./MyCourses.aspx"><i class="fas fa-book-open"></i><span>My Courses</span></a>
                <a href="./CreateAssignment.aspx" class="active"><i class="fas fa-tasks"></i><span>Assignments</span></a>
                <a href="./CreateQuiz.aspx"><i class="fas fa-question-circle"></i><span>Quizzes</span></a>
                <a href="#"><i class="fas fa-chart-line"></i><span>Student Analytics</span></a>
            </nav>
            <div class="sidebar-footer"><a href="#"><i class="fas fa-sign-out-alt"></i><span>Logout</span></a></div>
        </aside>

        <!-- Main Content Area -->
        <main class="main-content">
            <header class="header">
                 <!-- Header content like search and profile would go here -->
            </header>

            <div class="form-container">
                <div class="form-header"><h1>Create New Assignment</h1></div>
                
                <form method="post" action="SaveAssignment.aspx" enctype="multipart/form-data">
                    <div class="form-group">
                        <label for="assignmentTitle" class="form-label">Assignment Title</label>
                        <input type="text" id="assignmentTitle" name="assignmentTitle" class="form-input" placeholder="e.g., Chapter 5 Review" required>
                    </div>

                    <div class="form-group">
                        <label for="instructions" class="form-label">Instructions</label>
                        <textarea id="instructions" name="instructions" class="form-textarea" placeholder="Provide detailed instructions..."></textarea>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="course" class="form-label">Assign to Course</label>
                            <select id="course" name="course" class="form-select" required>
                                <option value="">Select a course...</option>
                                <%-- This part will be populated dynamically from your database --%>
                                <% 
                                    string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";
                                    using (SqlConnection con = new SqlConnection(connectionString))
                                    {
                                        string query = "SELECT CourseID, Title FROM Courses WHERE InstructorID = @InstructorID";
                                        using (SqlCommand cmd = new SqlCommand(query, con))
                                        {
                                            cmd.Parameters.AddWithValue("@InstructorID", Session["UserID"]);
                                            con.Open();
                                            using (SqlDataReader reader = cmd.ExecuteReader())
                                            {
                                                while(reader.Read())
                                                {
                                                    Response.Write($"<option value='{reader["CourseID"]}'>{reader["Title"]}</option>");
                                                }
                                            }
                                        }
                                    }
                                %>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="dueDate" class="form-label">Due Date</label>
                            <input type="date" id="dueDate" name="dueDate" class="form-input">
                        </div>
                    </div>

                     <div class="form-row">
                        <div class="form-group">
                            <label for="points" class="form-label">Total Points</label>
                            <input type="number" id="points" name="points" class="form-input" placeholder="e.g., 100">
                        </div>
                        <div class="form-group">
                            <label for="attachment" class="form-label">Attach File (Optional)</label>
                            <input type="file" id="attachment" name="attachment" class="form-input">
                        </div>
                    </div>
                    
                    <div class="form-actions">
                        <button type="submit" class="submit-btn">Create Assignment</button>
                    </div>
                </form>
            </div>
        </main>
    </div>
</body>
</html>

