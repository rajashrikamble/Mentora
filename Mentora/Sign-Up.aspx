<%@ Page Language="C#" AutoEventWireup="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Mentora Signup</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

<style>
    body {
        min-height: 100vh; display: flex; align-items: center; justify-content: center; font-family: 'Segoe UI', sans-serif;
        background-image: url('https://images.unsplash.com/photo-1522202176988-66273c2fd55f?q=80&w=2071&auto=format&fit=crop');
        background-size: cover; background-position: center; margin: 0; padding: 18px;
    }
    .signup-card {
        backdrop-filter: blur(10px); border-radius: 15px; padding: 30px; box-shadow: 0 10px 30px rgba(0,0,0,0.3);
        width: 100%; max-width: 480px; color: black; background-color: rgba(255, 255, 255, 0.85);
        opacity: 0.95; max-height: 90vh; display: flex; flex-direction: column; box-sizing: border-box; overflow: hidden;
    }
    .form-section { overflow-y: auto; flex: 1; padding-right: 8px; }
    .signup-card h3 { text-align: center; margin-bottom: 20px; font-weight: bold; font-size: 1.25rem; }
    .btn-submit {
        background-color: #8B5CF6; border: none; font-weight: 600; padding: 10px; border-radius: 8px;
        width: 100%; color: white; margin-top: 15px; cursor: pointer; transition: background-color 0.3s;
    }
    .btn-submit:hover { background-color: #7c3aed; }
    .btn-submit:disabled { background-color: #a78bfa; cursor: not-allowed; }
    .already-registered { text-align: center; font-size: 14px; color: black; margin-top: 15px; }
    .form-section::-webkit-scrollbar { display: none; }
    .form-section { scrollbar-width: none; }
</style>
</head>
<body>
<form id="signupForm" class="signup-card" method="post" action="./SaveSign-Up.aspx">
    <h3><i class="fa-solid fa-graduation-cap"></i> Mentora - Register Yourself</h3>
    <div id="messageBox" class="alert" role="alert" style="display:none;"></div>
    <div class="form-section">
        <label for="role" class="form-label">Register as</label>
        <select id="role" name="role" class="form-select mb-3" onchange="toggleRoleFields(this)">
            <option value="Student" selected>Student</option>
            <option value="Instructor">Instructor</option>
        </select>
        <label for="fullname" class="form-label">Full Name</label>
        <input type="text" id="fullname" name="fullname" class="form-control mb-3" placeholder="Enter your full name" required>
        <label for="email" class="form-label">Email</label>
        <div class="input-group mb-3">
            <input type="email" id="email" name="email" placeholder="you@example.com" required class="form-control">
            <button id="verifyBtn" type="button" class="btn btn-outline-primary" onclick="sendOtp()">
                <span id="verifySpinner" class="spinner-border spinner-border-sm" style="display:none;"></span> Verify
            </button>
        </div>
        <div id="otpSection" class="mb-3" style="display:none;">
            <label for="otp" class="form-label">Enter OTP</label>
            <div class="input-group">
                <input type="text" id="otp" name="otp" placeholder="Enter OTP" maxlength="6" class="form-control">
                <button type="button" id="submitOtpBtn" class="btn btn-success" onclick="verifyOtp()">
                    <span id="otpSpinner" class="spinner-border spinner-border-sm" style="display:none;"></span> Submit OTP
                </button>
            </div>
        </div>
        <label for="mobile" class="form-label">Mobile Number</label>
        <input type="tel" id="mobile" name="mobile" class="form-control mb-3" placeholder="10-digit mobile number" maxlength="10" required>
        <div id="instructorFields" style="display:none;">
            <label for="qualification" class="form-label">Qualification</label>
            <input type="text" id="qualification" name="qualification" class="form-control mb-3" placeholder="Enter your qualification">
            <label for="experience" class="form-label">Experience (Years)</label>
            <input type="number" id="experience" name="experience" class="form-control mb-3" placeholder="Enter your experience">
        </div>
        <label for="password" class="form-label">Password</label>
        <input type="password" id="password" name="password" class="form-control mb-3" placeholder="Enter password" required>
        <label for="confirmPassword" class="form-label">Confirm Password</label>
        <input type="password" id="confirmPassword" name="confirmPassword" class="form-control mb-3" placeholder="Re-enter password" required>
    </div>
    <button type="submit" id="submitBtn" class="btn-submit" disabled>Sign Up</button>
    <div class="already-registered">
        <b>Already have an account?</b> <a href="Login.aspx" style="color:black; text-decoration:none;"><b>Login</b></a>
    </div>
</form>

<script>
    // All the const declarations
    const signupForm = document.getElementById('signupForm'), messageBox = document.getElementById('messageBox'), emailInput = document.getElementById('email'), fullNameInput = document.getElementById('fullname'), otpInput = document.getElementById('otp'), verifyBtn = document.getElementById('verifyBtn'), submitOtpBtn = document.getElementById('submitOtpBtn'), submitBtn = document.getElementById('submitBtn'), verifySpinner = document.getElementById('verifySpinner'), otpSpinner = document.getElementById('otpSpinner'), passwordInput = document.getElementById('password'), confirmPasswordInput = document.getElementById('confirmPassword'), roleInput = document.getElementById('role'), mobileInput = document.getElementById('mobile');

    function toggleRoleFields(select) { document.getElementById("instructorFields").style.display = select.value === "Instructor" ? "block" : "none"; }
    function showMessage(type, text) { messageBox.style.display = 'block'; messageBox.className = `alert alert-${type}`; messageBox.textContent = text; }

    async function sendOtp() {
        if (!emailInput.value || !fullNameInput.value || !passwordInput.value || !mobileInput.value) {
            showMessage('danger', 'Please fill all required fields before verifying.'); return;
        }
        if (passwordInput.value !== confirmPasswordInput.value) {
            showMessage('danger', 'Passwords do not match.'); return;
        }
        verifySpinner.style.display = 'inline-block'; verifyBtn.disabled = true;
        const formData = new FormData();
        formData.append('action', 'send_otp');
        formData.append('email', emailInput.value);
        formData.append('fullname', fullNameInput.value);
        formData.append('password', passwordInput.value);
        formData.append('role', roleInput.value);
        formData.append('mobile', mobileInput.value);
        if (roleInput.value === 'Instructor') {
            const qualificationInput = document.getElementById('qualification'), experienceInput = document.getElementById('experience');
            if (!qualificationInput.value) {
                showMessage('danger', 'Qualification is required for instructors.'); verifySpinner.style.display = 'none'; verifyBtn.disabled = false; return;
            }
            formData.append('qualification', qualificationInput.value);
            formData.append('experience', experienceInput.value);
        }
        try {
            const response = await fetch(signupForm.action, { method: 'POST', body: formData });
            if (!response.ok) throw new Error(`Server error: ${response.status}`);
            const result = await response.json();
            if (result.status === 'success') {
                showMessage('success', result.message);
                document.getElementById('otpSection').style.display = 'block';
            } else { showMessage('danger', result.message); }
        } catch (error) {
            showMessage('danger', 'Error sending OTP: ' + error.message);
        } finally { verifySpinner.style.display = 'none'; verifyBtn.disabled = false; }
    }

    async function verifyOtp() {
        if (!otpInput.value) { showMessage('danger', 'Please enter OTP.'); return; }
        otpSpinner.style.display = 'inline-block'; submitOtpBtn.disabled = true;
        const formData = new FormData();
        formData.append('action', 'verify_otp');
        formData.append('email', emailInput.value);
        formData.append('otp', otpInput.value);
        try {
            const response = await fetch(signupForm.action, { method: 'POST', body: formData });
            if (!response.ok) throw new Error(`Server error: ${response.status}`);
            const result = await response.json();
            if (result.status === 'success') {
                showMessage('success', result.message);
                document.querySelectorAll('input, select').forEach(el => { el.readOnly = true; el.disabled = true; });
                submitBtn.disabled = false; verifyBtn.disabled = true; submitOtpBtn.disabled = true;
            } else { showMessage('danger', result.message); }
        } catch (error) {
            showMessage('danger', 'Error verifying OTP: ' + error.message);
        } finally { otpSpinner.style.display = 'none'; submitOtpBtn.disabled = false; }
    }
</script>
</body>
</html>

