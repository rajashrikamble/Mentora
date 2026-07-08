<%@ Page Language="C#" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<%
    // --- PAGE PROTECTION ---
    if (Session["UserID"] == null || Session["Role"] == null || Session["Role"].ToString() != "Admin")
    {
        Response.Redirect("../Login.aspx");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Users - Mentora</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        /* --- Simple CSS for the Admin pages --- */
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
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px; }
        .header h1 { font-size: 30px; font-weight: bold; }
        
        /* Users Table */
        .table-container { background-color: white; border-radius: 12px; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); overflow: hidden; }
        .users-table { width: 100%; text-align: left; border-collapse: collapse; }
        .users-table th, .users-table td { padding: 16px 24px; }
        .users-table thead { background-color: #f8fafc; border-bottom: 1px solid #e2e8f0; }
        .users-table th { font-size: 14px; font-weight: 600; color: #475569; }
        .users-table tbody tr { border-bottom: 1px solid #e2e8f0; }
        .user-name { font-weight: bold; color: #1e293b; }
        .user-email { font-size: 14px; color: #64748b; }
        
        .status-badge { font-size: 12px; font-weight: 600; padding: 4px 10px; border-radius: 9999px; }
        .status-active { background-color: #dcfce7; color: #166534; }
        .status-pending { background-color: #fef9c3; color: #854d0e; }
        .status-inactive { background-color: #fee2e2; color: #991b1b; }
        
        .action-btn { font-size: 12px; font-weight: 600; padding: 8px 12px; border-radius: 6px; transition: background-color 0.2s; }
        .btn-approve { background-color: #dcfce7; color: #166534; margin-right: 8px; }
        .btn-approve:hover { background-color: #bbf7d0; }
        .btn-deactivate { background-color: #fee2e2; color: #b91c1c; }
        .btn-deactivate:hover { background-color: #fecaca; }
        .btn-activate { background-color: #dcfce7; color: #166534; }
        .btn-activate:hover { background-color: #bbf7d0; }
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
                <a href="./AdminDashboard.aspx"><i class="fas fa-tachometer-alt"></i><span>Dashboard</span></a>
                <a href="./ManageUsers.aspx" class="active"><i class="fas fa-users"></i><span>Manage Users</span></a>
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
                <h1>Manage Users</h1>
            </header>

            <div class="table-container">
                <table class="users-table">
                    <thead>
                        <tr>
                            <th>USER</th>
                            <th>ROLE</th>
                            <th>STATUS</th>
                            <th style="text-align: right;">ACTIONS</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";
                            using (SqlConnection con = new SqlConnection(connectionString))
                            {
                                string query = "SELECT UserID, FullName, Email, Role, IsApproved, IsActive FROM Users WHERE Role != 'Admin' ORDER BY CreatedAt DESC";
                                using (SqlCommand cmd = new SqlCommand(query, con))
                                {
                                    con.Open();
                                    using (SqlDataReader reader = cmd.ExecuteReader())
                                    {
                                        while (reader.Read())
                                        {
                                            bool isApproved = Convert.ToBoolean(reader["IsApproved"]);
                                            bool isActive = Convert.ToBoolean(reader["IsActive"]);
                        %>
                                            <tr>
                                                <td>
                                                    <p class="user-name"><%= reader["FullName"] %></p>
                                                    <p class="user-email"><%= reader["Email"] %></p>
                                                </td>
                                                <td><%= reader["Role"] %></td>
                                                <td>
                                                    <% if (!isActive) { %>
                                                        <span class="status-badge status-inactive">Deactivated</span>
                                                    <% } else if (reader["Role"].ToString() == "Instructor" && !isApproved) { %>
                                                        <span class="status-badge status-pending">Pending Approval</span>
                                                    <% } else { %>
                                                        <span class="status-badge status-active">Active</span>
                                                    <% } %>
                                                </td>
                                                <td style="text-align: right;">
                                                    <% if (reader["Role"].ToString() == "Instructor" && !isApproved) { %>
                                                        <a href="ApproveUser.aspx?UserID=<%= reader["UserID"] %>" class="action-btn btn-approve">Approve</a>
                                                    <% } %>
                                                    
                                                    <a href="ToggleUserStatus.aspx?UserID=<%= reader["UserID"] %>" class="action-btn <%= isActive ? "btn-deactivate" : "btn-activate" %>">
                                                        <%= isActive ? "Deactivate" : "Activate" %>
                                                    </a>
                                                </td>
                                            </tr>
                        <%
                                        }
                                    }
                                }
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </main>
    </div>
</body>
</html>

