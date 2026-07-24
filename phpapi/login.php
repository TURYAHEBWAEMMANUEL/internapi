<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Methods: POST");
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With");

require_once "config/db.php";
$data = json_decode(file_get_contents("php://input"));

//check if the required email and password exist 
if (!empty($data->email) && !empty($data->password)) {
    $query = "SELECT id, username,email,password FROM users WHERE email = :email LIMIT 1";
    $stmt= $conn->prepare($query);
    $stmt ->bindParam(":email",$data->email);
    $stmt->execute();

    if($stmt->rowCount()>0){
        //fetch data for the retured matching row
        $row = $stmt->fetch(PDO::FETCH_ASSOC);

        //securely check if the plain password provided by the user matches the hash stored in the database
        if(password_verify($data->password, $row['password'])){
            // send a successful json response back to the flutter application
            echo json_encode([
                "status"=> true,
                "message"=> "login successful",
                "user"=>[
                    "id"=> $row['id'],
                    "username" => $row['username'],
                    "email" => $row['email']
                ]
            ]);
        }else{
            echo json_encode([
                "status" => false, 
                "message" => "Invalid password."
            ]);
        }
    }else{
         echo json_encode([
            "status" => false, 
            "message" => "User with this email does not exist."
        ]);
    }

}else{
    
    echo json_encode([
        "status" => false, 
        "message" => "Please provide both email and password."
    ]);
}



