<%@ Page Language="C#" %>
<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="System.Web" %>

<script runat="server">
    // We declare these variables here so they are accessible by the whole page.
    protected string statusMessage = "";
    protected string statusColor = "red";
    protected string courseId = "";

    protected void Page_Load(object sender, EventArgs e)
    {
        // --- PAGE PROTECTION ---
        if (Session["UserID"] == null || Session["Role"] == null || Session["Role"].ToString() != "Instructor")
        {
            Response.Redirect("Login.aspx");
            return;
        }

        string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";
        courseId = Request.Form["courseId"]; // Assign to the class-level variable

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            con.Open();
            SqlTransaction transaction = con.BeginTransaction();

            try
            {
                // --- 1. Get Form Data ---
                string chapterTitle = Request.Form["chapterTitle"];
                string chapterDescription = Request.Form["chapterDescription"];
                HttpPostedFile chapterVideoFile = Request.Files["chapterVideo"];

                if (string.IsNullOrEmpty(courseId) || string.IsNullOrEmpty(chapterTitle) || chapterVideoFile == null || chapterVideoFile.ContentLength == 0)
                {
                    throw new Exception("Course ID, Chapter Title, and a video file are required.");
                }

                // --- 2. Handle Video File Upload ---
                string videoPath = "";
                string videoFilename = Guid.NewGuid().ToString() + Path.GetExtension(chapterVideoFile.FileName);
                string videoSavePath = Server.MapPath("~/CourseVideos/");
                
                if (!Directory.Exists(videoSavePath))
                {
                    Directory.CreateDirectory(videoSavePath);
                }
                
                chapterVideoFile.SaveAs(videoSavePath + videoFilename);
                videoPath = "/CourseVideos/" + videoFilename;

                // --- 3. Save to Database ---
                
                // First, determine the next chapter number for this course
                int nextChapterNumber = 1;
                string chapterQuery = "SELECT MAX(ChapterNumber) FROM CourseContent WHERE CourseID = @CourseID";
                using(SqlCommand chapterCmd = new SqlCommand(chapterQuery, con, transaction))
                {
                    chapterCmd.Parameters.AddWithValue("@CourseID", courseId);
                    object result = chapterCmd.ExecuteScalar();
                    if(result != DBNull.Value)
                    {
                        nextChapterNumber = Convert.ToInt32(result) + 1;
                    }
                }

                // Now, insert the new chapter content
                string query = @"INSERT INTO CourseContent 
                                 (CourseID, ChapterNumber, Title, Description, VideoPath) 
                                 VALUES 
                                 (@CourseID, @ChapterNumber, @Title, @Description, @VideoPath)";

                using (SqlCommand cmd = new SqlCommand(query, con, transaction))
                {
                    cmd.Parameters.AddWithValue("@CourseID", courseId);
                    cmd.Parameters.AddWithValue("@ChapterNumber", nextChapterNumber);
                    cmd.Parameters.AddWithValue("@Title", chapterTitle);
                    cmd.Parameters.AddWithValue("@Description", chapterDescription);
                    cmd.Parameters.AddWithValue("@VideoPath", videoPath);

                    cmd.ExecuteNonQuery();
                }

                transaction.Commit();
                statusMessage = "Chapter uploaded successfully!";
                statusColor = "green";
            }
            catch (Exception ex)
            {
                transaction.Rollback();
                statusMessage = "An error occurred: " + ex.Message;
            }
        }
    }
</script>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Processing...</title>
    <style>
        body { font-family: sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; background-color: #f1f5f9; text-align: center; }
        .status-box { padding: 30px 40px; border-radius: 12px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); background-color: white; }
        .status-box h2 { font-size: 22px; margin-top: 0; }
        .status-box a { display: inline-block; margin-top: 20px; margin-right: 10px; padding: 10px 20px; background-color: #8b5cf6; color: white; text-decoration: none; border-radius: 6px; font-weight: 600; }
    </style>
</head>
<body>
    <div class="status-box">
        <h2 style="color: <%= statusColor %>;"><%= statusMessage %></h2>
        <a href="ManageCourseContent.aspx?CourseID=<%= courseId %>">Back to Course Content</a>
        <a href="MyCourses.aspx">Back to My Courses</a>
    </div>
</body>
</html>

