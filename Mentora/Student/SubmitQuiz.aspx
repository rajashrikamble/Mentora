<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SubmitQuiz.aspx.cs" Inherits="Mentora.Student.SubmitQuiz" %>
<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Import Namespace="System.Collections.Generic" %>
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
    int scoreObtained = 0;
    int totalScore = 0;

    try
    {
        int quizId = Convert.ToInt32(Request.Form["quizId"]);
        int studentId = Convert.ToInt32(Session["LinkedID"]);

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            con.Open();

            // Loop through all the form items to find the student's answers
            foreach (string key in Request.Form.Keys)
            {
                if (key.StartsWith("question_"))
                {
                    int questionId = Convert.ToInt32(key.Split('_')[1]);
                    int selectedOptionId = Convert.ToInt32(Request.Form[key]);

                    // Check if the selected option is correct and get the points for this question
                    string query = @"SELECT o.IsCorrect, q.Points 
                                     FROM QuizOptions o 
                                     JOIN QuizQuestions q ON o.QuestionID = q.QuestionID 
                                     WHERE o.OptionID = @OptionID AND o.QuestionID = @QuestionID";
                    
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@OptionID", selectedOptionId);
                        cmd.Parameters.AddWithValue("@QuestionID", questionId);

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                bool isCorrect = Convert.ToBoolean(reader["IsCorrect"]);
                                int points = Convert.ToInt32(reader["Points"]);
                                
                                totalScore += points; // Add to the total possible score
                                if (isCorrect)
                                {
                                    scoreObtained += points; // Add to the student's score if correct
                                }
                            }
                        }
                    }
                }
            }

            // Save the final result to the QuizResults table
            string insertResultQuery = @"INSERT INTO QuizResults (QuizID, StudentID, ScoreObtained, TotalScore) 
                                         VALUES (@QuizID, @StudentID, @ScoreObtained, @TotalScore)";
            using (SqlCommand insertCmd = new SqlCommand(insertResultQuery, con))
            {
                insertCmd.Parameters.AddWithValue("@QuizID", quizId);
                insertCmd.Parameters.AddWithValue("@StudentID", studentId);
                insertCmd.Parameters.AddWithValue("@ScoreObtained", scoreObtained);
                insertCmd.Parameters.AddWithValue("@TotalScore", totalScore);
                insertCmd.ExecuteNonQuery();
            }
            
            statusMessage = "Quiz Submitted Successfully!";
        }
    }
    catch (Exception ex)
    {
        statusMessage = "An error occurred while submitting your quiz: " + ex.Message;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Quiz Results</title>
    <style>
        body { font-family: sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; background-color: #f1f5f9; text-align: center; }
        .result-box { padding: 40px; border-radius: 12px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); background-color: white; width: 400px; }
        .result-box h1 { font-size: 24px; color: #1e293b; }
        .result-box .score { font-size: 48px; font-weight: bold; color: #8b5cf6; margin: 20px 0; }
        .result-box .score-text { font-size: 18px; color: #475569; }
        .result-box a { display: inline-block; margin-top: 30px; margin-right: 10px; padding: 10px 20px; background-color: #8b5cf6; color: white; text-decoration: none; border-radius: 6px; font-weight: 600; }
    </style>
</head>
<body>
    <div class="result-box">
        <h1><%= statusMessage %></h1>
        <p class="score-text">Your Score:</p>
        <p class="score"><%= scoreObtained %> / <%= totalScore %></p>
        <a href="MyQuizzes.aspx">Back to Quizzes</a>
        <a href="StudentDashboard.aspx">Back to Dashboard</a>
    </div>
</body>
</html>

