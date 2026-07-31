<?php
session_start();
require "conexion.php";

$id = (int)$_POST['id_trabajo'];
$foto = $_POST['foto'];

// Obtener archivo actual
$res = mysqli_query($conn, "SELECT archivos FROM trabajos WHERE id_trabajo = $id");
$data = mysqli_fetch_assoc($res);

$fotos = explode(", ", $data['archivos']);

// Quitar foto seleccionada
$fotos = array_filter($fotos, function($f) use ($foto) {
    return trim($f) !== trim($foto);
});

// Guardar los restantes
$nuevoTexto = implode(", ", $fotos);

// Actualizar BD
$stmt = $conn->prepare("UPDATE trabajos SET archivos=? WHERE id_trabajo=?");
$stmt->bind_param("si", $nuevoTexto, $id);
$stmt->execute();

// Borrar archivo físico
$ruta = "uploads/" . $foto;
if (file_exists($ruta)) {
    unlink($ruta);
}

// Volver al formulario
header("Location: publicar_trabajos.php?editar=" . $id . "&foto_eliminada=1#fotos-actuales");
exit;
?>