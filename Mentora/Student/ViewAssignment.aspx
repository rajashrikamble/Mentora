<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewAssignment.aspx.cs" Inherits="Mentora.Student.ViewAssignment" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<%
    // --- PAGE PROTECTION & DATA FETCHING ---
    if (Session["UserID"] == null || Session["Role"] == null || Session["Role"].ToString() != "Student")
    {
        Response.Redirect("../Login.aspx");
    }

    string assignmentId = Request.QueryString["AssignmentID"];
    if (string.IsNullOrEmpty(assignmentId))
    {
        Response.Redirect("MyAssignments.aspx");
    }

    string assignmentTitle = "";
    string courseTitle = "";
    string instructions = "";
    string dueDate = "N/A";
    string totalPoints = "N/A";
    string attachmentPath = "";
    
    string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";

    using (SqlConnection con = new SqlConnection(connectionString))
    {
        con.Open();
        int studentId = Convert.ToInt32(Session["LinkedID"]);

        // SECURITY CHECK: Verify the student is enrolled in the course this assignment belongs to.
        var enrollCmd = new SqlCommand(@"SELECT COUNT(*) FROM Enrollments e 
                                          INNER JOIN Assignments a ON e.CourseID = a.CourseID 
                                          WHERE e.StudentID = @StudentID AND a.AssignmentID = @AssignmentID", con);
        enrollCmd.Parameters.AddWithValue("@StudentID", studentId);
        enrollCmd.Parameters.AddWithValue("@AssignmentID", assignmentId);
        if ((int)enrollCmd.ExecuteScalar() == 0)
        {
            Response.Redirect("MyAssignments.aspx"); // Not enrolled, send them back
        }

        // Get Assignment Details
        string query = @"SELECT a.Title, c.Title AS CourseTitle, a.Instructions, a.DueDate, a.TotalPoints, a.AttachmentPath
                         FROM Assignments a
                         INNER JOIN Courses c ON a.CourseID = c.CourseID
                         WHERE a.AssignmentID = @AssignmentID";
        using(var cmd = new SqlCommand(query, con))
        {
            cmd.Parameters.AddWithValue("@AssignmentID", assignmentId);
            using(var reader = cmd.ExecuteReader())
            {
                if(reader.Read())
                {
                    assignmentTitle = reader["Title"].ToString();
                    courseTitle = reader["CourseTitle"].ToString();
                    instructions = reader["Instructions"].ToString();
                    if(reader["DueDate"] != DBNull.Value) dueDate = ((DateTime)reader["DueDate"]).ToString("dd MMM yyyy");
                    if(reader["TotalPoints"] != DBNull.Value) totalPoints = reader["TotalPoints"].ToString();
                    if(reader["AttachmentPath"] != DBNull.Value) attachmentPath = reader["AttachmentPath"].ToString();
                }
            }
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= assignmentTitle %> - Mentora</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        body { margin: 0; background-color: #f1f5f9; font-family: sans-serif; }
        .container { max-width: 900px; margin: 40px auto; }
        .assignment-box { background-color: white; border-radius: 12px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        .header { padding: 30px; border-bottom: 1px solid #e5e7eb; }
        .header a { color: #475569; text-decoration: none; font-weight: 600; }
        .header h1 { font-size: 28px; font-weight: bold; margin: 10px 0 0 0; }
        .header .course-name { color: #64748b; }
        
        .details-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; padding: 20px 30px; border-bottom: 1px solid #e5e7eb; }
        .detail-item p { margin: 0; font-size: 14px; color: #64748b; }
        .detail-item span { font-weight: 600; color: #1e293b; }
        
        .instructions { padding: 30px; line-height: 1.6; }
        .instructions h2 { font-size: 20px; font-weight: bold; margin-top: 0; margin-bottom: 12px; }

        .download-section { padding: 0 30px 30px 30px; }
        .download-btn { display: inline-block; background-color: #8b5cf6; color: white; padding: 10px 20px; border-radius: 6px; font-weight: 600; }
        
        .submission-box { margin-top: 32px; }
        .form-label { display: block; font-weight: 600; color: #475569; margin-bottom: 8px; }
        .form-input { width: 100%; padding: 12px; border: 1px solid #d1d5db; border-radius: 6px; box-sizing: border-box; }
        .submit-btn { background-color: #16a34a; color: white; padding: 12px 24px; border: none; border-radius: 6px; font-size: 16px; font-weight: 600; cursor: pointer; margin-top: 16px; }
    </style>
</head>
<body>
    <div class="container">
        <div class="assignment-box">
            <div class="header">
                <a href="MyAssignments.aspx"><i class="fas fa-arrow-left"></i> Back to Assignments</a>
                <h1><%= assignmentTitle %></h1>
                <p class="course-name">For course: <%= courseTitle %></p>
            </div>
            <div class="details-grid">
                <div class="detail-item"><p>Due Date: <span><%= dueDate %></span></p></div>
                <div class="detail-item"><p>Total Points: <span><%= totalPoints %></span></p></div>
            </div>
            <div class="instructions">
                <h2>Instructions</h2>
                <p><%= instructions.Replace(Environment.NewLine, "<br/>") %></p>
            </div>
            <% if (!string.IsNullOrEmpty(attachmentPath)) { %>
                <div class="download-section">
                    <a href="..<%= attachmentPath %>" class="download-btn" download>
                        <i class="fas fa-download"></i> Download Attached File
                    </a>
                </div>
            <% } %>
        </div>

        <div class="assignment-box submission-box">
             <div class="instructions">
                <h2>Submit Your Work</h2>
                <form method="post" action="SubmitAssignment.aspx" enctype="multipart/form-data">
                    <input type="hidden" name="assignmentId" value="<%= assignmentId %>" />
                    <div class="form-group">
                        <label for="submissionFile" class="form-label">Upload your file</label>
                        <input type="file" id="submissionFile" name="submissionFile" class="form-input" required>
                    </div>
                    <button type="submit" class="submit-btn">Submit Assignment</button>
                </form>
            </div>
        </div>
    </div>
</body>
</html>

