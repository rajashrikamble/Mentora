<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConfirmDeleteCourse.aspx.cs" Inherits="Mentora.ConfirmDeleteCourse" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<%
    // --- PAGE PROTECTION ---
    if (Session["UserID"] == null || Session["Role"] == null || Session["Role"].ToString() != "Instructor")
    {
        Response.Redirect("Login.aspx");
    }

    string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";
    string statusMessage = "";
    string statusColor = "red";

    try
    {
        string courseId = Request.Form["courseId"];

        if (string.IsNullOrEmpty(courseId))
        {
            throw new Exception("Course ID was not provided.");
        }

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            con.Open();
            // This query ensures an instructor can only delete their own courses.
            string query = "DELETE FROM Courses WHERE CourseID = @CourseID AND InstructorID = @InstructorID";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@CourseID", courseId);
                cmd.Parameters.AddWithValue("@InstructorID", Session["UserID"]);

                int rowsAffected = cmd.ExecuteNonQuery();

                if (rowsAffected > 0)
                {
                    statusMessage = "Course has been deleted successfully.";
                    statusColor = "green";
                }
                else
                {
                    statusMessage = "Delete failed. Course not found or you do not have permission to delete it.";
                }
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
    <title>Processing Deletion...</title>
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
        <a href="MyCourses.aspx">Back to My Courses</a>
        <a href="InstructorDashboard.aspx">Back to Dashboard</a>
    </div>
</body>
</html>
