<%@ Page Language="C#" AutoEventWireup="true" %>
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
    <title>Browse Courses - Mentora</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        /* --- Simple CSS for Consistency --- */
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
        .page-header { font-size: 30px; font-weight: bold; color: #1e293b; margin-bottom: 24px; }
        
        /* Course Card Styles */
        .courses-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 24px; }
        .course-card { background-color: white; border-radius: 12px; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); overflow: hidden; display: flex; flex-direction: column; }
        .course-card img { width: 100%; height: 160px; object-fit: cover; }
        .course-card-content { padding: 20px; flex-grow: 1; display: flex; flex-direction: column; }
        .course-card h3 { font-size: 18px; font-weight: 600; margin: 0; }
        .course-card .instructor-name { font-size: 14px; color: #64748b; margin-top: 4px; }
        .course-card .price { font-size: 20px; font-weight: bold; color: #8b5cf6; margin-top: 16px; }
        .buy-btn { display: block; background-color: #8b5cf6; color: white; text-align: center; font-weight: 600; padding: 12px; margin-top: 20px; border-radius: 8px; }
        .buy-btn:hover { background-color: #7c3aed; }
        .no-courses-panel { background-color: white; text-align: center; padding: 48px; border-radius: 12px; }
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
                <a href="./StudentDashboard.aspx"><i class="fas fa-tachometer-alt"></i><span>Dashboard</span></a>
                <a href="./MyCourses.aspx"><i class="fas fa-book-open"></i><span>My Courses</span></a>
                <a href="./BrowseCourses.aspx" class="active"><i class="fas fa-store"></i><span>Browse Courses</span></a>
                <a href="./MyAssignments.aspx"><i class="fas fa-tasks"></i><span>Assignments</span></a>
                <a href="./MyQuizzes.aspx"><i class="fas fa-question-circle"></i><span>Quizzes</span></a>
                <a href="MyResults.aspx"><i class="fas fa-poll"></i><span>Results</span></a>
            </nav>
            <div class="sidebar-footer">
                <a href="../Logout.aspx"><i class="fas fa-sign-out-alt"></i><span>Logout</span></a>
            </div>
        </aside>

        <!-- Main Content Area -->
        <main class="main-content">
            <h1 class="page-header">Browse All Courses</h1>
            <div class="courses-grid">
            <%
                string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";
                bool hasCourses = false;
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"SELECT c.CourseID, c.Title, c.ThumbnailPath, c.Price, u.FullName AS InstructorName 
                                     FROM Courses c 
                                     INNER JOIN Users u ON c.InstructorID = u.UserID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.HasRows)
                            {
                                hasCourses = true;
                                while(reader.Read())
                                {
            %>
                                    <div class="course-card">
                                        <img src="..<%= reader["ThumbnailPath"] %>" alt="Course Thumbnail" onerror="this.onerror=null;this.src='https://placehold.co/600x400/8b5cf6/FFFFFF?text=Mentora';">
                                        <div class="course-card-content">
                                            <h3><%= reader["Title"] %></h3>
                                            <p class="instructor-name">by <%= reader["InstructorName"] %></p>
                                            <p class="price">$<%= string.Format("{0:F2}", reader["Price"]) %></p>
                                            <!-- UPDATED: This link now correctly points to the Payment.aspx page -->
                                            <a href="Payment.aspx?CourseID=<%= reader["CourseID"] %>" class="buy-btn">Buy Now</a>
                                        </div>
                                    </div>
            <%
                                }
                            }
                        }
                    }
                }
                if (!hasCourses)
                {
            %>
                    <div class="no-courses-panel">
                        <h3>No courses are available at the moment.</h3>
                        <p>Please check back later!</p>
                    </div>
            <%
                }
            %>
            </div>
        </main>
    </div>
</body>
</html>

