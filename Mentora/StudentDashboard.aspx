<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentDashboard.aspx.cs" Inherits="Mentora.StudentDashboard" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard</title>
    <link rel="stylesheet" href="Css/StudentDashboard.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
    <div class="dashboard-container">
        <aside class="sidebar">
            <div class="sidebar-header">
                <h2><i class="fa-solid fa-graduation-cap"></i> My LMS</h2>
            </div>
            <ul class="sidebar-nav">
                <li class="active"><a href="#"><i class="fa-solid fa-table-columns"></i> Dashboard</a></li>
                <li><a href="#"><i class="fa-solid fa-credit-card"></i> Payment info</a></li>
                <li><a href="#"><i class="fa-solid fa-book-open"></i> Course registration</a></li>
                <li><a href="#"><i class="fa-solid fa-clipboard-list"></i> Results</a></li>
                <li><a href="#"><i class="fa-solid fa-file-lines"></i> Exam</a></li>
            </ul>
            <div class="sidebar-footer">
                <a href="#"><i class="fa-solid fa-arrow-right-from-bracket"></i> Logout</a>
            </div>
        </aside>

        <main class="main-content">
            <header class="main-header">
                <div class="search-box">
                    <i class="fa-solid fa-magnifying-glass"></i>
                    <input type="text" placeholder="Search here...">
                </div>
                <div class="user-profile">
                    <img src="https://via.placeholder.com/40" alt="User Avatar">
                    <div class="user-info">
                        <asp:Label ID="lblUserName" runat="server" CssClass="user-name" Text="John Doe"></asp:Label>
                        <asp:Label ID="lblUserYear" runat="server" CssClass="user-year" Text="3rd year"></asp:Label>
                    </div>
                </div>
            </header>

            <section class="welcome-banner">
                <div class="welcome-text">
                    <h1>Welcome back, <asp:Literal ID="litUserName" runat="server">John</asp:Literal>!</h1>
                    <p>You have courses to complete.</p>
                </div>
                <div class="welcome-image">
                    
                </div>
            </section>

            <section class="enrolled-courses">
                <h3>Enrolled Courses</h3>
                <div class="course-grid">
                    <asp:Repeater ID="coursesRepeater" runat="server">
                        <ItemTemplate>
                            <a href='CourseDetails.aspx?CourseID=<%# Eval("CourseID") %>' class="course-card-link">
                                <div class="course-card">
                                    <img src='<%# Eval("CourseImageUrl") %>' alt="Course Image">
                                    <h4><%# Eval("CourseName") %></h4>
                                    <div class="progress-bar">
                                        <div class="progress" style='width: <%# Eval("ProgressPercentage") %>%'></div>
                                    </div>
                                    <span><%# Eval("ProgressPercentage") %>% Completed</span>
                                </div>
                            </a>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </section>
        </main>
    </div>
</body>
</html>