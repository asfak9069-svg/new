<?php
// Database configuration - SAMPLE FILE
// Copy this to config.php and update with your actual credentials

// For localhost (XAMPP)
$host = 'localhost';
$dbname = 'ashtha_love';
$username = 'root';
$password = '';

// For InfinityFree or other hosting
// $host = 'sql123.infinityfree.com';
// $dbname = 'epiz_12345_ashtha_love';
// $username = 'epiz_12345';
// $password = 'your_password_here';

try {
    $conn = new mysqli($host, $username, $password, $dbname);
    
    if ($conn->connect_error) {
        die("Connection failed: " . $conn->connect_error);
    }
    
    $conn->set_charset("utf8mb4");
} catch (Exception $e) {
    die("Database connection error: " . $e->getMessage());
}
?>
