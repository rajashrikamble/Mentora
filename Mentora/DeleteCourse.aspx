<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DeleteCourse.aspx.cs" Inherits="Mentora.DeleteCourse" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<%
    // --- PAGE PROTECTION ---
    if (Session["UserID"] == null || Session["Role"] == null || Session["Role"].ToString() != "Instructor")
    {
        Response.Redirect("Login.aspx");
    }

    string courseId = Request.QueryString["CourseID"];
    string courseTitle = "";

    if (string.IsNullOrEmpty(courseId))
    {
        Response.Redirect("MyCourses.aspx");
    }

    // Fetch the course title to display in the confirmation message
    string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";
    using (SqlConnection con = new SqlConnection(connectionString))
    {
        string query = "SELECT Title FROM Courses WHERE CourseID = @CourseID AND InstructorID = @InstructorID";
        using (SqlCommand cmd = new SqlCommand(query, con))
        {
            cmd.Parameters.AddWithValue("@CourseID", courseId);
            cmd.Parameters.AddWithValue("@InstructorID", Session["UserID"]);
            con.Open();
            object result = cmd.ExecuteScalar();
            if (result != null)
            {
                courseTitle = result.ToString();
            }
            else
            {
                // If the course doesn't exist or doesn't belong to the instructor, redirect
                Response.Redirect("MyCourses.aspx");
            }
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Confirm Deletion</title>
    <style>
        body { font-family: sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; background-color: #f1f5f9; text-align: center; }
        .confirm-box { padding: 30px 40px; border-radius: 12px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); background-color: white; }
        .confirm-box h2 { font-size: 22px; margin-top: 0; color: #b91c1c; }
        .confirm-box p { font-size: 16px; color: #475569; }
        .confirm-box .buttons a, .confirm-box .buttons button { display: inline-block; margin-top: 20px; margin: 10px; padding: 10px 20px; text-decoration: none; border-radius: 6px; font-weight: 600; border: none; cursor: pointer; }
        .btn-danger { background-color: #ef4444; color: white; }
        .btn-secondary { background-color: #e2e8f0; color: #475569; }
    </style>
</head>
<body>
    <div class="confirm-box">
        <h2>Confirm Deletion</h2>
        <p>Are you sure you want to permanently delete the course "<%= courseTitle %>"?</p>
        <p>This action cannot be undone.</p>
        
        <div class="buttons">
            <form method="post" action="ConfirmDeleteCourse.aspx" style="display: inline;">
                <input type="hidden" name="courseId" value="<%= courseId %>" />
                <button type="submit" class="btn-danger">Yes, Delete Course</button>
            </form>
            <a href="MyCourses.aspx" class="btn-secondary">Cancel</a>
        </div>
    </div>
</body>
</html>


