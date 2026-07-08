<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DeleteCourseContent.aspx.cs" Inherits="Mentora.DeleteCourseContent" %>
<%@ Import Namespace="System.Data.SqlClient" %>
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
    
    // Get IDs from the URL
    string contentId = Request.QueryString["ContentID"];
    string courseId = Request.QueryString["CourseID"]; // Needed for redirecting back

    if (!string.IsNullOrEmpty(contentId))
    {
        try
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                // This query is secure. It joins with the Courses table to ensure an instructor
                // can only delete content from a course that they own.
                string query = @"DELETE cc FROM CourseContent cc 
                                 INNER JOIN Courses c ON cc.CourseID = c.CourseID 
                                 WHERE cc.ContentID = @ContentID AND c.InstructorID = @InstructorID";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@ContentID", contentId);
                    cmd.Parameters.AddWithValue("@InstructorID", Session["UserID"]);
                    
                    int rowsAffected = cmd.ExecuteNonQuery();

                    if (rowsAffected > 0)
                    {
                        statusMessage = "Chapter has been deleted successfully.";
                        statusColor = "green";
                    }
                    else
                    {
                        statusMessage = "Delete failed. Chapter not found or you do not have permission to delete it.";
                    }
                }
            }
        }
        catch (Exception ex)
        {
            statusMessage = "An error occurred: " + ex.Message;
        }
    }
    else
    {
        statusMessage = "No content ID was provided.";
    }
    
    // After processing, always redirect back to the content management page.
    // This provides a smoother user experience than a separate status page.
    Response.Redirect($"ManageCourseContent.aspx?CourseID={courseId}&statusMessage={Server.UrlEncode(statusMessage)}");
%>

