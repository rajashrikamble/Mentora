<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="Mentora.Student.Payment" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<%
    // --- PAGE PROTECTION ---
    if (Session["UserID"] == null || Session["Role"] == null || Session["Role"].ToString() != "Student")
    {
        Response.Redirect("../Login.aspx");
    }

    string courseId = Request.QueryString["CourseID"];
    string courseTitle = "";
    decimal coursePrice = 0;

    if (string.IsNullOrEmpty(courseId))
    {
        Response.Redirect("BrowseCourses.aspx");
    }

    // Fetch course details to display on the page
    string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";
    using (SqlConnection con = new SqlConnection(connectionString))
    {
        string query = "SELECT Title, Price FROM Courses WHERE CourseID = @CourseID";
        using (SqlCommand cmd = new SqlCommand(query, con))
        {
            cmd.Parameters.AddWithValue("@CourseID", courseId);
            con.Open();
            using (SqlDataReader reader = cmd.ExecuteReader())
            {
                if (reader.Read())
                {
                    courseTitle = reader["Title"].ToString();
                    coursePrice = Convert.ToDecimal(reader["Price"]);
                }
                else
                {
                    // If course doesn't exist, go back to browsing
                    Response.Redirect("BrowseCourses.aspx");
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
    <title>Complete Payment - Mentora</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        body { margin: 0; background-color: #f1f5f9; font-family: sans-serif; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .payment-container { width: 100%; max-width: 480px; background-color: white; border-radius: 12px; box-shadow: 0 10px 20px rgba(0,0,0,0.1); padding: 40px; box-sizing: border-box; }
        .payment-header { text-align: center; margin-bottom: 24px; }
        .payment-header h1 { font-size: 24px; font-weight: bold; color: #1e293b; }
        
        .order-summary { background-color: #f8fafc; padding: 20px; border-radius: 8px; margin-bottom: 32px; }
        .order-summary .item { display: flex; justify-content: space-between; align-items: center; }
        .order-summary .item p { margin: 0; font-weight: 600; }
        .order-summary .total { border-top: 1px solid #e5e7eb; margin-top: 16px; padding-top: 16px; font-size: 20px; font-weight: bold; }
        
        .form-group { margin-bottom: 20px; }
        .form-label { display: block; font-weight: 600; color: #475569; margin-bottom: 8px; }
        .form-input { width: 100%; padding: 12px; border: 1px solid #d1d5db; border-radius: 6px; box-sizing: border-box; font-size: 16px; }
        .form-row { display: flex; gap: 20px; }
        .form-row .form-group { flex: 1; }
        
        .pay-btn { width: 100%; background-color: #8b5cf6; color: white; padding: 14px; border: none; border-radius: 8px; font-size: 16px; font-weight: 600; cursor: pointer; }
        .pay-btn:hover { background-color: #7c3aed; }
        .back-link { display: block; text-align: center; margin-top: 20px; color: #64748b; text-decoration: none; }
    </style>
</head>
<body>
    <div class="payment-container">
        <div class="payment-header">
            <h1>Complete Your Enrollment</h1>
        </div>

        <div class="order-summary">
            <div class="item">
                <p>Course:</p>
                <p><%= courseTitle %></p>
            </div>
            <div class="item total">
                <p>Total:</p>
                <p>$<%= string.Format("{0:F2}", coursePrice) %></p>
            </div>
        </div>

        <form method="post" action="ProcessPayment.aspx">
            <!-- Hidden fields to pass important data to the next page -->
            <input type="hidden" name="courseId" value="<%= courseId %>" />
            <input type="hidden" name="amount" value="<%= coursePrice %>" />

            <div class="form-group">
                <label for="cardNumber" class="form-label">Card Number</label>
                <input type="text" id="cardNumber" class="form-input" placeholder="0000 0000 0000 0000" required>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="expiry" class="form-label">Expiry Date</label>
                    <input type="text" id="expiry" class="form-input" placeholder="MM / YY" required>
                </div>
                <div class="form-group">
                    <label for="cvv" class="form-label">CVV</label>
                    <input type="text" id="cvv" class="form-input" placeholder="123" required>
                </div>
            </div>

            <button type="submit" class="pay-btn">
                <i class="fas fa-lock" style="margin-right: 8px;"></i> Pay $<%= string.Format("{0:F2}", coursePrice) %>
            </button>
        </form>
        <a href="BrowseCourses.aspx" class="back-link">Cancel</a>
    </div>
</body>
</html>

