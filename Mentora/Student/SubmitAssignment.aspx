<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SubmitAssignment.aspx.cs" Inherits="Mentora.Student.SubmitAssignment" %>
<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="System.Web" %>

<%
    // --- PAGE PROTECTION ---
    if (Session["UserID"] == null || Session["Role"] == null || Session["Role"].ToString() != "Student")
    {
        Response.Redirect("../Login.aspx");
        return;
    }

    string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";
    string statusMessage = "";
    string statusColor = "red";
    string assignmentId = Request.Form["assignmentId"];

    try
    {
        // --- 1. Get Form Data ---
        int studentId = Convert.ToInt32(Session["LinkedID"]);
        HttpPostedFile submissionFile = Request.Files["submissionFile"];

        if (string.IsNullOrEmpty(assignmentId) || submissionFile == null || submissionFile.ContentLength == 0)
        {
            throw new Exception("Assignment ID and a file to upload are required.");
        }

        // --- 2. Handle File Upload ---
        string submissionPath = "";
        string filename = Guid.NewGuid().ToString() + Path.GetExtension(submissionFile.FileName);
        string savePath = Server.MapPath("~/AssignmentSubmissions/");
        
        if (!Directory.Exists(savePath))
        {
            Directory.CreateDirectory(savePath);
        }
        
        submissionFile.SaveAs(savePath + filename);
        submissionPath = "/AssignmentSubmissions/" + filename; // The path to store in the database

        // --- 3. Save Submission Record to Database ---
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            con.Open();
            // This query inserts a record of the submission.
            string query = @"INSERT INTO AssignmentSubmissions (AssignmentID, StudentID, FilePath) 
                             VALUES (@AssignmentID, @StudentID, @FilePath)";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@AssignmentID", assignmentId);
                cmd.Parameters.AddWithValue("@StudentID", studentId);
                cmd.Parameters.AddWithValue("@FilePath", submissionPath);

                cmd.ExecuteNonQuery();

                statusMessage = "Your assignment has been submitted successfully!";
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
    <title>Processing Submission...</title>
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
        <a href="MyAssignments.aspx">Back to Assignments</a>
        <a href="StudentDashboard.aspx">Back to Dashboard</a>
    </div>
</body>
</html>

