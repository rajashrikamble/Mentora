<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ApproveUser.aspx.cs" Inherits="Mentora.Admin.ApproveUser" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<%
    // --- PAGE PROTECTION ---
    if (Session["UserID"] == null || Session["Role"] == null || Session["Role"].ToString() != "Admin")
    {
        Response.Redirect("../Login.aspx");
        return;
    }

    string userIdToApprove = Request.QueryString["UserID"];

    if (!string.IsNullOrEmpty(userIdToApprove))
    {
        string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            con.Open();
            // This query updates the IsApproved flag to 1 (true) for the selected user.
            string query = "UPDATE Users SET IsApproved = 1 WHERE UserID = @UserID AND Role = 'Instructor'";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@UserID", userIdToApprove);
                cmd.ExecuteNonQuery();
            }
        }
    }

    // After processing, always redirect back to the Manage Users page.
    Response.Redirect("ManageUsers.aspx");
%>

