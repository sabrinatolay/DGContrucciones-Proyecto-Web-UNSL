<?php
session_start();
if (!isset($_SESSION['usuario'])) {
    header("Location: login.php");
    exit;
}
require_once 'conexion.php';

if ($_SERVER["REQUEST_METHOD"] === "POST" && isset($_POST['id'])) {
    $id = (int) $_POST['id'];

    $sql = "DELETE FROM convocatorias WHERE id = $id";

    if (mysqli_query($conn, $sql)) {
        header("Location: index.php?modal=Eliminada");
        exit;
    } else {
        header("Location: index.php");
        exit;
    }
} 
?>