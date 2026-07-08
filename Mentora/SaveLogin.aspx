<%@ Page Language="C#" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<%
    string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";
    string email = Request.Form["email"];
    string password = Request.Form["password"];

    using (SqlConnection con = new SqlConnection(connectionString))
    {
        con.Open();
        
        string query = @"SELECT UserID, FullName, Role, Linked_ID 
                         FROM Users 
                         WHERE Email = @Email AND Password = @Password AND IsEmailVerified = 1 AND IsActive = 1";

        using (SqlCommand cmd = new SqlCommand(query, con))
        {
            cmd.Parameters.AddWithValue("@Email", email);
            cmd.Parameters.AddWithValue("@Password", password);

            using (SqlDataReader reader = cmd.ExecuteReader())
            {
                if (reader.Read())
                {
                    // --- FIXED: Read all data from the reader into variables FIRST ---
                    string userId = reader["UserID"].ToString();
                    string fullName = reader["FullName"].ToString();
                    string role = reader["Role"].ToString();
                    string linkedId = reader["Linked_ID"].ToString();
                    
                    bool isProfileComplete = false;

                    if (role == "Admin")
                    {
                        isProfileComplete = true;
                    }
                    else if (role == "Student" || role == "Instructor")
                    {
                        reader.Close(); // It is now safe to close the reader.
                        
                        string profileCheckQuery = (role == "Student")
                            ? "SELECT COUNT(*) FROM Students WHERE StudentID = @ID"
                            : "SELECT COUNT(*) FROM Instructors WHERE InstructorID = @ID";
                        
                        using (SqlCommand profileCmd = new SqlCommand(profileCheckQuery, con))
                        {
                            profileCmd.Parameters.AddWithValue("@ID", linkedId);
                            if ((int)profileCmd.ExecuteScalar() > 0)
                            {
                                isProfileComplete = true;
                            }
                        }
                    }

                    if (isProfileComplete)
                    {
                        // --- FIXED: Use the variables we saved earlier to set the session ---
                        Session["UserID"] = userId;
                        Session["FullName"] = fullName;
                        Session["Role"] = role;
                        Session["LinkedID"] = linkedId;

                        if (role == "Admin")
                        {
                            Response.Redirect("Admin/AdminDashboard.aspx");
                        }
                        else if (role == "Instructor")
                        {
                            Response.Redirect("InstructorDashboard.aspx");
                        }
                        else
                        {
                            Response.Redirect("Student/StudentDashboard.aspx");
                        }
                    }
                    else
                    {
                        Response.Redirect("Login.aspx?error=1");
                    }
                }
                else
                {
                    Response.Redirect("Login.aspx?error=1");
                }
            }
        }
    }
%>

