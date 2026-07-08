<%@ Page Language="C#" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data" %>

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            DataTable coursesTable = new DataTable();
            coursesTable.Columns.Add("Title", typeof(string));
            coursesTable.Columns.Add("Category", typeof(string));
            coursesTable.Columns.Add("Enrolled", typeof(int));
            coursesTable.Columns.Add("Status", typeof(string));

            coursesTable.Rows.Add("Introduction to Web Development", "Web Development", 125, "Published");
            coursesTable.Rows.Add("Advanced Data Analysis", "Data Science", 0, "Draft");
            coursesTable.Rows.Add("Social Media Marketing Masterclass", "Digital Marketing", 210, "Published");
            coursesTable.Rows.Add("The Ultimate Guide to C#", "Programming", 78, "Published");

            CoursesRepeater.DataSource = coursesTable;
            CoursesRepeater.DataBind();
        }
    }
</script>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Courses - Mentora</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        /* --- Basic Setup & Typography --- */
        body {
            margin: 0;
            background-color: #f1f5f9; /* slate-100 */
            font-family: sans-serif;
            color: #334155; /* slate-700 */
        }

        a {
            text-decoration: none;
            color: inherit;
        }

        /* --- Main Layout --- */
        .dashboard-layout {
            display: flex;
            min-height: 100vh;
        }

        /* --- Sidebar --- */
        .sidebar {
            width: 256px; /* w-64 */
            background-color: #ffffff;
            box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1); /* shadow-md */
            flex-shrink: 0;
            position: relative;
        }
        
        .sidebar-header {
            padding: 24px;
            display: flex;
            align-items: center;
        }

        .sidebar-header .fa-graduation-cap {
            font-size: 30px;
            color: #8b5cf6; /* purple-600 */
            margin-right: 12px;
        }

        .sidebar-header .brand-name {
            font-size: 24px;
            font-weight: bold;
            color: #1e293b; /* gray-800 */
        }
        
        .sidebar-nav {
            margin-top: 24px;
        }

        .sidebar-nav a {
            display: flex;
            align-items: center;
            padding: 12px 24px;
            color: #475569; /* gray-600 */
        }
        
        .sidebar-nav a:hover {
            background-color: #f8fafc; /* slate-50 */
        }

        .sidebar-nav a.active {
            background-color: #ede9fe; /* purple-100 */
            color: #8b5cf6; /* purple-700 */
            font-weight: 600;
            border-right: 4px solid #8b5cf6;
        }

        .sidebar-nav i {
            width: 24px;
            text-align: center;
            margin-right: 16px;
        }

        .sidebar-footer {
            position: absolute;
            bottom: 0;
            width: 100%;
            padding: 24px;
            box-sizing: border-box;
        }
        
        .sidebar-footer a:hover {
            color: #8b5cf6; /* purple-600 */
        }

        /* --- Main Content --- */
        .main-content {
            flex-grow: 1;
            padding: 32px;
            overflow-y: auto;
        }

        /* --- Header in Main Content --- */
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 32px;
        }
        
        .search-bar {
            position: relative;
            width: 100%;
            max-width: 448px;
        }
        
        .search-bar i {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: #9ca3af; /* gray-400 */
        }

        .search-bar input {
            width: 100%;
            background-color: white;
            border-radius: 8px;
            padding: 12px 16px 12px 48px;
            border: 1px solid #e5e7eb;
            outline: none;
            box-sizing: border-box;
        }
        
        .search-bar input:focus {
            border-color: #a78bfa;
            box-shadow: 0 0 0 2px #c4b5fd;
        }
        
        .header-profile {
            display: flex;
            align-items: center;
            gap: 16px;
        }
        
        .header-profile img {
            width: 40px;
            height: 40px;
            border-radius: 50%;
        }

        .header-profile .user-name {
            font-weight: 600;
            color: #1e293b; /* gray-800 */
        }
        
        .header-profile .user-role {
            font-size: 14px;
            color: #64748b; /* gray-500 */
        }

        /* --- Page-specific Content --- */
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
        }
        
        .page-header h1 {
            font-size: 30px;
            font-weight: bold;
            color: #1e293b;
        }

        .create-course-btn {
            background-color: #8b5cf6; /* purple-600 */
            color: white;
            font-weight: 600;
            padding: 8px 20px;
            border-radius: 6px;
            transition: background-color 0.3s;
        }

        .create-course-btn:hover {
            background-color: #7c3aed; /* purple-700 */
        }
        
        /* --- Courses Table --- */
        .table-container {
            background-color: white;
            border-radius: 12px;
            box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1);
            overflow: hidden;
        }
        
        .courses-table {
            width: 100%;
            text-align: left;
            border-collapse: collapse;
        }
        
        .courses-table th, .courses-table td {
            padding: 16px 24px;
        }

        .courses-table thead {
            background-color: #f8fafc; /* slate-50 */
            border-bottom: 1px solid #e2e8f0; /* slate-200 */
        }
        
        .courses-table th {
            font-size: 14px;
            font-weight: 600;
            color: #475569;
        }

        .courses-table tbody tr {
            border-bottom: 1px solid #e2e8f0;
        }
        
        .courses-table .course-title {
            font-weight: bold;
            color: #1e293b;
        }

        .courses-table .course-category {
            font-size: 14px;
            color: #64748b;
        }
        
        .courses-table .status-badge {
            font-size: 12px;
            font-weight: 600;
            padding: 4px 10px;
            border-radius: 9999px;
        }
        
        .status-published {
            background-color: #dcfce7; /* green-100 */
            color: #166534; /* green-700 */
        }
        
        .status-draft {
            background-color: #fef9c3; /* yellow-100 */
            color: #854d0e; /* yellow-700 */
        }
    </style>
