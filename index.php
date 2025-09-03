<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Management System</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <!-- Login Page (Initially shown) -->
    <div id="loginPage" class="login-container">
        <h2>🔐 Employee Login</h2>
        <div id="loginAlert"></div>
        <form id="loginForm" onsubmit="handleLogin(event)">
            <div class="form-group">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" required>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>
            </div>
            <button type="submit" class="btn" style="width: 100%">Login</button>
        </form>
        <p style="text-align: center; margin-top: 20px; color: #6c757d;">
            Demo: admin / admin123
        </p>
    </div>

    <!-- Main Application (Hidden initially) -->
    <div id="mainApp" class="container" style="display: none;">
        <!-- Header -->
        <div class="header">
            <h1>👥 Employee Management System</h1>
            <p>Manage your employees efficiently</p>
        </div>

        <!-- Navigation -->
        <div class="nav">
            <div class="nav-links">
                <a href="#" onclick="showPage('dashboard')" class="active">Dashboard</a>
                <a href="#" onclick="showPage('employees')">Employees</a>
                <a href="#" onclick="showPage('departments')">Departments</a>
                <a href="#" onclick="showPage('reports')">Reports</a>
            </div>
            <div class="user-info">
                <span>Welcome, <strong id="currentUser">Admin</strong></span>
                <button class="logout-btn" onclick="handleLogout()">Logout</button>
            </div>
        </div>

        <!-- Main Content -->
        <div class="main-content">
            <!-- Dashboard Page -->
            <div id="dashboardPage" class="page">
                <h2>Dashboard Overview</h2>
                <div class="dashboard-cards">
                    <div class="card">
                        <div class="card-icon">👥</div>
                        <div class="card-title">Total Employees</div>
                        <div class="card-value" id="totalEmployees">0</div>
                    </div>
                    <div class="card">
                        <div class="card-icon">🏢</div>
                        <div class="card-title">Departments</div>
                        <div class="card-value" id="totalDepartments">0</div>
                    </div>
                    <div class="card">
                        <div class="card-icon">💰</div>
                        <div class="card-title">Total Salary</div>
                        <div class="card-value" id="totalSalary">$0</div>
                    </div>
                    <div class="card">
                        <div class="card-icon">📊</div>
                        <div class="card-title">Active Projects</div>
                        <div class="card-value" id="activeProjects">0</div>
                    </div>
                </div>

                <h3>Recent Employees</h3>
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Department</th>
                            <th>Join Date</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody id="recentEmployeesTable">
                        <!-- Dynamic content -->
                    </tbody>
                </table>
            </div>

            <!-- Employees Page -->
            <div id="employeesPage" class="page" style="display: none;">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                    <h2>Employee Management</h2>
                    <button class="btn btn-success" onclick="showAddEmployeeModal()">+ Add Employee</button>
                </div>

                <div class="search-box">
                    <input type="text" id="searchEmployee" placeholder="Search employees..." onkeyup="searchEmployees()">
                    <select id="filterDepartment" onchange="filterByDepartment()">
                        <option value="">All Departments</option>
                        <option value="IT">IT</option>
                        <option value="HR">HR</option>
                        <option value="Sales">Sales</option>
                        <option value="Marketing">Marketing</option>
                    </select>
                </div>

                <div id="employeeAlert"></div>

                <div class="table-container">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Photo</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Phone</th>
                                <th>Department</th>
                                <th>Position</th>
                                <th>Salary</th>
                                <th>Join Date</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody id="employeesTable">
                            <!-- Dynamic content -->
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Departments Page -->
            <div id="departmentsPage" class="page" style="display: none;">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                    <h2>Department Management</h2>
                    <button class="btn btn-success" onclick="showAddDepartmentModal()">+ Add Department</button>
                </div>

                <div class="table-container">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Manager</th>
                                <th>Employees</th>
                                <th>Budget</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody id="departmentsTable">
                            <!-- Dynamic content -->
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Reports Page -->
            <div id="reportsPage" class="page" style="display: none;">
                <h2>Reports & Analytics</h2>
                
                <div class="dashboard-cards">
                    <div class="card">
                        <h3>Department Distribution</h3>
                        <canvas id="deptChart"></canvas>
                    </div>
                    <div class="card">
                        <h3>Salary Analysis</h3>
                        <canvas id="salaryChart"></canvas>
                    </div>
                </div>

                <h3>Export Reports</h3>
                <div style="display: flex; gap: 10px;">
                    <button class="btn" onclick="exportToCSV()">📊 Export to CSV</button>
                    <button class="btn" onclick="exportToPDF()">📄 Export to PDF</button>
                    <button class="btn" onclick="printReport()">🖨️ Print Report</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Add/Edit Employee Modal -->
    <div id="employeeModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="closeModal('employeeModal')">&times;</span>
            <h2 id="modalTitle">Add New Employee</h2>
            <form id="employeeForm" onsubmit="saveEmployee(event)">
                <input type="hidden" id="employeeId">
                <div class="form-group">
                    <label for="empName">Full Name *</label>
                    <input type="text" id="empName" required>
                </div>
                <div class="form-group">
                    <label for="empEmail">Email *</label>
                    <input type="email" id="empEmail" required>
                </div>
                <div class="form-group">
                    <label for="empPhone">Phone *</label>
                    <input type="tel" id="empPhone" required>
                </div>
                <div class="form-group">
                    <label for="empDepartment">Department *</label>
                    <select id="empDepartment" required>
                        <option value="">Select Department</option>
                        <option value="IT">IT</option>
                        <option value="HR">HR</option>
                        <option value="Sales">Sales</option>
                        <option value="Marketing">Marketing</option>
                        <option value="Finance">Finance</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="empPosition">Position *</label>
                    <input type="text" id="empPosition" required>
                </div>
                <div class="form-group">
                    <label for="empSalary">Salary *</label>
                    <input type="number" id="empSalary" required min="0">
                </div>
                <div class="form-group">
                    <label for="empJoinDate">Join Date *</label>
                    <input type="date" id="empJoinDate" required>
                </div>
                <div class="form-group">
                    <label for="empStatus">Status</label>
                    <select id="empStatus">
                        <option value="Active">Active</option>
                        <option value="Inactive">Inactive</option>
                        <option value="On Leave">On Leave</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="empAddress">Address</label>
                    <textarea id="empAddress" rows="3"></textarea>
                </div>
                <div style="display: flex; gap: 10px; justify-content: flex-end;">
                    <button type="button" class="btn btn-danger" onclick="closeModal('employeeModal')">Cancel</button>
                    <button type="submit" class="btn btn-success">Save Employee</button>
                </div>
            </form>
        </div>
    </div>

    <script src="script.js"></script>