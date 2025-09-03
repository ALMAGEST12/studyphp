// ============= JAVASCRIPT CODE =============

// Global Variables
let currentUser = null;
let employees = [];
let departments = [];

// Initialize Data (Simulate database)
function initializeData() {
  // Sample employees data
  employees = [
    {
      id: 1,
      name: "John Doe",
      email: "john@company.com",
      phone: "123-456-7890",
      department: "IT",
      position: "Senior Developer",
      salary: 75000,
      joinDate: "2020-01-15",
      status: "Active",
      address: "123 Main St, City",
    },
    {
      id: 2,
      name: "Jane Smith",
      email: "jane@company.com",
      phone: "098-765-4321",
      department: "HR",
      position: "HR Manager",
      salary: 65000,
      joinDate: "2019-03-20",
      status: "Active",
      address: "456 Oak Ave, City",
    },
    {
      id: 3,
      name: "Bob Wilson",
      email: "bob@company.com",
      phone: "555-123-4567",
      department: "Sales",
      position: "Sales Executive",
      salary: 55000,
      joinDate: "2021-06-10",
      status: "Active",
      address: "789 Pine Rd, City",
    },
    {
      id: 4,
      name: "Alice Brown",
      email: "alice@company.com",
      phone: "777-888-9999",
      department: "Marketing",
      position: "Marketing Specialist",
      salary: 60000,
      joinDate: "2020-09-05",
      status: "On Leave",
      address: "321 Elm St, City",
    },
    {
      id: 5,
      name: "Charlie Davis",
      email: "charlie@company.com",
      phone: "444-555-6666",
      department: "IT",
      position: "Junior Developer",
      salary: 45000,
      joinDate: "2022-01-10",
      status: "Active",
      address: "654 Maple Dr, City",
    },
  ];

  // Sample departments data
  departments = [
    { id: 1, name: "IT", manager: "John Doe", employees: 2, budget: 500000 },
    { id: 2, name: "HR", manager: "Jane Smith", employees: 1, budget: 200000 },
    {
      id: 3,
      name: "Sales",
      manager: "Bob Wilson",
      employees: 1,
      budget: 300000,
    },
    {
      id: 4,
      name: "Marketing",
      manager: "Alice Brown",
      employees: 1,
      budget: 250000,
    },
  ];

  // Save to localStorage (simulate database)
  localStorage.setItem("employees", JSON.stringify(employees));
  localStorage.setItem("departments", JSON.stringify(departments));
}

// Load data from localStorage
function loadData() {
  const savedEmployees = localStorage.getItem("employees");
  const savedDepartments = localStorage.getItem("departments");

  if (savedEmployees) {
    employees = JSON.parse(savedEmployees);
  } else {
    initializeData();
  }

  if (savedDepartments) {
    departments = JSON.parse(savedDepartments);
  }
}

// Authentication Functions
function handleLogin(event) {
  event.preventDefault();

  const username = document.getElementById("username").value;
  const password = document.getElementById("password").value;

  // Simple authentication (in real app, this would be server-side)
  if (username === "admin" && password === "admin123") {
    currentUser = username;
    localStorage.setItem("currentUser", username);
    document.getElementById("currentUser").textContent = username;

    // Show main app
    document.getElementById("loginPage").style.display = "none";
    document.getElementById("mainApp").style.display = "block";

    // Load data and show dashboard
    loadData();
    showPage("dashboard");
    showAlert("loginAlert", "Login successful!", "success");
  } else {
    showAlert("loginAlert", "Invalid username or password!", "danger");
  }
}

function handleLogout() {
  if (confirm("Are you sure you want to logout?")) {
    currentUser = null;
    localStorage.removeItem("currentUser");

    // Show login page
    document.getElementById("mainApp").style.display = "none";
    document.getElementById("loginPage").style.display = "block";

    // Clear form
    document.getElementById("loginForm").reset();
  }
}

// Page Navigation
function showPage(page) {
  // Hide all pages
  document.querySelectorAll(".page").forEach((p) => (p.style.display = "none"));

  // Update nav active state
  document
    .querySelectorAll(".nav-links a")
    .forEach((a) => a.classList.remove("active"));
  event.target.classList.add("active");

  // Show selected page
  switch (page) {
    case "dashboard":
      document.getElementById("dashboardPage").style.display = "block";
      updateDashboard();
      break;
    case "employees":
      document.getElementById("employeesPage").style.display = "block";
      displayEmployees();
      break;
    case "departments":
      document.getElementById("departmentsPage").style.display = "block";
      displayDepartments();
      break;
    case "reports":
      document.getElementById("reportsPage").style.display = "block";
      generateReports();
      break;
  }
}

