<?php
session_start();
if (!isset($_SESSION['usuario'])) {
    header("Location: login.php");
    exit;
}
require_once 'conexion.php';

if ($_SERVER["REQUEST_METHOD"] === "POST" && isset($_POST['id'])) {
    $id = (int) $_POST['id'];

    $sql = "DELETE FROM trabajos WHERE id_trabajo = $id";

    if (mysqli_query($conn, $sql)) {
        header("Location: index.php?modal=Eliminado");
        exit;
    } else {
        header("Location: listar_trabajos.php");
        exit;
    }
} 
?>