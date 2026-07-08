<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Create_Courses.aspx.cs" Inherits="Mentora.Create_Courses" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>

    <style>
        .container{
            width:100px;
        }
        .card-body{
            
        }



    </style>
</head>
<body>
  

    <!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Create Course</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-4">
  <div class="card shadow">
    <div class="card-header bg-primary text-white">
      <h4>Create New Course</h4>
    </div>
    <div class="card-body">
      <form id="courseForm">
        <div class="mb-3">
          <label class="form-label">Course Title</label>
          <input type="text" class="form-control" id="title" required>
        </div>
        <div class="mb-3">
          <label class="form-label">Description</label>
          <textarea class="form-control" id="desc" rows="3"></textarea>
        </div>
        <div class="mb-3">
          <label class="form-label">Syllabus</label>
          <textarea class="form-control" id="syllabus" rows="3"></textarea>
        </div>
        <div class="mb-3">
          <label class="form-label">Prerequisites</label>
          <input type="text" class="form-control" id="prereq">
        </div>
        <div class="mb-3">
          <label class="form-label">Category</label>
          <input type="text" class="form-control" id="category">
        </div>
        <div class="mb-3">
          <label class="form-label">Upload Resources (PDF, Video, Slide)</label>
          <input type="file" class="form-control" multiple>
        </div>
        <button type="submit" class="btn btn-success">Save Course</button>
      </form>
    </div>
  </div>
</div>

<script>
  document.getElementById("courseForm").addEventListener("submit", function(e) {
    e.preventDefault();
    alert("✅ Course Created Successfully!");
  });
</script>

</body>
</html>


</body>
</html>
