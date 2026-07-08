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
    <title>My Courses - Mentora</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        /* This uses the same simple CSS as your previous version */
        body { margin: 0; background-color: #f1f5f9; font-family: sans-serif; color: #334155; }
        a { text-decoration: none; color: inherit; }
        .dashboard-layout { display: flex; min-height: 100vh; }
        .sidebar { width: 256px; background-color: #ffffff; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); flex-shrink: 0; position: relative; }
        .main-content { flex-grow: 1; padding: 32px; overflow-y: auto; }
        .sidebar-header { padding: 24px; display: flex; align-items: center; }
        .sidebar-header .fa-graduation-cap { font-size: 30px; color: #8b5cf6; margin-right: 12px; }
        .sidebar-header .brand-name { font-size: 24px; font-weight: bold; color: #1e293b; }
        .sidebar-nav { margin-top: 24px; }
        .sidebar-nav a { display: flex; align-items: center; padding: 12px 24px; color: #475569; }
        .sidebar-nav a:hover { background-color: #f8fafc; }
        .sidebar-nav a.active { background-color: #ede9fe; color: #8b5cf6; font-weight: 600; border-right: 4px solid #8b5cf6; }
        .sidebar-nav i { width: 24px; text-align: center; margin-right: 16px; }
        .sidebar-footer { position: absolute; bottom: 0; width: 100%; padding: 24px; box-sizing: border-box; }
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 32px; }
        .search-bar { position: relative; width: 100%; max-width: 448px; }
        .search-bar i { position: absolute; left: 16px; top: 50%; transform: translateY(-50%); color: #9ca3af; }
        .search-bar input { width: 100%; background-color: white; border-radius: 8px; padding: 12px 16px 12px 48px; border: 1px solid #e5e7eb; outline: none; box-sizing: border-box; }
        .header-profile { display: flex; align-items: center; gap: 16px; }
        .header-profile img { width: 40px; height: 40px; border-radius: 50%; }
        .header-profile .user-name { font-weight: 600; color: #1e293b; }
        .header-profile .user-role { font-size: 14px; color: #64748b; }
        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px; }
        .page-header h1 { font-size: 30px; font-weight: bold; color: #1e293b; }
        .create-course-btn { background-color: #8b5cf6; color: white; font-weight: 600; padding: 8px 20px; border-radius: 6px; }
        .table-container { background-color: white; border-radius: 12px; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); overflow: hidden; }
        .courses-table { width: 100%; text-align: left; border-collapse: collapse; }
        .courses-table th, .courses-table td { padding: 16px 24px; }
        .courses-table thead { background-color: #f8fafc; border-bottom: 1px solid #e2e8f0; }
        .courses-table th { font-size: 14px; font-weight: 600; color: #475569; }
        .courses-table tbody tr { border-bottom: 1px solid #e2e8f0; }
        .course-title { font-weight: bold; color: #1e293b; }
        .course-category { font-size: 14px; color: #64748b; }
        .action-btn { font-size: 12px; font-weight: 600; padding: 8px 12px; border-radius: 6px; transition: background-color 0.2s; display: inline-block; margin-top: 4px; }
        .btn-content { background-color: #dcfce7; color: #166534; margin-right: 8px; }
        .btn-content:hover { background-color: #bbf7d0; }
        .btn-edit { background-color: #ede9fe; color: #8b5cf6; margin-right: 8px; }
        .btn-edit:hover { background-color: #ddd6fe; }
        .btn-delete { background-color: #fee2e2; color: #b91c1c; }
        .btn-delete:hover { background-color: #fecaca; }
        .no-courses-panel { background-color: white; text-align: center; padding: 48px; border-radius: 12px; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); }
        .no-courses-panel i { font-size: 48px; color: #e2e8f0; margin-bottom: 16px; }
        .no-courses-panel h3 { font-size: 20px; font-weight: bold; color: #334155; }
        .no-courses-panel p { color: #64748b; margin-top: 8px; }
        .no-courses-panel a { margin-top: 24px; display: inline-block; }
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
                <a href="./InstructorDashboard.aspx"><i class="fas fa-tachometer-alt"></i><span>Dashboard</span></a>
                <a href="./CreateCourse.aspx"><i class="fas fa-plus-circle"></i><span>Create Course</span></a>
                <a href="./MyCourses.aspx" class="active"><i class="fas fa-book-open"></i><span>My Courses</span></a>
                <a href="./CreateAssignment.aspx"><i class="fas fa-tasks"></i><span>Assignments</span></a>
                <a href="./CreateQuiz.aspx"><i class="fas fa-question-circle"></i><span>Quizzes</span></a>
                <a href="#"><i class="fas fa-chart-line"></i><span>Student Analytics</span></a>
            </nav>
            <div class="sidebar-footer">
                <a href="Logout.aspx"><i class="fas fa-sign-out-alt"></i><span>Logout</span></a>
            </div>
        </aside>

        <!-- Main Content Area -->
        <main class="main-content">
            <!-- Header -->
            <header class="header">
                <div class="search-bar">
                    <i class="fas fa-search"></i>
                    <input type="text" placeholder="Search your courses...">
                </div>
                <div class="header-profile">
                    <img src="https://i.pravatar.cc/40?u=instructor" alt="Instructor">
                    <div>
                        <p class="user-name"><%= Session["FullName"] %></p>
                        <p class="user-role">Instructor</p>
                    </div>
                </div>
            </header>

            <div>
                <div class="page-header">
                    <h1>My Courses</h1>
                    <a href="./CreateCourse.aspx" class="create-course-btn">
                        <i class="fas fa-plus" style="margin-right: 8px;"></i> Create New Course
                    </a>
                </div>
                
                <%
                    string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";
                    int instructorId = Convert.ToInt32(Session["UserID"]);
                    bool hasCourses = false;

                    using (SqlConnection con = new SqlConnection(connectionString))
                    {
                        string query = "SELECT CourseID, Title, Category, CourseLevel, Price FROM Courses WHERE InstructorID = @InstructorID ORDER BY CreatedAt DESC";
                        using (SqlCommand cmd = new SqlCommand(query, con))
                        {
                            cmd.Parameters.AddWithValue("@InstructorID", instructorId);
                            con.Open();
                            using (SqlDataReader reader = cmd.ExecuteReader())
                            {
                                if (reader.HasRows)
                                {
                                    hasCourses = true;
                %>
                                    <div class="table-container">
                                        <table class="courses-table">
                                            <thead>
                                                <tr>
                                                    <th>COURSE</th>
                                                    <th>LEVEL</th>
                                                    <th>PRICE</th>
                                                    <th style="text-align: right;">ACTIONS</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                <%
                                    while (reader.Read())
                                    {
                %>
                                                <tr>
                                                    <td>
                                                        <p class="course-title"><%= reader["Title"] %></p>
                                                        <p class="course-category"><%= reader["Category"] %></p>
                                                    </td>
                                                    <td><%= reader["CourseLevel"] %></td>
                                                    <td>$<%= string.Format("{0:F2}", reader["Price"]) %></td>
                                                    <td style="text-align: right;">
                                                        <a href='ManageCourseContent.aspx?CourseID=<%= reader["CourseID"] %>' class="action-btn btn-content">Manage Content</a>
                                                        <a href='EditCourse.aspx?CourseID=<%= reader["CourseID"] %>' class="action-btn btn-edit">Edit</a>
                                                        <a href='DeleteCourse.aspx?CourseID=<%= reader["CourseID"] %>' class="action-btn btn-delete">Delete</a>
                                                    </td>
                                                </tr>
                <%
                                    }
                %>
                                            </tbody>
                                        </table>
                                    </div>
                <%
                                }
                            }
                        }
                    }

                    if (!hasCourses)
                    {
                %>
                        <div class="no-courses-panel">
                             <i class="fas fa-book-reader"></i>
                            <h3>No Courses Found</h3>
                            <p>You haven't created any courses yet. Get started by creating your first one!</p>
                            <a href="./CreateCourse.aspx" class="create-course-btn">Create a Course</a>
                        </div>
                <%
                    }
                %>
            </div>
        </main>
    </div>
</body>
</html>

