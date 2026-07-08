<%@ Page Language="C#" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<%
    // --- PAGE PROTECTION ---
    if (Session["UserID"] == null || Session["Role"] == null || Session["Role"].ToString() != "Instructor")
    {
        Response.Redirect("Login.aspx");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Quiz - Mentora</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        /* --- Simple CSS for the Create Quiz Page --- */
        body { margin: 0; background-color: #f1f5f9; font-family: sans-serif; color: #334155; overflow-x: hidden; }
        a { text-decoration: none; color: inherit; }
        .dashboard-layout { display: flex; min-height: 100vh; }
        .sidebar { width: 256px; background-color: #ffffff; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); flex-shrink: 0; position: relative; }
        .main-content { flex-grow: 1; padding: 32px; overflow-y: auto; }
        /* Sidebar Styles */
        .sidebar-header { padding: 24px; display: flex; align-items: center; }
        .sidebar-header .fa-graduation-cap { font-size: 30px; color: #8b5cf6; margin-right: 12px; }
        .sidebar-header .brand-name { font-size: 24px; font-weight: bold; color: #1e293b; }
        .sidebar-nav { margin-top: 24px; }
        .sidebar-nav a { display: flex; align-items: center; padding: 12px 24px; color: #475569; }
        .sidebar-nav a:hover { background-color: #f8fafc; }
        .sidebar-nav a.active { background-color: #ede9fe; color: #8b5cf6; font-weight: 600; border-right: 4px solid #8b5cf6; }
        .sidebar-nav i { width: 24px; text-align: center; margin-right: 16px; }
        .sidebar-footer { position: absolute; bottom: 0; width: 100%; padding: 24px; box-sizing: border-box; }
        .sidebar-footer a { display: flex; align-items: center; color: #475569; gap: 16px; }
        .sidebar-footer a:hover { color: #8b5cf6; }

        /* Form & Question Styling */
        .form-container { background-color: #ffffff; padding: 32px; border-radius: 12px; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); }
        .form-header h1 { font-size: 24px; font-weight: bold; margin: 0 0 24px 0; }
        .form-group { margin-bottom: 24px; }
        .form-label { display: block; font-weight: 600; color: #475569; margin-bottom: 8px; }
        .form-input, .form-textarea, .form-select { width: 100%; padding: 12px; border: 1px solid #d1d5db; border-radius: 6px; box-sizing: border-box; font-size: 16px; }
        .form-row { display: flex; gap: 24px; flex-wrap: wrap; }
        .form-row .form-group { flex: 1; min-width: 200px; }
        .question-block { border: 1px solid #e5e7eb; border-radius: 8px; padding: 24px; margin-bottom: 24px; position: relative; }
        .question-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px; }
        .question-title { font-size: 18px; font-weight: bold; }
        .remove-question-btn { background: none; border: none; color: #ef4444; cursor: pointer; font-size: 18px; }
        .options-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
        .option-group { display: flex; align-items: center; }
        .option-group input[type="radio"] { margin-right: 12px; width: 18px; height: 18px; }
        #add-question-btn { background-color: #f3f4f6; color: #4b5563; padding: 10px 20px; border: 1px dashed #d1d5db; border-radius: 6px; font-weight: 600; cursor: pointer; width: 100%; }
        .quiz-summary { margin-top: 24px; text-align: right; font-size: 18px; font-weight: bold; }
        .form-actions { margin-top: 32px; text-align: right; }
        .submit-btn { background-color: #8b5cf6; color: white; padding: 12px 24px; border: none; border-radius: 6px; font-size: 16px; font-weight: 600; cursor: pointer; }

        @media (max-width: 768px) {
            .options-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" method="post" action="SaveQuiz.aspx">
        <div class="dashboard-layout">
            <!-- Sidebar Navigation -->
            <aside class="sidebar" id="sidebar">
                <div class="sidebar-header"><i class="fas fa-graduation-cap"></i><span class="brand-name">My LMS</span></div>
                <nav class="sidebar-nav">
                    <a href="./InstructorDashboard.aspx"><i class="fas fa-tachometer-alt"></i><span>Dashboard</span></a>
                    <a href="./CreateCourse.aspx"><i class="fas fa-plus-circle"></i><span>Create Course</span></a>
                    <a href="./MyCourses.aspx"><i class="fas fa-book-open"></i><span>My Courses</span></a>
                    <a href="./CreateAssignment.aspx"><i class="fas fa-tasks"></i><span>Assignments</span></a>
                    <a href="./CreateQuiz.aspx" class="active"><i class="fas fa-question-circle"></i><span>Quizzes</span></a>
                    <a href="#"><i class="fas fa-chart-line"></i><span>Student Analytics</span></a>
                </nav>
                <!-- UPDATED: Added the sidebar footer with the logout button -->
                <div class="sidebar-footer">
                    <a href="Logout.aspx">
                        <i class="fas fa-sign-out-alt"></i>
                        <span>Logout</span>
                    </a>
                </div>
            </aside>

            <!-- Main Content Area -->
            <main class="main-content">
                <div class="form-container">
                    <div class="form-header"><h1>Create New Quiz</h1></div>
                    
                    <div class="form-group"><label for="quizTitle" class="form-label">Quiz Title</label><input type="text" id="quizTitle" name="quizTitle" class="form-input" placeholder="e.g., Fundamentals of C# - Quiz 1" required></div>
                    <div class="form-group"><label for="instructions" class="form-label">Instructions</label><textarea id="instructions" name="instructions" class="form-textarea" placeholder="Provide instructions for the quiz..."></textarea></div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="course" class="form-label">Assign to Course</label>
                            <select id="course" name="course" class="form-select" required>
                                <option value="">Select a course...</option>
                                <% 
                                    string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";
                                    using (SqlConnection con = new SqlConnection(connectionString))
                                    {
                                        string query = "SELECT CourseID, Title FROM Courses WHERE InstructorID = @InstructorID";
                                        using (SqlCommand cmd = new SqlCommand(query, con))
                                        {
                                            cmd.Parameters.AddWithValue("@InstructorID", Session["UserID"]);
                                            con.Open();
                                            using (SqlDataReader reader = cmd.ExecuteReader())
                                            {
                                                while(reader.Read())
                                                {
                                                    Response.Write($"<option value='{reader["CourseID"]}'>{reader["Title"]}</option>");
                                                }
                                            }
                                        }
                                    }
                                %>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="timeLimit" class="form-label">Time Limit (Minutes)</label>
                            <input type="number" id="timeLimit" name="timeLimit" class="form-input" placeholder="e.g., 60">
                        </div>
                    </div>
                    
                    <hr style="border-top: 1px solid #e5e7eb; margin: 32px 0;">
                    
                    <div id="questions-container">
                        <!-- Dynamic questions will be added here -->
                    </div>

                    <button type="button" id="add-question-btn"><i class="fas fa-plus" style="margin-right: 8px;"></i> Add Another Question</button>
                    
                    <div class="quiz-summary">Total Points: <span id="total-points">0</span></div>

                    <div class="form-actions">
                        <button type="submit" class="submit-btn">Create Quiz</button>
                    </div>
                </div>
            </main>
        </div>
    </form>
    
    <script>
        const questionsContainer = document.getElementById('questions-container');
        const addQuestionBtn = document.getElementById('add-question-btn');
        const totalPointsSpan = document.getElementById('total-points');
        let questionCounter = 0;

        function updateTotalPoints() {
            let total = 0;
            const pointInputs = questionsContainer.querySelectorAll('.question-points');
            pointInputs.forEach(input => {
                const value = parseInt(input.value, 10);
                if (!isNaN(value)) {
                    total += value;
                }
            });
            totalPointsSpan.textContent = total;
        }

        function createQuestionBlock() {
            questionCounter++;
            const questionId = `q${questionCounter}`;

            const block = document.createElement('div');
            block.className = 'question-block';
            block.id = `question-block-${questionId}`;

            block.innerHTML = `
                <div class="question-header">
                    <h3 class="question-title">Question ${questionCounter}</h3>
                    <button type="button" class="remove-question-btn" onclick="removeQuestion('${questionId}')" title="Remove Question">&times;</button>
                </div>
                <div class="form-group">
                    <label class="form-label">Question Text</label>
                    <input type="text" name="questionText_${questionCounter}" class="form-input" placeholder="Enter the question" required>
                </div>
                <div class="form-group">
                    <label class="form-label">Options (Select the correct answer)</label>
                    <div class="options-grid">
                        ${[1, 2, 3, 4].map(i => `
                        <div class="option-group">
                            <input type="radio" name="correctAnswer_${questionCounter}" value="${i}" required>
                            <input type="text" name="option_${questionCounter}_${i}" class="form-input" placeholder="Option ${i}" required>
                        </div>`).join('')}
                    </div>
                </div>
                <div class="form-group">
                    <label class="form-label">Points</label>
                    <input type="number" name="points_${questionCounter}" class="form-input question-points" placeholder="e.g., 10" oninput="updateTotalPoints()" required>
                </div>
            `;
            questionsContainer.appendChild(block);
        }

        function removeQuestion(questionId) {
            const blockToRemove = document.getElementById(`question-block-${questionId}`);
            if (blockToRemove) {
                blockToRemove.remove();
                updateTotalPoints();
            }
        }

        addQuestionBtn.addEventListener('click', createQuestionBlock);
        createQuestionBlock(); // Add the first question on page load
    </script>
</body>
</html>

