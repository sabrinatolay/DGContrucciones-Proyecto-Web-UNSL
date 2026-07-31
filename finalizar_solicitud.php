<?php
require_once 'conexion.php';
session_start();

if (!isset($_SESSION['usuario'])) {
    header("Location: login.php");
    exit;
}

if (!isset($_GET['id'])) {
    echo "ID no válido.";
    exit;
}

$id = intval($_GET['id']);

// Cambiar estado a finalizado
$sql = "UPDATE solicitudes SET estado = 'finalizado', fecha_finalizacion = NOW() WHERE id = ?";
$stmt = mysqli_prepare($conn, $sql);
mysqli_stmt_bind_param($stmt, "i", $id);
mysqli_stmt_execute($stmt);

// Obtener datos del cliente (asumiendo relación solicitud → cliente_id)
$sqlCliente = "SELECT c.telefono, c.nombre
               FROM solicitudes s
               JOIN clientes c ON s.id_cliente = c.id
               WHERE s.id = ?";
$stmt2 = mysqli_prepare($conn, $sqlCliente);
mysqli_stmt_bind_param($stmt2, "i", $id);
mysqli_stmt_execute($stmt2);
$result = mysqli_stmt_get_result($stmt2);
$cliente = mysqli_fetch_assoc($result);

if ($cliente && !empty($cliente['telefono'])) {
    // Crear enlace de calificación
    $linkCalificar = "localhost:3000/calificar.php?solicitud=" . $id;

    // Construir mensaje
    $mensaje = rawurlencode("Hola " . $cliente['nombre'] . "\nTu trabajo fue marcado como finalizado.\nPor favor ayudanos a crecer y mejorar calificando el servicio ingresando al siguiente enlace:\n$linkCalificar");

    // Limpiar número (sin +, espacios ni guiones)
    $telefono = preg_replace('/\D/', '', $cliente['telefono']);

    // Enlace de WhatsApp
    $whatsappLink = "https://wa.me/$telefono?text=$mensaje";

    // Redirigir directamente a WhatsApp
    header("Location: $whatsappLink");
    exit;
} else {
    // Si no hay teléfono, volver al listado
    header("Location: listar_solicitudes.php?msg=sin_telefono");
    exit;
}
?>