// Dashboard Functions
function updateDashboard() {
  // Update statistics
  document.getElementById("totalEmployees").textContent = employees.length;
  document.getElementById("totalDepartments").textContent = departments.length;

  const totalSalary = employees.reduce((sum, emp) => sum + emp.salary, 0);
  document.getElementById("totalSalary").textContent =
    "$" + totalSalary.toLocaleString();

  document.getElementById("activeProjects").textContent =
    Math.floor(Math.random() * 20) + 10;

  // Display recent employees
  const recentEmployees = employees.slice(-5).reverse();
  const tableBody = document.getElementById("recentEmployeesTable");
  tableBody.innerHTML = "";

  recentEmployees.forEach((emp) => {
    const row = `
                    <tr>
                        <td>${emp.id}</td>
                        <td>${emp.name}</td>
                        <td>${emp.department}</td>
                        <td>${emp.joinDate}</td>
                        <td><span class="badge ${
                          emp.status === "Active"
                            ? "badge-success"
                            : "badge-warning"
                        }">${emp.status}</span></td>
                    </tr>
                `;
    tableBody.innerHTML += row;
  });
}

// Employee Management Functions
function displayEmployees(filteredEmployees = null) {
  const tableBody = document.getElementById("employeesTable");
  const displayData = filteredEmployees || employees;

  tableBody.innerHTML = "";

  displayData.forEach((emp) => {
    const row = `
                    <tr>
                        <td>${emp.id}</td>
                        <td>👤</td>
                        <td>${emp.name}</td>
                        <td>${emp.email}</td>
                        <td>${emp.phone}</td>
                        <td>${emp.department}</td>
                        <td>${emp.position}</td>
                        <td>$${emp.salary.toLocaleString()}</td>
                        <td>${emp.joinDate}</td>
                        <td><span class="badge ${
                          emp.status === "Active"
                            ? "badge-success"
                            : emp.status === "On Leave"
                            ? "badge-warning"
                            : "badge-danger"
                        }">${emp.status}</span></td>
                        <td>
                            <div class="action-buttons">
                                <button class="btn btn-sm btn-warning" onclick="editEmployee(${
                                  emp.id
                                })">Edit</button>
                                <button class="btn btn-sm btn-danger" onclick="deleteEmployee(${
                                  emp.id
                                })">Delete</button>
                            </div>
                        </td>
                    </tr>
                `;
    tableBody.innerHTML += row;
  });
}

function showAddEmployeeModal() {
  document.getElementById("modalTitle").textContent = "Add New Employee";
  document.getElementById("employeeForm").reset();
  document.getElementById("employeeId").value = "";
  document.getElementById("employeeModal").style.display = "block";
}

function editEmployee(id) {
  const employee = employees.find((emp) => emp.id === id);
  if (employee) {
    document.getElementById("modalTitle").textContent = "Edit Employee";
    document.getElementById("employeeId").value = employee.id;
    document.getElementById("empName").value = employee.name;
    document.getElementById("empEmail").value = employee.email;
    document.getElementById("empPhone").value = employee.phone;
    document.getElementById("empDepartment").value = employee.department;
    document.getElementById("empPosition").value = employee.position;
    document.getElementById("empSalary").value = employee.salary;
    document.getElementById("empJoinDate").value = employee.joinDate;
    document.getElementById("empStatus").value = employee.status;
    document.getElementById("empAddress").value = employee.address || "";

    document.getElementById("employeeModal").style.display = "block";
  }
}

function saveEmployee(event) {
  event.preventDefault();

  const id = document.getElementById("employeeId").value;
  const employeeData = {
    name: document.getElementById("empName").value,
    email: document.getElementById("empEmail").value,
    phone: document.getElementById("empPhone").value,
    department: document.getElementById("empDepartment").value,
    position: document.getElementById("empPosition").value,
    salary: parseInt(document.getElementById("empSalary").value),
    joinDate: document.getElementById("empJoinDate").value,
    status: document.getElementById("empStatus").value,
    address: document.getElementById("empAddress").value,
  };

  if (id) {
    // Edit existing employee
    const index = employees.findIndex((emp) => emp.id === parseInt(id));
    if (index !== -1) {
      employees[index] = { ...employees[index], ...employeeData };
      showAlert("employeeAlert", "Employee updated successfully!", "success");
    }
  } else {
    // Add new employee
    const newId = Math.max(...employees.map((e) => e.id)) + 1;
    employees.push({ id: newId, ...employeeData });
    showAlert("employeeAlert", "Employee added successfully!", "success");
  }

  // Save to localStorage
  localStorage.setItem("employees", JSON.stringify(employees));

  // Close modal and refresh display
  closeModal("employeeModal");
  displayEmployees();
}

