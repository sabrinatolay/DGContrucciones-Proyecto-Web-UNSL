<?php
session_start();
require_once "conexion.php";

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header("Location: postular.php");
    exit;
}

$errores = [];
$old = $_POST;

// ---- Captura de datos ----
$convocatoria_id = intval($_POST['convocatoria_id']);
$nombre = trim($_POST['nombre']);
$apellido = trim($_POST['apellido']);
$telefono = trim($_POST['telefono']);
$email = trim($_POST['email']);
$oficio = trim($_POST['oficio']);
$oficio_otro = trim($_POST['oficio_otro'] ?? '');
$matriculado = $_POST['matriculado'];
$experiencia = trim($_POST['experiencia']);
$fecha_postulacion = date("Y-m-d H:i:s");

//VALIDACIONES

// Nombre y apellido: solo letras y mínimo 3 caracteres
if (!preg_match("/^[a-zA-ZáéíóúÁÉÍÓÚñÑ ]{3,}$/", $nombre)) {
    $errores['nombre'] = "El nombre debe tener al menos 3 letras y no contener números.";
}

if (!preg_match("/^[a-zA-ZáéíóúÁÉÍÓÚñÑ ]{3,}$/", $apellido)) {
    $errores['apellido'] = "El apellido debe tener al menos 3 letras y no contener números.";
}

// Teléfono: solo números, mínimo 10 dígitos
if (!preg_match("/^[0-9]{10}$/", $telefono)) {
    $errores['telefono'] = "El teléfono debe tener solo números y 10 dígitos.";
}

// Oficio
if ($oficio == "") {
    $errores['oficio'] = "Seleccione un oficio.";
} 

// Experiencia: mínimo 10 caracteres
if (strlen($experiencia) < 10) {
    $errores['experiencia'] = "Describa brevemente su experiencia (mínimo 10 caracteres).";
}

// --- Validación archivos ---
// Carpeta para guardar archivos de visitantes
$upload_dir = "uploads/";
if (!is_dir($upload_dir)) mkdir($upload_dir, 0777, true);
// Antecedentes: PDF o imagen, máximo 4MB
$antecedentes = null;
if (isset($_FILES['antecedentes']) && $_FILES['antecedentes']['error'] == 0) {
    $size = $_FILES['antecedentes']['size'];
    $ext = strtolower(pathinfo($_FILES['antecedentes']['name'], PATHINFO_EXTENSION));

    if ($size > 4 * 1024 * 1024) {
        $errores['antecedentes'] = "El archivo no puede superar 4MB.";
    }
    if (!in_array($ext, ['pdf','jpg','jpeg','png'])) {
        $errores['antecedentes'] = "El archivo debe ser PDF o imagen (jpg, jpeg, png).";
    }
}

// Fotos de trabajos (opcionales)
$archivos = [];
if (isset($_FILES['fotos'])) {
    foreach ($_FILES['fotos']['name'] as $i => $name) {
        if ($_FILES['fotos']['error'][$i] == 0) {
            $size = $_FILES['fotos']['size'][$i];
            $ext = strtolower(pathinfo($name, PATHINFO_EXTENSION));
            if ($size > 4 * 1024 * 1024) {
                $errores['fotos'] = "Cada imagen debe pesar como máximo 4MB.";
            }
            if (!in_array($ext, ['jpg','jpeg','png','gif'])) {
                $errores['fotos'] = "Solo se permiten imágenes JPG, PNG o GIF.";
            }
        }
    }
}

// Si hay errores → volver
if (!empty($errores)) {
    $_SESSION['errores'] = $errores;
    $_SESSION['old'] = $old;
    header("Location: postular.php?id=" . $convocatoria_id);
    exit;
}

//SINO HAY ERRORES PROCEDEMOS A GUARDAR
//Guardamos archivo de antecedentes
if ($_FILES['antecedentes']['error'] == 0) {
    $antecedentes = $upload_dir . time() . "_antecedentes_" . basename($_FILES['antecedentes']['name']);
    move_uploaded_file($_FILES['antecedentes']['tmp_name'], $antecedentes);
}

// 2. Guardamos fotos  (todo en un solo array)

    if (isset($_FILES['fotos'])) {
        foreach ($_FILES['fotos']['tmp_name'] as $i => $tmp) {
            if ($_FILES['fotos']['error'][$i] == 0) {
                $file_path = $upload_dir . time() . "_foto_" . basename($_FILES['fotos']['name'][$i]);
                move_uploaded_file($tmp, $file_path);
                $archivos[] = $file_path;
            }
        }
    }

    // Convertimos el array en texto separado por comas
    $archivos_texto = implode(", ", $archivos);

    // 3. Guardamos primero los datos del postulante
    if ($oficio == "Otro") {
    $oficio = $oficio_otro;
    }
    $sqlPostulante = "INSERT INTO postulantes 
        (nombre, apellido, telefono, email, oficio, matriculado, antecedentes, archivos,experiencia)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

    $stmt = $conn->prepare($sqlPostulante);
    $stmt->bind_param(
        "sssssssss",
        $nombre,
        $apellido,
        $telefono,
        $email,
        $oficio,
        $matriculado,
        $antecedentes,
        $archivos_texto,
        $experiencia
    );

    if ($stmt->execute()) {
        $postulante_id = $stmt->insert_id;

        // 4. Guardamos la relación en postulaciones
        $estado = "Pendiente"; // por defecto
        $sqlPostulacion = "INSERT INTO postulaciones 
            (id_postulante, id_convocatoria, fecha_postulacion, estado)
            VALUES (?, ?, ?, ?)";

        $stmt2 = $conn->prepare($sqlPostulacion);
        $stmt2->bind_param("iiss", $postulante_id, $convocatoria_id, $fecha_postulacion, $estado);
        if ($stmt2->execute()) {
           /*  echo "<p> Postulación enviada correctamente.</p>";
            echo "<a href='listar_convocatorias.php'>Volver a convocatorias</a>"; */
            header("Location: index.php?modal=Postulacion");
            exit;
        } else {
            echo "Error al guardar la postulación: " . $conn->error;
        }

    } else {
        echo "Error al guardar el postulante: " . $conn->error;
    }


?>