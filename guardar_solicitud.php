<?php
session_start();
include "conexion.php";//conexion con la base

// 1.a Recojo datos del cliente del formulario
$nombre = $_POST['nombre'];
$apellido = $_POST['apellido'];
$direccion = $_POST['direccion'];
$telefono = $_POST['telefono'];
$email = $_POST['email'] ?? null;

// VALIDACIONES SEGURAS (LADO SERVIDOR)
$errores = [];
$old = $_POST; // Para mantener los valores en el formulario después de error

// Nombre (solo letras y mínimo 3)
if (empty($_POST['nombre']) || !preg_match("/^[a-zA-ZÁÉÍÓÚáéíóúñÑ\s]{3,}$/", $_POST['nombre'])) {
    $errores['nombre'] = "El nombre debe tener solo letras y mínimo 3 caracteres.";
}

// Apellido (solo letras y mínimo 3)
if (empty($_POST['apellido']) || !preg_match("/^[a-zA-ZÁÉÍÓÚáéíóúñÑ\s]{3,}$/", $_POST['apellido'])) {
    $errores['apellido'] = "El apellido debe tener solo letras y mínimo 3 caracteres.";
}

// Dirección (mínimo 4 caracteres)
if (empty($_POST['direccion']) || strlen(trim($_POST['direccion'])) < 8) {
    $errores['direccion'] = "La dirección debe tener mínimo 8 caracteres.";
}

// Teléfono (solo números + mínimo 7)
if (!preg_match("/^[0-9]{10}$/", $_POST['telefono'])) {
    $errores['telefono'] = "El teléfono debe tener solo números y 10 dígitos.";
}

// Email válido
if (empty($_POST['email']) || !filter_var($_POST['email'], FILTER_VALIDATE_EMAIL)) {
    $errores['email'] = "Debe ingresar un email válido.";
}

// Título (mínimo 3)
if (empty($_POST['titulo']) || strlen(trim($_POST['titulo'])) < 3) {
    $errores['titulo'] = "El título debe tener mínimo 3 caracteres.";
}

// Descripción (mínimo 10)
if (empty($_POST['descripcion']) || strlen(trim($_POST['descripcion'])) < 10) {
    $errores['descripcion'] = "La descripción debe tener mínimo 10 caracteres.";
}

// Validar que seleccione al menos 1 oficio
if (!isset($_POST['oficios'])) {
    $errores['oficios'] = "Debe seleccionar al menos un oficio.";
}

// Si marcó "otro", validar campo
if (isset($_POST['oficios']) && in_array("otro", $_POST['oficios'])) {
    if (empty(trim($_POST['otro_oficio']))) {
        $errores['otro_oficio'] = "Debe escribir el oficio.";
    } elseif (!preg_match("/^[a-zA-ZÁÉÍÓÚáéíóúñÑ\s]{5,}$/", $_POST['otro_oficio'])) {
        $errores['otro_oficio'] = "El oficio debe tener solo letras y mínimo 5 caracteres.";
    }
}

// --- SI HAY ERRORES, VOLVER AL FORMULARIO ---
if (!empty($errores)) {
    $_SESSION['errores'] = $errores;
    $_SESSION['old'] = $old;
    header("Location: solicitud_trabajo.php"); // AJUSTAR si tu archivo tiene otro nombre
    exit;
}

// --- SI NO HAY ERRORES → SEGUIMOS CON LA LÓGICA ORIGINAL ---

// 1.b Insertar cliente en la tabla para guardarlo
$sqlCliente = "INSERT INTO clientes (nombre, apellido, direccion, telefono, email)
               VALUES ('$nombre','$apellido','$direccion','$telefono','$email')";
$conn->query($sqlCliente);
$id_cliente = $conn->insert_id; // tomar el último ID insertado y guardar en $id_cliente

// 2.a Recojo datos de la solicitud
$titulo = $_POST['titulo'];
$oficios = implode(", ", $_POST['oficios']); // tomo los valores del array y los uno en texto con coma
// Si seleccionó "Otro" y escribió algo
if (in_array("otro", $_POST['oficios']) && !empty(trim($_POST['otro_oficio']))) {
    $oficios = str_replace("otro", trim($_POST['otro_oficio']), $oficios);
}
$descripcion = $_POST['descripcion'];
$fecha_finalizacion = $_POST['fecha_finalizacion'];

// 2.b Recojo los archivos subidos
$archivosSubidos = []; //array para guardar rutas de archivos
$uploadDir = "uploads/"; //ruta de la carpeta donde guardo archivos subidos


//$_FILES superglobal que PHP llena cuando un formulario con enctype="multipart/form-data" sube archivos.
foreach ($_FILES['archivo']['tmp_name'] as $key => $tmpName) { //recorro el array: key seria 0,1,2... y tmp_name rutas temporales
    if ($_FILES['archivo']['error'][$key] === 0) { //verifica si no hubo error al subir archivo con la key actual
        $nombreArchivo = time() . "_" . basename($_FILES['archivo']['name'][$key]); //guarda el nombre del archivo con un formato : tiempo en segundos, y el nombre de base (sin ruta) que sera lo que tiene name
        $rutaDestino = $uploadDir . $nombreArchivo; // crea el nombre de la ruta con las variables
        if (move_uploaded_file($tmpName, $rutaDestino)) { //si se subio bien desde php lo mueve desde lo temporal a la ruta de destino (uploads)
            $archivosSubidos[] = $rutaDestino; //una vez que se movio guardo el nombre de la ruta en un array
        }
    }
}
// guarda los links del array anterior como forma de texto separados por coma, para ponerlos en la tabla
$archivos = implode(", ", $archivosSubidos); 

// 2.c Inserto en la tabla solicitudes
$sqlSolicitud = "INSERT INTO solicitudes (id_cliente, titulo, oficios, descripcion, fecha_finalizacion, archivos)
                 VALUES ($id_cliente, '$titulo', '$oficios', '$descripcion', '$fecha_finalizacion', '$archivos')";

// 2.d Mensaje de exito al insertar solicitud
if ($conn->query($sqlSolicitud) === TRUE) {
    header("Location: index.php?modal=Solicitud");
    exit;
} else {
    echo "Error: " . $conn->error;
}

$conn->close();
?>