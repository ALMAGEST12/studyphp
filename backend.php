<?php
// ============= config.php =============
// Database configuration
define('DB_HOST', 'localhost');
define('DB_NAME', 'employee_db');
define('DB_USER', 'root');
define('DB_PASS', '');

// Enable CORS
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Methods: GET, POST, PUT, DELETE");
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With");

// ============= Database.php =============
class Database {
    private $host = DB_HOST;
    private $db_name = DB_NAME;
    private $username = DB_USER;
    private $password = DB_PASS;
    private $conn;

    public function getConnection() {
        $this->conn = null;

        try {
            $this->conn = new PDO("mysql:host=" . $this->host . ";dbname=" . $this->db_name, $this->username, $this->password);
            $this->conn->exec("set names utf8");
            $this->conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        } catch(PDOException $exception) {
            echo "Connection error: " . $exception->getMessage();
        }

        return $this->conn;
    }
}

// ============= Employee.php (Model) =============
class Employee {
    private $conn;
    private $table_name = "employees";

    public $id;
    public $name;
    public $email;
    public $phone;
    public $department;
    public $position;
    public $salary;
    public $join_date;
    public $status;
    public $address;
    public $created_at;
    public $updated_at;

    public function __construct($db) {
        $this->conn = $db;
    }

    // Get all employees
    public function read() {
        $query = "SELECT * FROM " . $this->table_name . " ORDER BY created_at DESC";
        $stmt = $this->conn->prepare($query);
        $stmt->execute();
        return $stmt;
    }

    // Get single employee
    public function readOne() {
        $query = "SELECT * FROM " . $this->table_name . " WHERE id = ? LIMIT 0,1";
        $stmt = $this->conn->prepare($query);
        $stmt->bindParam(1, $this->id);
        $stmt->execute();

        $row = $stmt->fetch(PDO::FETCH_ASSOC);
        if($row) {
            $this->name = $row['name'];
            $this->email = $row['email'];
            $this->phone = $row['phone'];
            $this->department = $row['department'];
            $this->position = $row['position'];
            $this->salary = $row['salary'];
            $this->join_date = $row['join_date'];
            $this->status = $row['status'];
            $this->address = $row['address'];
        }
    }

    // Create employee
    public function create() {
        $query = "INSERT INTO " . $this->table_name . "
                SET
                    name=:name,
                    email=:email,
                    phone=:phone,
                    department=:department,
                    position=:position,
                    salary=:salary,
                    join_date=:join_date,
                    status=:status,
                    address=:address";

        $stmt = $this->conn->prepare($query);

        // Sanitize
        $this->name = htmlspecialchars(strip_tags($this->name));
        $this->email = htmlspecialchars(strip_tags($this->email));
        $this->phone = htmlspecialchars(strip_tags($this->phone));
        $this->department = htmlspecialchars(strip_tags($this->department));
        $this->position = htmlspecialchars(strip_tags($this->position));
        $this->salary = htmlspecialchars(strip_tags($this->salary));
        $this->join_date = htmlspecialchars(strip_tags($this->join_date));
        $this->status = htmlspecialchars(strip_tags($this->status));
        $this->address = htmlspecialchars(strip_tags($this->address));

        // Bind
        $stmt->bindParam(":name", $this->name);
        $stmt->bindParam(":email", $this->email);
        $stmt->bindParam(":phone", $this->phone);
        $stmt->bindParam(":department", $this->department);
        $stmt->bindParam(":position", $this->position);
        $stmt->bindParam(":salary", $this->salary);
        $stmt->bindParam(":join_date", $this->join_date);
        $stmt->bindParam(":status", $this->status);
        $stmt->bindParam(":address", $this->address);

        if($stmt->execute()) {
            return true;
        }
        return false;
    }

