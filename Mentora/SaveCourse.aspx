<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SaveCourse.aspx.cs" Inherits="Mentora.SaveCourse" %>
<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="System.Web" %>

<%
    // --- PAGE PROTECTION ---
    // Ensure the user is a logged-in instructor before proceeding.
    if (Session["UserID"] == null || Session["Role"] == null || Session["Role"].ToString() != "Instructor")
    {
        Response.Redirect("Login.aspx");
        return;
    }

    string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";
    string statusMessage = "";
    string statusColor = "red"; // Default to error color

    try
    {
        // --- 1. Get Form Data ---
        string title = Request.Form["courseTitle"];
        string category = Request.Form["courseCategory"];
        string description = Request.Form["courseDescription"];
        string level = Request.Form["courseLevel"];
        decimal price = decimal.Parse(Request.Form["coursePrice"]); // Assuming price is required
        
        // Get InstructorID from the session
        int instructorId = Convert.ToInt32(Session["UserID"]);

        // --- 2. Handle File Upload ---
        string thumbnailPath = "";
        HttpPostedFile thumbnailFile = Request.Files["courseThumbnail"];

        if (thumbnailFile != null && thumbnailFile.ContentLength > 0)
        {
            // Create a unique filename to avoid overwrites
            string filename = Guid.NewGuid().ToString() + Path.GetExtension(thumbnailFile.FileName);
            // Define the server path to save the image (ensure this folder exists in your project)
            string savePath = Server.MapPath("~/CourseThumbnails/");
            
            // Create the directory if it doesn't already exist
            if (!Directory.Exists(savePath))
            {
                Directory.CreateDirectory(savePath);
            }
            
            thumbnailFile.SaveAs(savePath + filename);
            thumbnailPath = "/CourseThumbnails/" + filename; // This is the relative path to store in the database
        }

        // --- 3. Save to Database ---
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            con.Open();
            string query = @"INSERT INTO Courses 
                             (InstructorID, Title, Category, Description, CourseLevel, Price, ThumbnailPath) 
                             VALUES 
                             (@InstructorID, @Title, @Category, @Description, @CourseLevel, @Price, @ThumbnailPath)";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                // Use parameters to prevent SQL injection
                cmd.Parameters.AddWithValue("@InstructorID", instructorId);
                cmd.Parameters.AddWithValue("@Title", title);
                cmd.Parameters.AddWithValue("@Category", category);
                cmd.Parameters.AddWithValue("@Description", description);
                cmd.Parameters.AddWithValue("@CourseLevel", level);
                cmd.Parameters.AddWithValue("@Price", price);
                
                // If no file was uploaded, save a NULL value to the database
                if (string.IsNullOrEmpty(thumbnailPath))
                {
                    cmd.Parameters.AddWithValue("@ThumbnailPath", DBNull.Value);
                }
                else
                {
                    cmd.Parameters.AddWithValue("@ThumbnailPath", thumbnailPath);
                }

                cmd.ExecuteNonQuery();

                statusMessage = "Course created successfully!";
                statusColor = "green";
            }
        }
    }
    catch (Exception ex)
    {
        // Display any errors that occur during the process
        statusMessage = "An error occurred: " + ex.Message;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Processing Course Creation...</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; background-color: #f1f5f9; text-align: center; margin: 0; }
        .status-box { padding: 30px 40px; border-radius: 12px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); background-color: white; }
        .status-box h2 { font-size: 22px; margin-top: 0; }
        .status-box a { display: inline-block; margin-top: 20px; margin-right: 10px; padding: 10px 20px; background-color: #8b5cf6; color: white; text-decoration: none; border-radius: 6px; font-weight: 600; transition: background-color 0.2s; }
        .status-box a:hover { background-color: #7c3aed; }
    </style>
</head>
<body>
    <div class="status-box">
        <h2 style="color: <%= statusColor %>;"><%= statusMessage %></h2>
        <a href="CreateCourse.aspx">Create Another Course</a>
        <a href="InstructorDashboard.aspx">Back to Dashboard</a>
    </div>
</body>
</html>




