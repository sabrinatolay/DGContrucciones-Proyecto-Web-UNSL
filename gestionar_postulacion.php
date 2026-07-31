<?php
require_once 'conexion.php';
session_start();

// Validar que solo el admin pueda entrar
if (!isset($_SESSION['usuario'])) {
    header("Location: login.php");
    exit;
}

$id = $_GET['id'] ?? null;
$accion = $_GET['accion'] ?? null;

if (!$id || !$accion) {
    die("Solicitud inválida.");
}

if ($accion === "aceptar") {
    $sql = "UPDATE postulaciones SET estado = 'aceptado' WHERE id = ?";
} elseif ($accion === "rechazar") {
    $sql = "UPDATE postulaciones SET estado = 'rechazado' WHERE id = ?";
} else {
    die("Acción inválida.");
}

$stmt = mysqli_prepare($conn, $sql);
mysqli_stmt_bind_param($stmt, "i", $id);
mysqli_stmt_execute($stmt);

header("Location: listar_postulaciones.php");
exit;
?>