    // Update employee
    public function update() {
        $query = "UPDATE " . $this->table_name . "
                SET
                    name = :name,
                    email = :email,
                    phone = :phone,
                    department = :department,
                    position = :position,
                    salary = :salary,
                    join_date = :join_date,
                    status = :status,
                    address = :address
                WHERE
                    id = :id";

        $stmt = $this->conn->prepare($query);

        // Sanitize
        $this->name = htmlspecialchars(strip_tags($this->name));
        $this->email = htmlspecialchars(strip_tags($this->email));
        $this->phone = htmlspecialchars(strip_tags($this->phone));
        $this->department = htmlspecialchars(strip_tags($this->department));
        $this->position = htmlspecialchars(strip_tags($this->position));
        $this->salary = htmlspecialchars(strip_tags($this->salary));
        $this->join_date = htmlspecialchars(strip_tags($this->join_date));
        $this->status = htmlspecialchars(strip_tags($this->status));
        $this->address = htmlspecialchars(strip_tags($this->address));
        $this->id = htmlspecialchars(strip_tags($this->id));

        // Bind
        $stmt->bindParam(':name', $this->name);
        $stmt->bindParam(':email', $this->email);
        $stmt->bindParam(':phone', $this->phone);
        $stmt->bindParam(':department', $this->department);
        $stmt->bindParam(':position', $this->position);
        $stmt->bindParam(':salary', $this->salary);
        $stmt->bindParam(':join_date', $this->join_date);
        $stmt->bindParam(':status', $this->status);
        $stmt->bindParam(':address', $this->address);
        $stmt->bindParam(':id', $this->id);

        if($stmt->execute()) {
            return true;
        }
        return false;
    }

    // Delete employee
    public function delete() {
        $query = "DELETE FROM " . $this->table_name . " WHERE id = ?";
        $stmt = $this->conn->prepare($query);
        $this->id = htmlspecialchars(strip_tags($this->id));
        $stmt->bindParam(1, $this->id);

        if($stmt->execute()) {
            return true;
        }
        return false;
    }

    // Search employees
    public function search($keywords) {
        $query = "SELECT * FROM " . $this->table_name . " 
                WHERE 
                    name LIKE ? OR 
                    email LIKE ? OR 
                    department LIKE ? OR 
                    position LIKE ?
                ORDER BY created_at DESC";

        $stmt = $this->conn->prepare($query);
        $keywords = htmlspecialchars(strip_tags($keywords));
        $keywords = "%{$keywords}%";

        $stmt->bindParam(1, $keywords);
        $stmt->bindParam(2, $keywords);
        $stmt->bindParam(3, $keywords);
        $stmt->bindParam(4, $keywords);

        $stmt->execute();
        return $stmt;
    }

    // Get statistics
    public function getStats() {
        // Total employees
        $query1 = "SELECT COUNT(*) as total FROM " . $this->table_name;
        $stmt1 = $this->conn->prepare($query1);
        $stmt1->execute();
        $total = $stmt1->fetch(PDO::FETCH_ASSOC)['total'];

        // Total salary
        $query2 = "SELECT SUM(salary) as total_salary FROM " . $this->table_name;
        $stmt2 = $this->conn->prepare($query2);
        $stmt2->execute();
        $total_salary = $stmt2->fetch(PDO::FETCH_ASSOC)['total_salary'];

        // Department count
        $query3 = "SELECT COUNT(DISTINCT department) as dept_count FROM " . $this->table_name;
        $stmt3 = $this->conn->prepare($query3);
        $stmt3->execute();
        $dept_count = $stmt3->fetch(PDO::FETCH_ASSOC)['dept_count'];

        // Active employees
        $query4 = "SELECT COUNT(*) as active FROM " . $this->table_name . " WHERE status = 'Active'";
        $stmt4 = $this->conn->prepare($query4);
        $stmt4->execute();
        $active = $stmt4->fetch(PDO::FETCH_ASSOC)['active'];

        return array(
            "total_employees" => $total,
            "total_salary" => $total_salary,
            "departments" => $dept_count,
            "active_employees" => $active
        );
    }
}

// ============= api.php (Main API File) =============
// Get request method and action
$method = $_SERVER['REQUEST_METHOD'];
$action = isset($_GET['action']) ? $_GET['action'] : '';

