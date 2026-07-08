<%@ Page Language="C#" %>
<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="System.Web" %>
<%@ Import Namespace="System.Web.Script.Serialization" %>
<%@ Import Namespace="System.Net.Mail" %>
<%@ Import Namespace="System.Net" %>

<%
    string connectionString = "Data Source=SAHIL\\SQLEXPRESS01; Initial Catalog=MentoraDB; Trusted_Connection=true;";
    string action = Request.Form["action"]; 
    string email = Request.Form["email"];

    using (SqlConnection con = new SqlConnection(connectionString))
    {
        try
        {
            con.Open();

            // This action runs when the user clicks "Verify"
            if (action == "send_otp")
            {
                string fullName = Request.Form["fullname"];
                string password = Request.Form["password"];
                string role = Request.Form["role"];
                string mobile = Request.Form["mobile"];

                if (string.IsNullOrEmpty(fullName) || string.IsNullOrEmpty(password) || string.IsNullOrEmpty(role) || string.IsNullOrEmpty(mobile))
                {
                    throw new Exception("Full Name, Password, Role, and Mobile are required.");
                }

                // 1. Check if user is already fully verified and registered.
                var verifiedUserCmd = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Email=@Email AND IsEmailVerified = 1", con);
                verifiedUserCmd.Parameters.AddWithValue("@Email", email);
                if ((int)verifiedUserCmd.ExecuteScalar() > 0)
                {
                    throw new Exception("This email is already registered and verified.");
                }

                // 2. Clean up any previous incomplete registrations for this email for a fresh start.
                new SqlCommand("DELETE FROM Users WHERE Email = @Email", con) { Parameters = { new SqlParameter("@Email", email) } }.ExecuteNonQuery();
                new SqlCommand("DELETE FROM Students WHERE Email = @Email", con) { Parameters = { new SqlParameter("@Email", email) } }.ExecuteNonQuery();
                new SqlCommand("DELETE FROM Instructors WHERE Email = @Email", con) { Parameters = { new SqlParameter("@Email", email) } }.ExecuteNonQuery();

                // 3. Create the Student or Instructor record FIRST to get a valid Linked_ID.
                int linkedId = 0;
                if (role == "Student")
                {
                    var createStudentCmd = new SqlCommand("INSERT INTO Students (FullName, Email, Password, Mobile) OUTPUT INSERTED.StudentID VALUES (@FullName, @Email, @Password, @Mobile)", con);
                    createStudentCmd.Parameters.AddWithValue("@FullName", fullName);
                    createStudentCmd.Parameters.AddWithValue("@Email", email);
                    createStudentCmd.Parameters.AddWithValue("@Password", password); // IMPORTANT: Hash this in a real app
                    createStudentCmd.Parameters.AddWithValue("@Mobile", mobile);
                    linkedId = (int)createStudentCmd.ExecuteScalar();
                }
                else if (role == "Instructor")
                {
                    string qualification = Request.Form["qualification"];
                    string experience = Request.Form["experience"];
                    var createInstructorCmd = new SqlCommand("INSERT INTO Instructors (FullName, Email, Password, Mobile, Qualification, ExperienceYears) OUTPUT INSERTED.InstructorID VALUES (@FullName, @Email, @Password, @Mobile, @Qualification, @ExperienceYears)", con);
                    createInstructorCmd.Parameters.AddWithValue("@FullName", fullName);
                    createInstructorCmd.Parameters.AddWithValue("@Email", email);
                    createInstructorCmd.Parameters.AddWithValue("@Password", password); // Hash this
                    createInstructorCmd.Parameters.AddWithValue("@Mobile", mobile);
                    createInstructorCmd.Parameters.AddWithValue("@Qualification", qualification);
                    createInstructorCmd.Parameters.AddWithValue("@ExperienceYears", string.IsNullOrEmpty(experience) ? 0 : Convert.ToInt32(experience));
                    linkedId = (int)createInstructorCmd.ExecuteScalar();
                }

                if (linkedId == 0)
                {
                    throw new Exception("Could not create a student/instructor profile.");
                }

                // 4. Now, create the main Users record with all required data.
                string otp = new Random().Next(100000, 999999).ToString();
                var insertUserCmd = new SqlCommand("INSERT INTO Users (Email, FullName, Password, Role, Linked_ID, OTPCode, OTPExpiry, IsEmailVerified) VALUES (@Email, @FullName, @Password, @Role, @LinkedID, @OTPCode, @OTPExpiry, 0);", con);
                insertUserCmd.Parameters.AddWithValue("@Email", email);
                insertUserCmd.Parameters.AddWithValue("@FullName", fullName);
                insertUserCmd.Parameters.AddWithValue("@Password", password);
                insertUserCmd.Parameters.AddWithValue("@Role", role);
                insertUserCmd.Parameters.AddWithValue("@LinkedID", linkedId);
                insertUserCmd.Parameters.AddWithValue("@OTPCode", otp);
                insertUserCmd.Parameters.AddWithValue("@OTPExpiry", DateTime.Now.AddMinutes(10));
                insertUserCmd.ExecuteNonQuery();
                
                // FIXED: Added the email sending logic back in
                SmtpClient smtpClient = new SmtpClient("smtp.gmail.com")
                {
                    Port = 587,
                    Credentials = new NetworkCredential("shaikhmehtab2779@gmail.com", "tktzwgmmqktneadx"),
                    EnableSsl = true,
                };
                MailMessage mail = new MailMessage
                {
                    From = new MailAddress("shaikhmehtab2779@gmail.com"),
                    Subject = "Your Mentora Verification Code",
                    Body = $"<h1>Welcome to Mentora!</h1><p>Your OTP is: <strong>{otp}</strong></p><p>Valid for 10 minutes.</p>",
                    IsBodyHtml = true
                };
                mail.To.Add(email);
                smtpClient.Send(mail);
                
                Response.Clear();
                Response.ContentType = "application/json";
                Response.Write("{\"status\":\"success\", \"message\":\"OTP has been sent to your email.\"}");
                HttpContext.Current.ApplicationInstance.CompleteRequest();
                return;
            }

            // This action runs when the user submits their OTP
            if (action == "verify_otp")
            {
                string otp = Request.Form["otp"];
                var verifyCmd = new SqlCommand("SELECT OTPExpiry FROM Users WHERE Email=@Email AND OTPCode=@OTPCode", con);
                verifyCmd.Parameters.AddWithValue("@Email", email);
                verifyCmd.Parameters.AddWithValue("@OTPCode", otp);
                object expiryObj = verifyCmd.ExecuteScalar();

                Response.Clear();
                Response.ContentType = "application/json";
                if (expiryObj != null && (DateTime)expiryObj > DateTime.Now)
                {
                    var updateVerifiedCmd = new SqlCommand("UPDATE Users SET IsEmailVerified = 1, OTPCode = NULL, OTPExpiry = NULL WHERE Email=@Email", con);
                    updateVerifiedCmd.Parameters.AddWithValue("@Email", email);
                    updateVerifiedCmd.ExecuteNonQuery();
                    Response.Write("{\"status\":\"success\", \"message\":\"Email verified successfully!\"}");
                }
                else
                {
                    Response.Write("{\"status\":\"error\", \"message\":\"Invalid or expired OTP.\"}");
                }
                HttpContext.Current.ApplicationInstance.CompleteRequest();
                return;
            }

            // This action runs for the final "Sign Up" button click
            // Since all data is now collected upfront, this step is simpler.
            if (string.IsNullOrEmpty(action))
            {
                // The main purpose of this step is just to confirm completion.
                // All essential data has already been saved.
                Response.Write("<script>alert('Registration successful!'); window.location='Login.aspx';</script>");
            }
        }
        catch (Exception ex)
        {
            Response.Clear();
            Response.ContentType = "application/json";
            string errorMessage = new JavaScriptSerializer().Serialize(ex.Message);
            Response.Write("{\"status\":\"error\", \"message\":" + errorMessage + "}");
            HttpContext.Current.ApplicationInstance.CompleteRequest();
        }
    }
%>