function deleteEmployee(id) {
  if (confirm("Are you sure you want to delete this employee?")) {
    employees = employees.filter((emp) => emp.id !== id);
    localStorage.setItem("employees", JSON.stringify(employees));
    displayEmployees();
    showAlert("employeeAlert", "Employee deleted successfully!", "success");
  }
}

function searchEmployees() {
  const searchTerm = document
    .getElementById("searchEmployee")
    .value.toLowerCase();
  const filtered = employees.filter(
    (emp) =>
      emp.name.toLowerCase().includes(searchTerm) ||
      emp.email.toLowerCase().includes(searchTerm) ||
      emp.department.toLowerCase().includes(searchTerm) ||
      emp.position.toLowerCase().includes(searchTerm)
  );
  displayEmployees(filtered);
}

function filterByDepartment() {
  const dept = document.getElementById("filterDepartment").value;
  if (dept) {
    const filtered = employees.filter((emp) => emp.department === dept);
    displayEmployees(filtered);
  } else {
    displayEmployees();
  }
}

// Department Management Functions
function displayDepartments() {
  const tableBody = document.getElementById("departmentsTable");
  tableBody.innerHTML = "";

  departments.forEach((dept) => {
    const row = `
                    <tr>
                        <td>${dept.id}</td>
                        <td>${dept.name}</td>
                        <td>${dept.manager}</td>
                        <td>${dept.employees}</td>
                        <td>${dept.budget.toLocaleString()}</td>
                        <td>
                            <div class="action-buttons">
                                <button class="btn btn-sm btn-warning" onclick="editDepartment(${
                                  dept.id
                                })">Edit</button>
                                <button class="btn btn-sm btn-danger" onclick="deleteDepartment(${
                                  dept.id
                                })">Delete</button>
                            </div>
                        </td>
                    </tr>
                `;
    tableBody.innerHTML += row;
  });
}

function showAddDepartmentModal() {
  alert("Add Department Modal - To be implemented");
}

function editDepartment(id) {
  alert("Edit Department - To be implemented");
}

function deleteDepartment(id) {
  if (confirm("Are you sure you want to delete this department?")) {
    departments = departments.filter((dept) => dept.id !== id);
    localStorage.setItem("departments", JSON.stringify(departments));
    displayDepartments();
  }
}

// Reports Functions
function generateReports() {
  // Simple chart simulation (in real app, use Chart.js)
  const deptChart = document.getElementById("deptChart");
  const salaryChart = document.getElementById("salaryChart");

  // For demo, just show text
  if (deptChart && !deptChart.innerHTML) {
    deptChart.innerHTML =
      "<p>IT: 40%<br>HR: 20%<br>Sales: 20%<br>Marketing: 20%</p>";
  }

  if (salaryChart && !salaryChart.innerHTML) {
    salaryChart.innerHTML =
      "<p>Avg: $60,000<br>Min: $45,000<br>Max: $75,000</p>";
  }
}

function exportToCSV() {
  let csv = "ID,Name,Email,Phone,Department,Position,Salary,JoinDate,Status\n";

  employees.forEach((emp) => {
    csv += `${emp.id},"${emp.name}","${emp.email}","${emp.phone}","${emp.department}","${emp.position}",${emp.salary},"${emp.joinDate}","${emp.status}"\n`;
  });

  const blob = new Blob([csv], { type: "text/csv" });
  const url = window.URL.createObjectURL(blob);
  const a = document.createElement("a");
  a.href = url;
  a.download = "employees.csv";
  a.click();

  showAlert("employeeAlert", "Data exported to CSV successfully!", "success");
}

function exportToPDF() {
  alert("Export to PDF - Requires jsPDF library");
}

function printReport() {
  window.print();
}

// Utility Functions
function closeModal(modalId) {
  document.getElementById(modalId).style.display = "none";
}

function showAlert(containerId, message, type) {
  const container = document.getElementById(containerId);
  if (container) {
    container.innerHTML = `
                    <div class="alert alert-${type}">
                        ${message}
                        <button onclick="this.parentElement.style.display='none'" style="float: right; background: none; border: none; cursor: pointer;">&times;</button>
                    </div>
                `;

    // Auto hide after 3 seconds
    setTimeout(() => {
      container.innerHTML = "";
    }, 3000);
  }
}

// Initialize on page load
window.onload = function () {
  // Check if user is already logged in
  const savedUser = localStorage.getItem("currentUser");
  if (savedUser) {
    currentUser = savedUser;
    document.getElementById("currentUser").textContent = savedUser;
    document.getElementById("loginPage").style.display = "none";
    document.getElementById("mainApp").style.display = "block";
    loadData();
    showPage("dashboard");
  }
};

// Close modal when clicking outside
window.onclick = function (event) {
  if (event.target.className === "modal") {
    event.target.style.display = "none";
  }
};
