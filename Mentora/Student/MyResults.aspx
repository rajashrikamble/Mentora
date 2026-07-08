<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyResults.aspx.cs" Inherits="Mentora.Student.MyResults" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>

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
    <title>My Results - Mentora</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        /* This page uses the same simple CSS for consistency */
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
        .main-content { flex-grow: 1; padding: 32px; overflow-y: auto; }
        .page-header { font-size: 30px; font-weight: bold; color: #1e293b; margin-bottom: 24px; }
        
        .table-container { background-color: white; border-radius: 12px; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); overflow: hidden; }
        .results-table { width: 100%; text-align: left; border-collapse: collapse; }
        .results-table th, .results-table td { padding: 16px 24px; }
        .results-table thead { background-color: #f8fafc; border-bottom: 1px solid #e2e8f0; }
        .results-table th { font-size: 14px; font-weight: 600; color: #475569; }
        .results-table tbody tr { border-bottom: 1px solid #e2e8f0; }
        .quiz-title { font-weight: bold; color: #1e293b; }
        .course-name { font-size: 14px; color: #64748b; }
        .score { font-weight: bold; color: #8b5cf6; }
        .no-results-panel { background-color: white; text-align: center; padding: 48px; border-radius: 12px; }
    </style>
</head>
<body>
    <div class="dashboard-layout">
        <!-- Sidebar Navigation -->
        <aside class="sidebar">
            <div class="sidebar-header"><i class="fas fa-graduation-cap"></i><span class="brand-name">Mentora</span></div>
            <nav class="sidebar-nav">
                <a href="./StudentDashboard.aspx"><i class="fas fa-tachometer-alt"></i><span>Dashboard</span></a>
                <a href="./MyCourses.aspx"><i class="fas fa-book-open"></i><span>My Courses</span></a>
                <a href="./BrowseCourses.aspx"><i class="fas fa-store"></i><span>Browse Courses</span></a>
                <a href="./MyAssignments.aspx"><i class="fas fa-tasks"></i><span>Assignments</span></a>
                <a href="./MyQuizzes.aspx"><i class="fas fa-question-circle"></i><span>Quizzes</span></a>
                <a href="./MyResults.aspx" class="active"><i class="fas fa-poll"></i><span>Results</span></a>
            </nav>
            <div class="sidebar-footer">
                <a href="../Logout.aspx"><i class="fas fa-sign-out-alt"></i><span>Logout</span></a>
            </div>
        </aside>

        <!-- Main Content Area -->
        <main class="main-content">
            <h1 class="page-header">My Quiz Results</h1>
            <div class="table-container">
            <%
                string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";
                bool hasResults = false;
                int studentId = Convert.ToInt32(Session["LinkedID"]);
                
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();
                    
                    // This query joins all the necessary tables to display the results
                    string query = @"SELECT q.Title AS QuizTitle, c.Title AS CourseTitle, r.ScoreObtained, r.TotalScore, r.AttemptedAt
                                     FROM QuizResults r
                                     INNER JOIN Quizzes q ON r.QuizID = q.QuizID
                                     INNER JOIN Courses c ON q.CourseID = c.CourseID
                                     WHERE r.StudentID = @StudentID
                                     ORDER BY r.AttemptedAt DESC";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@StudentID", studentId);
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.HasRows)
                            {
                                hasResults = true;
            %>
                                <table class="results-table">
                                    <thead>
                                        <tr>
                                            <th>QUIZ</th>
                                            <th>COURSE</th>
                                            <th>SCORE</th>
                                            <th>DATE ATTEMPTED</th>
                                        </tr>
                                    </thead>
                                    <tbody>
            <%
                                while(reader.Read())
                                {
            %>
                                        <tr>
                                            <td><p class="quiz-title"><%= reader["QuizTitle"] %></p></td>
                                            <td><p class="course-name"><%= reader["CourseTitle"] %></p></td>
                                            <td><span class="score"><%= reader["ScoreObtained"] %> / <%= reader["TotalScore"] %></span></td>
                                            <td><%= ((DateTime)reader["AttemptedAt"]).ToString("dd MMM yyyy, hh:mm tt") %></td>
                                        </tr>
            <%
                                }
            %>
                                    </tbody>
                                </table>
            <%
                            }
                        }
                    }
                }
                if (!hasResults)
                {
            %>
                    <div class="no-results-panel">
                        <h3>You have not completed any quizzes yet.</h3>
                    </div>
            <%
                }
            %>
            </div>
        </main>
    </div>
</body>
</html>

