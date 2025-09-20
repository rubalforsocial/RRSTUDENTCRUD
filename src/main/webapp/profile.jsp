<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>My Profile - Student Management System</title>
<style>
body {
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 20px;
    background-color: #f5f5f5;
}

.container {
    max-width: 600px;
    margin: 0 auto;
    background-color: white;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}

.header {
    background-color: #007bff;
    color: white;
    padding: 25px;
    text-align: center;
    border-radius: 8px;
    margin-bottom: 30px;
}

.profile-info {
    background-color: #f8f9fa;
    padding: 20px;
    border-radius: 8px;
    margin-bottom: 20px;
}

.info-row {
    display: flex;
    justify-content: space-between;
    padding: 10px 0;
    border-bottom: 1px solid #ddd;
}

.info-row:last-child {
    border-bottom: none;
}

.label {
    font-weight: bold;
    color: #333;
}

.value {
    color: #666;
}

.btn {
    display: inline-block;
    padding: 12px 20px;
    text-decoration: none;
    text-align: center;
    border-radius: 6px;
    font-weight: bold;
    font-size: 16px;
    margin: 5px;
}

.btn-primary {
    background-color: #007bff;
    color: white;
}

.btn-primary:hover {
    background-color: #0056b3;
}

.btn-secondary {
    background-color: #6c757d;
    color: white;
}

.btn-secondary:hover {
    background-color: #545b62;
}

.button-section {
    text-align: center;
    margin-top: 30px;
}
</style>
</head>
<body>

<div class="container">
    <!-- Header -->
    <div class="header">
        <h1>👤 My Profile</h1>
        <p>Your account information</p>
    </div>

    <!-- Profile Information -->
    <div class="profile-info">
        <h3>Profile Details</h3>
        
        <div class="info-row">
            <span class="label">Username:</span>
            <span class="value"><%= request.getAttribute("username") %></span>
        </div>
        
       <!-- <div class="info-row">
            <span class="label">First Name:</span>
            <span class="value"><%= request.getAttribute("firstName") %></span>
        </div>
        
        <div class="info-row">
            <span class="label">Last Name:</span>
            <span class="value"><%= request.getAttribute("lastName") %></span>
        </div>
        
        <div class="info-row">
            <span class="label">Email:</span>
            <span class="value"><%= request.getAttribute("email") %></span>
        </div>
        
        <div class="info-row">
            <span class="label">Role:</span>
            <span class="value"><%= request.getAttribute("role") != null ? request.getAttribute("role") : "User" %></span>
        </div>
        
        <div class="info-row">
            <span class="label">Join Date:</span>
            <span class="value"><%= request.getAttribute("joinDate") %></span>
        </div>
    </div>

    <!-- Success Message (if any) -->
    <% 
    String message = request.getParameter("message");
    if (message != null) { 
    %>
        <div style="background-color: #d4edda; color: #155724; padding: 15px; border-radius: 5px; margin-bottom: 20px;">
            ✅ Profile accessed successfully!
        </div>
    <% } %>

    <!-- Action Buttons -->
    <div class="button-section">
        <a href="editProfile.jsp" class="btn btn-primary">✏️ Edit Profile</a>
        <a href="changePassword.jsp" class="btn btn-primary">🔐 Change Password</a>
        <a href="home.jsp" class="btn btn-secondary">🏠 Back to Home</a>
    </div>
</div>

</body>
</html>