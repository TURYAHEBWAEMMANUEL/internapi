<?php
$host = "localhost";
$db_name = "witintern";
$username = "root";
$password = "";     

try {
    $conn = new PDO("mysql:host=" . $host . ";dbname=" . $db_name, $username, $password);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch(PDOException $exception) {
    header("Access-Control-Allow-Origin: *");
    header("Content-Type: application/json; charset=UTF-8");
    echo json_encode([
        "status" => false, 
        "message" => "Database Connection Error: " . $exception->getMessage()
    ]);
    exit();
}
?>