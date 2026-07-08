<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Quizzes.aspx.cs" Inherits="Mentora.Quizzes" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Quizzes</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />

  <style>
    body { background-color: #f9f9fb; font-family: 'Segoe UI', sans-serif; display: flex; justify-content: center; align-items: flex-start; min-height: 100vh; padding: 30px 0; }
    .course-container { width: 50%; max-width: 600px; }
    .card { border: none; border-radius: 20px; box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.08); }
    .card-header { border-radius: 20px 20px 0 0; background: linear-gradient(90deg, #6a11cb, #2575fc); color: white; padding: 15px; }
    .card-header h4 { margin: 0; font-size: 1.1rem; font-weight: 600; display: flex; align-items: center; gap: 8px; }
    .form-control { border-radius: 6px; padding: 10px; font-size: 0.9rem; }
    .btn-submit { background: linear-gradient(90deg, #6a11cb, #2575fc); border: none; padding: 10px; border-radius: 6px; width: 100%; color: #fff; font-size: 0.95rem; }
  </style>
</head>
<body>

<div class="container course-container">
  <div class="card">
    <div class="card-header">
      <h4><i class="fa-solid fa-circle-question"></i> Create Quiz</h4>
    </div>
    <div class="card-body">
      <form id="quizForm">
        
        <!-- Quiz Title -->
        <div class="mb-3">
          <label class="form-label">Quiz Title</label>
          <input type="text" class="form-control" id="quizTitle" placeholder="Enter Quiz Title" required>
        </div>

        <!-- ✅ New Field: Google Form Link -->
        <div class="mb-3">
          <label class="form-label">Google Form Link</label>
          <input type="url" class="form-control" id="googleFormLink" placeholder="Enter Google Form Link">
        </div>

        <!-- Total Marks -->
        <div class="mb-3">
          <label class="form-label">Total Marks</label>
          <input type="number" class="form-control" id="marks" placeholder="Enter Total Marks" required>
        </div>

        <!-- Instructions -->
        <div class="mb-3">
          <label class="form-label">Instructions</label>
          <textarea class="form-control" id="instructions" rows="2"></textarea>
        </div>

        <button type="submit" class="btn-submit">Save Quiz</button>
      </form>
    </div>
  </div>
</div>

<script>
    document.getElementById("quizForm").addEventListener("submit", function (e) {
        e.preventDefault();
        alert("📝 Quiz Created Successfully!");
    });
</script>

</body>
</html>


</body>
</html>
