<%@ Page Language="C#" %>
<%@ Import Namespace="System.Data.SqlClient" %>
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

    try
    {
        int courseId = Convert.ToInt32(Request.Form["courseId"]);
        int studentId = 0;
        string userEmail = "";

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            con.Open();

            // --- NEW ALTERNATE WAY: A more robust two-step lookup ---
            
            // 1. First, get the email of the logged-in user from the Users table.
            var emailCmd = new SqlCommand("SELECT Email FROM Users WHERE UserID = @UserID", con);
            emailCmd.Parameters.AddWithValue("@UserID", Session["UserID"]);
            object emailResult = emailCmd.ExecuteScalar();

            if (emailResult == null || emailResult == DBNull.Value)
            {
                throw new Exception("Could not find the logged-in user's profile. Please try logging out and back in.");
            }
            userEmail = emailResult.ToString();
            
            // 2. Now, use that email to get the correct StudentID directly from the Students table.
            var studentIdCmd = new SqlCommand("SELECT StudentID FROM Students WHERE Email = @Email", con);
            studentIdCmd.Parameters.AddWithValue("@Email", userEmail);
            object studentIdResult = studentIdCmd.ExecuteScalar();

            if (studentIdResult != null && studentIdResult != DBNull.Value)
            {
                studentId = Convert.ToInt32(studentIdResult);
            }

            if (studentId == 0)
            {
                throw new Exception("Could not find a valid student profile. The link between the user and student records may be broken.");
            }

            // Check if the student is already enrolled
            var checkCmd = new SqlCommand("SELECT COUNT(*) FROM Enrollments WHERE CourseID = @CourseID AND StudentID = @StudentID", con);
            checkCmd.Parameters.AddWithValue("@CourseID", courseId);
            checkCmd.Parameters.AddWithValue("@StudentID", studentId);

            if ((int)checkCmd.ExecuteScalar() > 0)
            {
                statusMessage = "You are already enrolled in this course.";
                statusColor = "blue"; 
            }
            else
            {
                // If not enrolled, insert into the Enrollments table
                string query = "INSERT INTO Enrollments (CourseID, StudentID) VALUES (@CourseID, @StudentID)";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@CourseID", courseId);
                    cmd.Parameters.AddWithValue("@StudentID", studentId);
                    
                    cmd.ExecuteNonQuery();

                    statusMessage = "Payment successful! You are now enrolled in the course.";
                    statusColor = "green";
                }
            }
        }
    }
    catch (Exception ex)
    {
        statusMessage = "An error occurred during enrollment: " + ex.Message;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Processing Payment...</title>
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
        <a href="MyCourses.aspx">Go to My Courses</a>
        <a href="BrowseCourses.aspx">Browse More Courses</a>
    </div>
</body>
</html>

