<!-- CONEXION DE CON LA BASE DE DATOS -->
<?php
$servername = "localhost";
$username = "root";   
$password = "";       
$dbname = "dg_soluciones"; 

$conn = new mysqli($servername, $username, $password, $dbname);

if ($conn->connect_error) {
    die("Error en la conexión: " . $conn->connect_error);
}
mysqli_set_charset($conn, "utf8");
?>