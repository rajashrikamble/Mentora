<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TakeQuiz.aspx.cs" Inherits="Mentora.Student.TakeQuiz" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Import Namespace="System.Collections.Generic" %>

<%
    // --- PAGE PROTECTION & DATA FETCHING ---
    if (Session["UserID"] == null || Session["Role"] == null || Session["Role"].ToString() != "Student")
    {
        Response.Redirect("../Login.aspx");
    }

    string quizId = Request.QueryString["QuizID"];
    if (string.IsNullOrEmpty(quizId))
    {
        Response.Redirect("MyQuizzes.aspx");
    }

    string quizTitle = "";
    string quizInstructions = "";
    int timeLimit = 0;
    
    // This list will hold all the questions and their options
    var questions = new List<Dictionary<string, object>>();
    string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";

    using (SqlConnection con = new SqlConnection(connectionString))
    {
        con.Open();
        int studentId = 0;
        var idCmd = new SqlCommand("SELECT Linked_ID FROM Users WHERE UserID = @UserID", con);
        idCmd.Parameters.AddWithValue("@UserID", Session["UserID"]);
        var result = idCmd.ExecuteScalar();
        if(result != null) studentId = Convert.ToInt32(result);

        // SECURITY CHECK: Verify student is enrolled in the course this quiz belongs to.
        var enrollCmd = new SqlCommand(@"SELECT COUNT(*) FROM Enrollments e 
                                          INNER JOIN Quizzes q ON e.CourseID = q.CourseID 
                                          WHERE e.StudentID = @StudentID AND q.QuizID = @QuizID", con);
        enrollCmd.Parameters.AddWithValue("@StudentID", studentId);
        enrollCmd.Parameters.AddWithValue("@QuizID", quizId);
        if ((int)enrollCmd.ExecuteScalar() == 0)
        {
            Response.Redirect("MyQuizzes.aspx"); // Not enrolled, send them back
        }

        // Get Quiz Details
        var quizCmd = new SqlCommand("SELECT Title, Instructions, TimeLimitMinutes FROM Quizzes WHERE QuizID = @QuizID", con);
        quizCmd.Parameters.AddWithValue("@QuizID", quizId);
        using (var reader = quizCmd.ExecuteReader())
        {
            if (reader.Read())
            {
                quizTitle = reader["Title"].ToString();
                quizInstructions = reader["Instructions"].ToString();
                if(reader["TimeLimitMinutes"] != DBNull.Value) timeLimit = Convert.ToInt32(reader["TimeLimitMinutes"]);
            }
        }
        
        // Get Questions for this Quiz
        var questionsCmd = new SqlCommand("SELECT QuestionID, QuestionText FROM QuizQuestions WHERE QuizID = @QuizID ORDER BY QuestionID", con);
        questionsCmd.Parameters.AddWithValue("@QuizID", quizId);
        using (var reader = questionsCmd.ExecuteReader())
        {
            while (reader.Read())
            {
                var question = new Dictionary<string, object>
                {
                    { "QuestionID", reader["QuestionID"] },
                    { "QuestionText", reader["QuestionText"] },
                    { "Options", new List<Dictionary<string, string>>() }
                };
                questions.Add(question);
            }
        }

        // For each question, get its options
        foreach (var question in questions)
        {
            var optionsCmd = new SqlCommand("SELECT OptionID, OptionText FROM QuizOptions WHERE QuestionID = @QuestionID", con);
            optionsCmd.Parameters.AddWithValue("@QuestionID", question["QuestionID"]);
            using (var reader = optionsCmd.ExecuteReader())
            {
                while (reader.Read())
                {
                    var options = (List<Dictionary<string, string>>)question["Options"];
                    options.Add(new Dictionary<string, string>
                    {
                        { "OptionID", reader["OptionID"].ToString() },
                        { "OptionText", reader["OptionText"].ToString() }
                    });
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
    <title><%= quizTitle %> - Mentora</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        body { margin: 0; background-color: #f1f5f9; font-family: sans-serif; }
        .quiz-container { max-width: 800px; margin: 40px auto; background-color: white; border-radius: 12px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        .quiz-header { padding: 30px; border-bottom: 1px solid #e5e7eb; }
        .quiz-header h1 { font-size: 28px; font-weight: bold; margin: 0; }
        .quiz-header p { margin: 8px 0 0 0; color: #64748b; }
        .quiz-body { padding: 30px; }
        .question-block { margin-bottom: 32px; }
        .question-text { font-size: 18px; font-weight: 600; margin-bottom: 16px; }
        .option-label { display: block; background-color: #f8fafc; padding: 14px; border: 1px solid #e5e7eb; border-radius: 8px; margin-bottom: 10px; cursor: pointer; }
        .option-label:hover { background-color: #f1f5f9; }
        .option-label input { margin-right: 12px; }
        .submit-btn { width: 100%; background-color: #8b5cf6; color: white; padding: 14px; border: none; border-radius: 8px; font-size: 16px; font-weight: 600; cursor: pointer; }
    </style>
</head>
<body>
    <div class="quiz-container">
        <div class="quiz-header">
            <h1><%= quizTitle %></h1>
            <p><%= quizInstructions %></p>
            <% if(timeLimit > 0) { %>
                <p><strong>Time Limit:</strong> <%= timeLimit %> minutes</p>
            <% } %>
        </div>
        <div class="quiz-body">
            <form method="post" action="SubmitQuiz.aspx">
                <input type="hidden" name="quizId" value="<%= quizId %>" />
                <% foreach (var question in questions) { %>
                    <div class="question-block">
                        <p class="question-text"><%= question["QuestionText"] %></p>
                        <% foreach (var option in (List<Dictionary<string, string>>)question["Options"]) { %>
                            <label class="option-label">
                                <input type="radio" name="question_<%= question["QuestionID"] %>" value="<%= option["OptionID"] %>" required />
                                <%= option["OptionText"] %>
                            </label>
                        <% } %>
                    </div>
                <% } %>
                <button type="submit" class="submit-btn">Submit Quiz</button>
            </form>
        </div>
    </div>
</body>
</html>