</head>
<body class="bg-slate-100 font-sans">
    <form id="form1" runat="server">
        <div class="dashboard-layout">
            <!-- Sidebar Navigation -->
            <aside class="sidebar">
                <div class="sidebar-header">
                    <i class="fas fa-graduation-cap"></i>
                    <span class="brand-name">Mentora</span>
                </div>
                <nav class="sidebar-nav">
                    <a href="./InstructorDashboard.aspx">
                        <i class="fas fa-tachometer-alt"></i>
                        <span>Dashboard</span>
                    </a>
                    <a href="./CreateCourse.aspx">
                        <i class="fas fa-plus-circle"></i>
                        <span>Create Course</span>
                    </a>
                    <a href="./ManageCourses.aspx" class="active">
                        <i class="fas fa-book-open"></i>
                        <span>My Courses</span>
                    </a>
                   <a href="./CreateAssignment.aspx" class="flex items-center px-6 py-3 text-gray-600 hover:bg-slate-50">
                    <i class="fas fa-tasks w-6 text-center"></i>
                    <span class="ml-4">Assignments</span>
                   </a>
                   <a href="./CreateQuiz.aspx" class="flex items-center px-6 py-3 text-gray-600 hover:bg-slate-50">
                    <i class="fas fa-question-circle w-6 text-center"></i>
                    <span class="ml-4">Quizzes</span>
                   </a>
                     <a href="#">
                        <i class="fas fa-chart-line"></i>
                        <span>Student Analytics</span>
                    </a>
                </nav>
                <div class="sidebar-footer">
                    <a href="#">
                        <i class="fas fa-sign-out-alt"></i>
                        <span>Logout</span>
                    </a>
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
                            <p class="user-name">Dr. Sana Shaikh</p>
                            <p class="user-role">Instructor</p>
                        </div>
                    </div>
                </header>

                <!-- Page-specific content for My Courses in a table -->
                <div>
                    <div class="page-header">
                        <h1>My Courses</h1>
                        <a href="./CreateCourse.aspx" class="create-course-btn">
                            <i class="fas fa-plus" style="margin-right: 8px;"></i> Create New Course
                        </a>
                    </div>
                    
                    <!-- Courses Table -->
                    <div class="table-container">
                        <table class="courses-table">
                            <thead>
                                <tr>
                                    <th>COURSE</th>
                                    <th>ENROLLED</th>
                                    <th>STATUS</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="CoursesRepeater" runat="server">
                                    <ItemTemplate>
                                        <tr>
                                            <td>
                                                <p class="course-title"><%# Eval("Title") %></p>
                                                <p class="course-category"><%# Eval("Category") %></p>
                                            </td>
                                            <td><%# Eval("Enrolled") %></td>
                                            <td>
                                                <span class='status-badge <%# (Eval("Status").ToString() == "Published") ? "status-published" : "status-draft" %>'>
                                                    <%# Eval("Status") %>
                                                </span>
                                            </td>
                                        </tr>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </tbody>
                        </table>
                    </div>
                </div>
            </main>
        </div>
    </form>
</body>
</html>