// Database connection
$database = new Database();
$db = $database->getConnection();
$employee = new Employee($db);

// Handle different HTTP methods
switch($method) {
    case 'GET':
        if($action == 'stats') {
            // Get statistics
            $stats = $employee->getStats();
            echo json_encode($stats);
        } elseif($action == 'search' && isset($_GET['q'])) {
            // Search employees
            $stmt = $employee->search($_GET['q']);
            $num = $stmt->rowCount();

            if($num > 0) {
                $employees_arr = array();
                while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
                    array_push($employees_arr, $row);
                }
                echo json_encode($employees_arr);
            } else {
                echo json_encode(array("message" => "No employees found."));
            }
        } elseif(isset($_GET['id'])) {
            // Get single employee
            $employee->id = $_GET['id'];
            $employee->readOne();
            
            if($employee->name != null) {
                $employee_arr = array(
                    "id" => $employee->id,
                    "name" => $employee->name,
                    "email" => $employee->email,
                    "phone" => $employee->phone,
                    "department" => $employee->department,
                    "position" => $employee->position,
                    "salary" => $employee->salary,
                    "join_date" => $employee->join_date,
                    "status" => $employee->status,
                    "address" => $employee->address
                );
                echo json_encode($employee_arr);
            } else {
                echo json_encode(array("message" => "Employee not found."));
            }
        } else {
            // Get all employees
            $stmt = $employee->read();
            $num = $stmt->rowCount();

            if($num > 0) {
                $employees_arr = array();
                while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
                    array_push($employees_arr, $row);
                }
                echo json_encode($employees_arr);
            } else {
                echo json_encode(array("message" => "No employees found."));
            }
        }
        break;

    case 'POST':
        // Get posted data
        $data = json_decode(file_get_contents("php://input"));
        
        if($action == 'login') {
            // Handle login
            $username = $data->username;
            $password = $data->password;
            
            // Simple authentication (in production, use proper hashing)
            if($username == 'admin' && $password == 'admin123') {
                echo json_encode(array(
                    "success" => true,
                    "message" => "Login successful",
                    "token" => base64_encode($username . ':' . time())
                ));
            } else {
                echo json_encode(array(
                    "success" => false,
                    "message" => "Invalid credentials"
                ));
            }
        } else {
            // Create employee
            $employee->name = $data->name;
            $employee->email = $data->email;
            $employee->phone = $data->phone;
            $employee->department = $data->department;
            $employee->position = $data->position;
            $employee->salary = $data->salary;
            $employee->join_date = $data->join_date;
            $employee->status = $data->status;
            $employee->address = $data->address;

            if($employee->create()) {
                echo json_encode(array("message" => "Employee created successfully."));
            } else {
                echo json_encode(array("message" => "Unable to create employee."));
            }
        }
        break;

    case 'PUT':
        // Get posted data
        $data = json_decode(file_get_contents("php://input"));
        
        // Update employee
        $employee->id = $data->id;
        $employee->name = $data->name;
        $employee->email = $data->email;
        $employee->phone = $data->phone;
        $employee->department = $data->department;
        $employee->position = $data->position;
        $employee->salary = $data->salary;
        $employee->join_date = $data->join_date;
        $employee->status = $data->status;
        $employee->address = $data->address;

        if($employee->update()) {
            echo json_encode(array("message" => "Employee updated successfully."));
        } else {
            echo json_encode(array("message" => "Unable to update employee."));
        }
        break;

    case 'DELETE':
        // Get ID from URL
        if(isset($_GET['id'])) {
            $employee->id = $_GET['id'];
            
            if($employee->delete()) {
                echo json_encode(array("message" => "Employee deleted successfully."));
            } else {
                echo json_encode(array("message" => "Unable to delete employee."));
            }
        } else {
            echo json_encode(array("message" => "Employee ID required."));
        }
        break;

    default:
        echo json_encode(array("message" => "Method not allowed."));
        break;
}
?>