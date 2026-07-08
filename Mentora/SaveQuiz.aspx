<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SaveQuiz.aspx.cs" Inherits="Mentora.SaveQuiz" %>
<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Import Namespace="System.Collections.Specialized" %>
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
    
    // Use a transaction to ensure all or nothing is saved. If one question fails, the whole quiz is rolled back.
    using (SqlConnection con = new SqlConnection(connectionString))
    {
        con.Open();
        SqlTransaction transaction = con.BeginTransaction();

        try
        {
            // --- 1. Get Main Quiz Data ---
            string quizTitle = Request.Form["quizTitle"];
            string instructions = Request.Form["instructions"];
            int courseId = Convert.ToInt32(Request.Form["course"]);
            int timeLimit = 0;
            if (!string.IsNullOrEmpty(Request.Form["timeLimit"]))
            {
                timeLimit = Convert.ToInt32(Request.Form["timeLimit"]);
            }
            int instructorId = Convert.ToInt32(Session["UserID"]);

            // --- 2. Insert into Quizzes table and get the new QuizID ---
            int newQuizId = 0;
            string quizQuery = @"INSERT INTO Quizzes (CourseID, InstructorID, Title, Instructions, TimeLimitMinutes) 
                                 OUTPUT INSERTED.QuizID 
                                 VALUES (@CourseID, @InstructorID, @Title, @Instructions, @TimeLimitMinutes)";

            using (SqlCommand cmd = new SqlCommand(quizQuery, con, transaction))
            {
                cmd.Parameters.AddWithValue("@CourseID", courseId);
                cmd.Parameters.AddWithValue("@InstructorID", instructorId);
                cmd.Parameters.AddWithValue("@Title", quizTitle);
                cmd.Parameters.AddWithValue("@Instructions", instructions);
                cmd.Parameters.AddWithValue("@TimeLimitMinutes", timeLimit);
                
                newQuizId = (int)cmd.ExecuteScalar();
            }

            if (newQuizId == 0)
            {
                throw new Exception("Failed to create the main quiz entry.");
            }

            // --- 3. Loop through all form fields to find and process questions ---
            int questionCounter = 1;
            while (Request.Form["questionText_" + questionCounter] != null)
            {
                string questionText = Request.Form["questionText_" + questionCounter];
                int points = Convert.ToInt32(Request.Form["points_" + questionCounter]);
                int correctAnswerValue = Convert.ToInt32(Request.Form["correctAnswer_" + questionCounter]);

                // Insert into QuizQuestions table and get the new QuestionID
                int newQuestionId = 0;
                string questionQuery = @"INSERT INTO QuizQuestions (QuizID, QuestionText, Points)
                                         OUTPUT INSERTED.QuestionID
                                         VALUES (@QuizID, @QuestionText, @Points)";

                using (SqlCommand cmd = new SqlCommand(questionQuery, con, transaction))
                {
                    cmd.Parameters.AddWithValue("@QuizID", newQuizId);
                    cmd.Parameters.AddWithValue("@QuestionText", questionText);
                    cmd.Parameters.AddWithValue("@Points", points);
                    newQuestionId = (int)cmd.ExecuteScalar();
                }

                // Now insert the 4 options for this question
                for (int i = 1; i <= 4; i++)
                {
                    string optionText = Request.Form[$"option_{questionCounter}_{i}"];
                    bool isCorrect = (i == correctAnswerValue);

                    string optionQuery = @"INSERT INTO QuizOptions (QuestionID, OptionText, IsCorrect)
                                           VALUES (@QuestionID, @OptionText, @IsCorrect)";
                    using (SqlCommand cmd = new SqlCommand(optionQuery, con, transaction))
                    {
                        cmd.Parameters.AddWithValue("@QuestionID", newQuestionId);
                        cmd.Parameters.AddWithValue("@OptionText", optionText);
                        cmd.Parameters.AddWithValue("@IsCorrect", isCorrect);
                        cmd.ExecuteNonQuery();
                    }
                }
                questionCounter++;
            }

            // If we reach here without errors, commit the transaction
            transaction.Commit();
            statusMessage = "Quiz created successfully!";
            statusColor = "green";
        }
        catch (Exception ex)
        {
            // If any error occurs, roll back the entire transaction
            transaction.Rollback();
            statusMessage = "An error occurred: " + ex.Message;
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Processing...</title>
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
        <a href="CreateQuiz.aspx">Create Another Quiz</a>
        <a href="InstructorDashboard.aspx">Back to Dashboard</a>
    </div>
</body>
</html>

