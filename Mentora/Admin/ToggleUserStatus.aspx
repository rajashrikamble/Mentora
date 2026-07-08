<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ToggleUserStatus.aspx.cs" Inherits="Mentora.Admin.ToggleUserStatus" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<%
    // --- PAGE PROTECTION ---
    if (Session["UserID"] == null || Session["Role"] == null || Session["Role"].ToString() != "Admin")
    {
        Response.Redirect("../Login.aspx");
        return;
    }

    string userIdToToggle = Request.QueryString["UserID"];

    if (!string.IsNullOrEmpty(userIdToToggle))
    {
        string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            con.Open();
            // This clever query flips the value of IsActive. 
            // If it's 1, it becomes 0. If it's 0, it becomes 1.
            string query = "UPDATE Users SET IsActive = 1 - IsActive WHERE UserID = @UserID";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@UserID", userIdToToggle);
                cmd.ExecuteNonQuery();
            }
        }
    }

    // After processing, always redirect back to the Manage Users page.
    Response.Redirect("ManageUsers.aspx");
%>

