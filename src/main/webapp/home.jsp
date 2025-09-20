<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Student Management System - Home</title>
<base href="/RRSTUDENTCRUD/">
<style>
body {
	font-family: Arial, sans-serif;
	margin: 0;
	padding: 20px;
	background-color: #f5f5f5;
}

.container {
	max-width: 800px;
	margin: 0 auto;
	background-color: white;
	padding: 30px;
	border-radius: 10px;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.header {
	background-color: #007bff;
	color: white;
	padding: 25px;
	text-align: center;
	border-radius: 8px;
	margin-bottom: 30px;
}

.header h1 {
	margin: 0;
	font-size: 28px;
}

.header p {
	margin: 10px 0 0 0;
	font-size: 16px;
}

.welcome-box {
	background-color: #e8f4fd;
	border: 1px solid #007bff;
	padding: 20px;
	border-radius: 8px;
	margin-bottom: 30px;
	text-align: center;
}

.menu-section {
	margin: 25px 0;
	padding: 20px;
	border: 2px solid #007bff;
	border-radius: 8px;
}

.menu-title {
	font-size: 20px;
	font-weight: bold;
	color: #007bff;
	text-align: center;
	margin-bottom: 20px;
	border-bottom: 1px solid #007bff;
	padding-bottom: 10px;
}

.button-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
	gap: 15px;
	margin-top: 20px;
}

.btn {
	display: block;
	padding: 15px 20px;
	text-decoration: none;
	text-align: center;
	border-radius: 6px;
	font-weight: bold;
	font-size: 16px;
	transition: all 0.3s ease;
}

.btn-primary {
	background-color: #007bff;
	color: white;
	border: 2px solid #007bff;
}

.btn-primary:hover {
	background-color: #0056b3;
	border-color: #0056b3;
}

.btn-success {
	background-color: #28a745;
	color: white;
	border: 2px solid #28a745;
}

.btn-success:hover {
	background-color: #1e7e34;
	border-color: #1e7e34;
}

.btn-warning {
	background-color: #ffc107;
	color: #212529;
	border: 2px solid #ffc107;
}

.btn-warning:hover {
	background-color: #e0a800;
	border-color: #e0a800;
}

.btn-danger {
	background-color: #dc3545;
	color: white;
	border: 2px solid #dc3545;
}

.btn-danger:hover {
	background-color: #c82333;
	border-color: #c82333;
}

.btn-info {
	background-color: #17a2b8;
	color: white;
	border: 2px solid #17a2b8;
}

.btn-info:hover {
	background-color: #138496;
	border-color: #138496;
}

.stats-table {
	width: 100%;
	border-collapse: collapse;
	margin: 20px 0;
}

.stats-table th {
	background-color: #007bff;
	color: white;
	padding: 12px;
	text-align: center;
	border: 1px solid #ddd;
}

.stats-table td {
	padding: 12px;
	text-align: center;
	border: 1px solid #ddd;
	background-color: #f8f9fa;
	font-weight: bold;
	font-size: 18px;
}

.footer {
	text-align: center;
	margin-top: 30px;
	padding: 20px;
	background-color: #6c757d;
	color: white;
	border-radius: 8px;
}

.icon {
	font-size: 20px;
	margin-right: 8px;
}

@media ( max-width : 600px) {
	.button-grid {
		grid-template-columns: 1fr;
	}
	.container {
		padding: 15px;
		margin: 10px;
	}
	.header h1 {
		font-size: 24px;
	}
}
</style>
</head>
<body>

	<div class="container">
		<!-- Header -->
		<div class="header">
			<h1>🎓 Student Management System</h1>
			<p>Simple CRUD Operations Dashboard</p>
		</div>

		<!-- Welcome Message -->
		<div class="welcome-box">
			<h2>Welcome to Student Management System</h2>
			<p>Manage all student records with easy CRUD operations</p>
			<p>
				<strong>Ready to manage students efficiently!</strong>
			</p>
		</div>


		<!-- CRUD Operations -->
		<div class="menu-section">
			<div class="menu-title">📚 Student CRUD Operations</div>
			<div class="button-grid">
				<a href="addStudent.jsp" class="btn btn-success"> <span
					class="icon">➕</span>Add New Student
				</a> <a href="viewStudents.jsp" class="btn btn-primary"> <span
					class="icon">👥</span>View All Students
				</a> <a href="searchStudent.jsp" class="btn btn-info"> <span
					class="icon">🔍</span>Search Student
				</a> <a href="updateStudent.jsp" class="btn btn-warning"> <span
					class="icon">✏️</span>Update Student
				</a> <a href="deleteStudent.jsp" class="btn btn-danger"> <span
					class="icon">🗑️</span>Delete Student
				</a> <a href="reports.jsp" class="btn btn-info"> <span class="icon">📊</span>Generate
					Reports
				</a>
			</div>
		</div>


		<!-- Account Management -->
		<div class="menu-section">
			<div class="menu-title">⚙️ Account & Settings</div>
			<div class="button-grid">
				<a href="${pageContext.request.contextPath}/profile" class="btn btn-primary"> <span class="icon">👤</span>My
					Profile
				</a> <a href="changePassword.jsp" class="btn btn-warning"> <span
					class="icon">🔐</span>Change Password
				</a> <a href="settings.jsp" class="btn btn-info"> <span class="icon">⚙️</span>Settings
				</a> <a href="logout.jsp" class="btn btn-danger"> <span class="icon">🚪</span>Logout
				</a>
			</div>
		</div>

		<!-- Footer -->
		<div class="footer">
			<p>&copy; 2025 Student Management System</p>
			<p>Simple & Easy CRUD Operations for Student Records</p>
			<p>Ready for Java Integration</p>
		</div>
	</div>

</body>
</html>