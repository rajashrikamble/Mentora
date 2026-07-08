<%@ Page Language="C#" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Import Namespace="System.Collections.Generic" %>
<%@ Import Namespace="System.Web.Script.Serialization" %>

<%
    // --- PAGE PROTECTION & DATA FETCHING ---
    if (Session["UserID"] == null || Session["Role"] == null || Session["Role"].ToString() != "Student")
    {
        Response.Redirect("../Login.aspx");
    }

    string courseId = Request.QueryString["CourseID"];
    if (string.IsNullOrEmpty(courseId))
    {
        Response.Redirect("MyCourses.aspx");
    }

    string courseTitle = "";
    var chapters = new List<Dictionary<string, string>>();
    string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";

    using (SqlConnection con = new SqlConnection(connectionString))
    {
        con.Open();
        int studentId = 0;
        var idCmd = new SqlCommand("SELECT Linked_ID FROM Users WHERE UserID = @UserID", con);
        idCmd.Parameters.AddWithValue("@UserID", Session["UserID"]);
        var result = idCmd.ExecuteScalar();
        if(result != null) studentId = Convert.ToInt32(result);

        // SECURITY CHECK: Verify the student is enrolled in this course.
        var enrollCmd = new SqlCommand("SELECT COUNT(*) FROM Enrollments WHERE CourseID = @CourseID AND StudentID = @StudentID", con);
        enrollCmd.Parameters.AddWithValue("@CourseID", courseId);
        enrollCmd.Parameters.AddWithValue("@StudentID", studentId);
        if ((int)enrollCmd.ExecuteScalar() == 0)
        {
            Response.Redirect("MyCourses.aspx");
        }

        // Get Course Title and its content.
        var courseCmd = new SqlCommand("SELECT Title FROM Courses WHERE CourseID = @CourseID", con);
        courseCmd.Parameters.AddWithValue("@CourseID", courseId);
        courseTitle = courseCmd.ExecuteScalar().ToString();
        
        var contentCmd = new SqlCommand("SELECT Title, Description, VideoPath FROM CourseContent WHERE CourseID = @CourseID ORDER BY ChapterNumber", con);
        contentCmd.Parameters.AddWithValue("@CourseID", courseId);
        using (var reader = contentCmd.ExecuteReader())
        {
            while (reader.Read())
            {
                chapters.Add(new Dictionary<string, string>
                {
                    { "Title", reader["Title"].ToString() },
                    { "Description", reader["Description"].ToString() },
                    { "VideoPath", reader["VideoPath"].ToString() }
                });
            }
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= courseTitle %> - Mentora</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        body { margin: 0; background-color: #f1f5f9; font-family: sans-serif; }
        .course-layout { display: flex; height: 100vh; }
        
        /* Playlist Sidebar */
        .playlist-sidebar { width: 350px; background-color: #ffffff; box-shadow: 2px 0 5px rgba(0,0,0,0.05); display: flex; flex-direction: column; }
        .playlist-header { padding: 20px; border-bottom: 1px solid #e5e7eb; }
        .playlist-header a { color: #475569; text-decoration: none; font-weight: 600; }
        .playlist-header h2 { font-size: 20px; font-weight: bold; margin: 10px 0 0 0; color: #1e293b; }
        .playlist-chapters { flex-grow: 1; overflow-y: auto; }
        
        /* UPDATED: Chapter item styles */
        .chapter-item { 
            display: flex; 
            align-items: center; /* Vertically align icon and text */
            padding: 12px 20px; /* Reduced vertical padding */
            border-bottom: 1px solid #f3f4f6; 
            cursor: pointer; 
        }
        .chapter-item:hover { background-color: #f8fafc; }
        .chapter-item.active { background-color: #ede9fe; }
        .chapter-item .play-icon { color: #a78bfa; margin-right: 16px; font-size: 18px; flex-shrink: 0; }
        .chapter-item .chapter-text-container {
            min-width: 0; /* Allows text to truncate in a flex container */
        }
        .chapter-item .chapter-title { 
            font-weight: 600; 
            color: #334155; 
            white-space: nowrap;      /* Prevent text wrapping */
            overflow: hidden;         /* Hide overflow */
            text-overflow: ellipsis;  /* Add ... for long text */
        }
        .no-content-message { padding: 20px; text-align: center; color: #64748b; }
        
        /* Video Player Area */
        .video-player-area { flex-grow: 1; display: flex; flex-direction: column; padding: 24px; }
        .video-player { width: 100%; background-color: #000; border-radius: 12px; aspect-ratio: 16 / 9; }
        .video-player video { width: 100%; height: 100%; border-radius: 12px; }
        .chapter-details { margin-top: 24px; }
        .chapter-details h1 { font-size: 28px; font-weight: bold; margin: 0; }
        .chapter-details p { margin-top: 8px; color: #64748b; font-size: 16px; line-height: 1.6; }
    </style>
</head>
<body>
    <div class="course-layout">
        <!-- Playlist of Chapters -->
        <aside class="playlist-sidebar">
            <div class="playlist-header">
                <a href="MyCourses.aspx"><i class="fas fa-arrow-left" style="margin-right: 8px;"></i> Back to My Courses</a>
                <h2><%= courseTitle %></h2>
            </div>
            <div class="playlist-chapters">
                <% if (chapters.Count > 0) { %>
                    <% for(int i = 0; i < chapters.Count; i++) { %>
                        <div class="chapter-item" onclick="playChapter(<%= i %>)">
                            <i class="fas fa-play-circle play-icon"></i>
                            <div class="chapter-text-container">
                                <p class="chapter-title">Chapter <%= i + 1 %>: <%= chapters[i]["Title"] %></p>
                            </div>
                        </div>
                    <% } %>
                <% } else { %>
                    <div class="no-content-message">
                        <p>No content has been uploaded for this course yet. Please check back later!</p>
                    </div>
                <% } %>
            </div>
        </aside>

        <!-- Main Video Player -->
        <main class="video-player-area">
            <div class="video-player">
                <video id="mainVideoPlayer" controls autoplay>
                    <!-- Video source will be set by JavaScript -->
                </video>
            </div>
            <div class="chapter-details">
                <h1 id="chapterDetailTitle"></h1>
                <p id="chapterDetailDescription"></p>
            </div>
        </main>
    </div>

    <script>
        const chaptersData = <%= new JavaScriptSerializer().Serialize(chapters) %>;
        const mainVideoPlayer = document.getElementById('mainVideoPlayer');
        const chapterDetailTitle = document.getElementById('chapterDetailTitle');
        const chapterDetailDescription = document.getElementById('chapterDetailDescription');
        const chapterItems = document.querySelectorAll('.chapter-item');

        function playChapter(index) {
            if (chaptersData[index]) {
                const chapter = chaptersData[index];

                // Note: The path must go up one level from the 'Student' folder
                mainVideoPlayer.src = ".." + chapter.VideoPath;
                mainVideoPlayer.play();

                chapterDetailTitle.textContent = `Chapter ${index + 1}: ${chapter.Title}`;
                chapterDetailDescription.textContent = chapter.Description;

                chapterItems.forEach(item => item.classList.remove('active'));
                chapterItems[index].classList.add('active');
            }
        }

        if (chaptersData.length > 0) {
            playChapter(0);
        } else {
            chapterDetailTitle.textContent = "No content available";
            chapterDetailDescription.textContent = "The instructor has not uploaded any videos for this course yet.";
        }
    </script>
</body>
</html>

