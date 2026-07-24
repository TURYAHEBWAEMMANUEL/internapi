<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Methods: POST");
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With");

require_once "config/db.php";

// Get raw JSON posted from Flutter
$data = json_decode(file_get_contents("php://input"));

if (!empty($data->username) && !empty($data->email) && !empty($data->password)) {
    
    // 1. Check if email already exists
    $checkQuery = "SELECT id FROM users WHERE email = :email LIMIT 1";
    $stmt = $conn->prepare($checkQuery);
    $stmt->bindParam(":email", $data->email);
    $stmt->execute();

    if ($stmt->rowCount() > 0) {
        echo json_encode(["status" => false, "message" => "Email is already registered."]);
        exit();
    }

    // 2. Insert new user with hashed password
    $insertQuery = "INSERT INTO users (	username, email, password) VALUES (:username, :email, :password)";
    $stmt = $conn->prepare($insertQuery);

    $hashed_password = password_hash($data->password, PASSWORD_DEFAULT);

    $stmt->bindParam(":username", $data->username);
    $stmt->bindParam(":email", $data->email);
    $stmt->bindParam(":password", $hashed_password);

    if ($stmt->execute()) {
        echo json_encode([
            "status" => true,
            "message" => "User registered successfully!"
        ]);
    } else {
        echo json_encode(["status" => false, "message" => "Unable to register user."]);
    }
} else {
    echo json_encode(["status" => false, "message" => "Incomplete data. Please provide username, email, and password."]);
}
?>