<%@ Page Language="C#" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<%
    // --- PAGE PROTECTION ---
    if (Session["UserID"] == null || Session["Role"] == null || Session["Role"].ToString() != "Admin")
    {
        Response.Redirect("../Login.aspx");
    }

    // --- FETCH DASHBOARD DATA ---
    int studentCount = 0;
    int instructorCount = 0;
    int pendingCount = 0;
    string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";

    using (SqlConnection con = new SqlConnection(connectionString))
    {
        con.Open();
        
        studentCount = (int)new SqlCommand("SELECT COUNT(*) FROM Users WHERE Role = 'Student'", con).ExecuteScalar();
        instructorCount = (int)new SqlCommand("SELECT COUNT(*) FROM Users WHERE Role = 'Instructor' AND IsApproved = 1", con).ExecuteScalar();
        pendingCount = (int)new SqlCommand("SELECT COUNT(*) FROM Users WHERE Role = 'Instructor' AND IsApproved = 0", con).ExecuteScalar();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Mentora</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        /* --- Simple CSS for the Admin Dashboard --- */
        body { margin: 0; background-color: #f1f5f9; font-family: sans-serif; }
        a { text-decoration: none; color: inherit; }
        .dashboard-layout { display: flex; min-height: 100vh; }

        /* Sidebar */
        .sidebar { width: 256px; background-color: #ffffff; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); flex-shrink: 0; position: relative; }
        .sidebar-header { padding: 24px; display: flex; align-items: center; gap: 12px; }
        .sidebar-header .fa-graduation-cap { font-size: 30px; color: #8b5cf6; }
        .sidebar-header .brand-name { font-size: 24px; font-weight: bold; }
        .sidebar-nav { margin-top: 24px; }
        .sidebar-nav a { display: flex; align-items: center; padding: 12px 24px; color: #475569; gap: 16px; }
        .sidebar-nav a.active { background-color: #ede9fe; color: #8b5cf6; font-weight: 600; border-right: 4px solid #8b5cf6; }
        .sidebar-nav i { width: 24px; text-align: center; }
        .sidebar-footer { position: absolute; bottom: 0; width: 100%; padding: 24px; box-sizing: border-box; }
        .sidebar-footer a { display: flex; align-items: center; color: #475569; gap: 16px; }
        .sidebar-footer a:hover { color: #8b5cf6; }


        /* Main Content */
        .main-content { flex-grow: 1; padding: 32px; }
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 32px; }
        .search-bar { position: relative; width: 100%; max-width: 448px; }
        .search-bar i { position: absolute; left: 16px; top: 50%; transform: translateY(-50%); color: #9ca3af; }
        .search-bar input { width: 100%; background-color: white; border-radius: 8px; padding: 12px 16px 12px 48px; border: 1px solid #e5e7eb; outline: none; box-sizing: border-box; }
        .header-profile { display: flex; align-items: center; gap: 12px; }
        .header-profile .user-name { font-weight: 600; }
        .header-profile .user-role { font-size: 14px; color: #64748b; }
        
        /* Welcome Banner */
        .welcome-banner { background-color: #8b5cf6; color: white; padding: 32px; border-radius: 12px; box-shadow: 0 10px 15px -3px rgb(0 0 0 / 0.1); margin-bottom: 40px; }
        .welcome-banner h1 { font-size: 30px; font-weight: bold; margin: 0; }
        .welcome-banner p { margin: 8px 0 0 0; color: #ddd6fe; }

        /* Summary Cards */
        .summary-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 24px; }
        .summary-card { background-color: white; padding: 24px; border-radius: 12px; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); }
        .summary-card .icon { font-size: 24px; margin-bottom: 16px; }
        .summary-card .title { font-size: 16px; color: #64748b; }
        .summary-card .count { font-size: 36px; font-weight: bold; color: #1e293b; }
        .icon-students { color: #3b82f6; } /* Blue */
        .icon-instructors { color: #16a34a; } /* Green */
        .icon-pending { color: #f97316; } /* Orange */

        @media (max-width: 768px) {
            .summary-grid { grid-template-columns: 1fr; }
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
                <a href="./AdminDashboard.aspx" class="active"><i class="fas fa-tachometer-alt"></i><span>Dashboard</span></a>
                <a href="./ManageUsers.aspx"><i class="fas fa-users"></i><span>Manage Users</span></a>
            </nav>
            <!-- UPDATED: Added the sidebar footer with the logout button -->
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
                    <input type="text" placeholder="Search users...">
                </div>
                <div class="header-profile">
                    <div>
                        <p class="user-name"><%= Session["FullName"] %></p>
                        <p class="user-role">Admin</p>
                    </div>
                </div>
            </header>

            <div class="welcome-banner">
                <h1>Welcome, <%= Session["FullName"].ToString().Split(' ')[0] %>!</h1>
                <p>Here is a summary of your platform's activity.</p>
            </div>

            <div class="summary-grid">
                <div class="summary-card">
                    <div class="icon icon-students"><i class="fas fa-user-graduate"></i></div>
                    <p class="title">Total Students</p>
                    <p class="count"><%= studentCount %></p>
                </div>
                <div class="summary-card">
                    <div class="icon icon-instructors"><i class="fas fa-chalkboard-teacher"></i></div>
                    <p class="title">Approved Instructors</p>
                    <p class="count"><%= instructorCount %></p>
                </div>
                <div class="summary-card">
                    <div class="icon icon-pending"><i class="fas fa-user-clock"></i></div>
                    <p class="title">Pending Approvals</p>
                    <p class="count"><%= pendingCount %></p>
                </div>
            </div>
        </main>
    </div>
</body>
</html>

