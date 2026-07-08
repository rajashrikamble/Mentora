<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SaveAssignment.aspx.cs" Inherits="Mentora.SaveAssignment" %>
<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="System.Web" %>

<%
    // --- PAGE PROTECTION ---
    if (Session["UserID"] == null || Session["Role"] == null || Session["Role"].ToString() != "Instructor")
    {
        Response.Redirect("Login.aspx");
        return;
    }

    string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";
    string statusMessage = "";
    string statusColor = "red";

    try
    {
        // --- 1. Get Form Data ---
        string title = Request.Form["assignmentTitle"];
        string instructions = Request.Form["instructions"];
        int courseId = Convert.ToInt32(Request.Form["course"]);
        DateTime? dueDate = null;
        if (!string.IsNullOrEmpty(Request.Form["dueDate"]))
        {
            dueDate = Convert.ToDateTime(Request.Form["dueDate"]);
        }
        int totalPoints = 0;
        if (!string.IsNullOrEmpty(Request.Form["points"]))
        {
            totalPoints = Convert.ToInt32(Request.Form["points"]);
        }
        
        // Get InstructorID from session
        int instructorId = Convert.ToInt32(Session["UserID"]);

        // --- 2. Handle File Upload ---
        string attachmentPath = "";
        HttpPostedFile attachmentFile = Request.Files["attachment"];

        if (attachmentFile != null && attachmentFile.ContentLength > 0)
        {
            string filename = Guid.NewGuid().ToString() + Path.GetExtension(attachmentFile.FileName);
            string savePath = Server.MapPath("~/AssignmentFiles/");
            
            if (!Directory.Exists(savePath))
            {
                Directory.CreateDirectory(savePath);
            }
            
            attachmentFile.SaveAs(savePath + filename);
            attachmentPath = "/AssignmentFiles/" + filename;
        }

        // --- 3. Save to Database ---
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            con.Open();
            string query = @"INSERT INTO Assignments 
                             (CourseID, InstructorID, Title, Instructions, DueDate, TotalPoints, AttachmentPath) 
                             VALUES 
                             (@CourseID, @InstructorID, @Title, @Instructions, @DueDate, @TotalPoints, @AttachmentPath)";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@CourseID", courseId);
                cmd.Parameters.AddWithValue("@InstructorID", instructorId);
                cmd.Parameters.AddWithValue("@Title", title);
                cmd.Parameters.AddWithValue("@Instructions", string.IsNullOrEmpty(instructions) ? (object)DBNull.Value : instructions);
                cmd.Parameters.AddWithValue("@DueDate", dueDate.HasValue ? (object)dueDate.Value : DBNull.Value);
                cmd.Parameters.AddWithValue("@TotalPoints", totalPoints);
                cmd.Parameters.AddWithValue("@AttachmentPath", string.IsNullOrEmpty(attachmentPath) ? (object)DBNull.Value : attachmentPath);

                cmd.ExecuteNonQuery();

                statusMessage = "Assignment created successfully!";
                statusColor = "green";
            }
        }
    }
    catch (Exception ex)
    {
        statusMessage = "An error occurred: " + ex.Message;
    }
%>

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
        <a href="CreateAssignment.aspx">Create Another Assignment</a>
        <a href="InstructorDashboard.aspx">Back to Dashboard</a>
    </div>
</body>
</html>

