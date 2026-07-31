<?php

session_start();
if (!isset($_SESSION['usuario'])) {
    header("Location: login.php");
    exit;
}

require_once 'conexion.php';
// ===== VARIABLES =====
//para VALIDACIONES
$errores = [];
$old = $_POST ?? [];

// Oficios disponibles
$oficios_disponibles = ["Oficial Albañil","Ayudante Albañil", "Gasista", "Electricista", "Plomero", "Pintor","Soldador","Carpintero"];

// ===== MODO EDICIÓN =====
$modo = "crear";
if (isset($_GET['editar'])) {
    $modo = "editar";
    $id = (int) $_GET['editar'];
    $res = mysqli_query($conn, "SELECT * FROM convocatorias WHERE id = $id");
    $convocatoria = mysqli_fetch_assoc($res);
    if (!$convocatoria) {
        die("Convocatoria no encontrada.");
    }

    $oficios_cargados = [];

    if (!empty($convocatoria['oficios_requeridos'])) {
        $lista = explode(", ", $convocatoria['oficios_requeridos']);

        foreach ($lista as $item) {
            // ejemplo: "2 x Pintor"
            list($cantidad, $nombre) = explode(" x ", $item);
            $cantidad = intval($cantidad);
            $oficios_cargados[$nombre] = $cantidad;
        }
    }
}

// ===== PROCESAR FORMULARIO =====
if ($_SERVER["REQUEST_METHOD"] === "POST") {

    // --- VALIDACIONES ---
    if (empty($_POST['titulo']) || strlen(trim($_POST['titulo'])) < 8) {
        $errores['titulo'] = "El título debe tener mínimo 8 caracteres.";
    }

    if (empty($_POST['descripcion']) || strlen(trim($_POST['descripcion'])) < 10) {
        $errores['descripcion'] = "La descripción debe tener mínimo 10 caracteres.";
    }

    // Validar oficios
    if (!empty($_POST['oficios'])) {
        foreach ($_POST['oficios'] as $oficio => $val) {
            if (!isset($_POST['cant_oficios'][$oficio]) || intval($_POST['cant_oficios'][$oficio]) < 1) {
                $errores['oficios'] = "Debe indicar una cantidad válida para el oficio $oficio.";
                break;
            }
        }
    } else {
        $errores['oficios'] = "Debe seleccionar al menos un oficio.";
    }


    if (!empty($_POST['requisitos']) && strlen(trim($_POST['requisitos'])) < 5) {
        $errores['requisitos'] = "Si especifica requisitos, deben tener mínimo 5 caracteres.";
    }

    if (!empty($_POST['documentos']) && strlen(trim($_POST['documentos'])) < 5) {
        $errores['documentos'] = "Si especifica documentos, deben tener mínimo 5 caracteres.";
    }

    // Cupos
    /* if (!isset($_POST['cupos']) || !is_numeric($_POST['cupos']) || intval($_POST['cupos']) < 0) {
        $errores['cupos'] = "Debe indicar un cupo válido (mínimo 1).";
    } */

    // Fecha de cierre >= hoy
    if (empty($_POST['fecha_cierre']) || $_POST['fecha_cierre'] < date("Y-m-d")) {
        $errores['fecha_cierre'] = "La fecha de cierre no puede ser anterior a hoy.";
    }

    // --- SI HAY ERRORES, VOLVER A MOSTRAR FORMULARIO ---
    if (!empty($errores)) {
        $_SESSION['errores'] = $errores;
        $_SESSION['old'] = $old;
        /* header("Location: publicar_convocatoria.php"); */
        header("Location: publicar_convocatoria.php" . ($modo === "editar" ? "?editar=$id" : ""));
        exit;
    }

    // --- GUARDAR EN LA BD ---

    $titulo = $_POST['titulo'];
    $descripcion = $_POST['descripcion'];
    $oficios = $_POST['oficios'];
    $requisitos = $_POST['requisitos'];
    $documentos = $_POST['documentos'];
    /* $cupos = $_POST['cupos']; */
    $cupos = 0;
    foreach ($_POST['cant_oficios'] as $cant) {
        $cupos += intval($cant);
    }
    $fecha_cierre = $_POST['fecha_cierre'];
    $estado = "Abierta";
    

    // Convertir los oficios y cantidades en texto
    $oficios_final = [];
    foreach ($_POST['oficios'] as $oficio => $val) {
        $cantidad = intval($_POST['cant_oficios'][$oficio]);
        $oficios_final[] = "$cantidad x $oficio";
    }
    $oficios_final_texto = implode(", ", $oficios_final);

     // ===== CREAR O MODIFICAR SEGÚN MODO =====
    if ($modo === "editar") {
        $sql = "UPDATE convocatorias 
                SET titulo=?, descripcion=?, oficios_requeridos=?, requisitos=?, documentos_requeridos=?, 
                    cupos=?, fecha_cierre=? 
                WHERE id=?";
        $stmt = mysqli_prepare($conn, $sql);
        mysqli_stmt_bind_param($stmt, "sssssisi",
            $titulo, $descripcion, $oficios_final_texto, $requisitos, $documentos,
            $cupos, $fecha_cierre, $id
        );
        mysqli_stmt_execute($stmt);
        header("Location: listar_convocatorias.php?modal=Modificar");
        exit;
    } else {

        $sql = "INSERT INTO convocatorias 
                (titulo, descripcion, oficios_requeridos, requisitos, documentos_requeridos, cupos, fecha_publicacion, fecha_cierre, estado) 
                VALUES (?, ?, ?, ?, ?, ?, NOW(), ?, ?)";

        $stmt = mysqli_prepare($conn, $sql);
        mysqli_stmt_bind_param($stmt, "sssssiss",
            $titulo, $descripcion, $oficios_final_texto, $requisitos, $documentos,
            $cupos, $fecha_cierre, $estado
        );

        mysqli_stmt_execute($stmt);
        header("Location: listar_convocatorias.php?modal=Convocatoria");
        exit;
    }
}

// Recuperar errores si existen
$errores = $_SESSION['errores'] ?? [];
$old = $_SESSION['old'] ?? [];
unset($_SESSION['errores'], $_SESSION['old']);
?>

<?php include 'header.php'; ?>
<div class="page-wrapper d-flex flex-column min-vh-100">   
<main class="flex-fill pt-header"> 
<div class="container convocatorias-container pb-5" style="padding-top:140px " >
  <h2 class="text-center titulo-seccion mb-5 "><?= $modo === "editar" ? "Modificar Convocatoria" : "Publicar Nueva Convocatoria" ?></h2>
    
<form method="post">
<h2 class="text-center  mb-4">Datos de convocatoria</h2>

    <label>Título:</label>
     <input type="text" name="titulo" value="<?= htmlspecialchars($convocatoria['titulo'] ?? $old['titulo'] ?? '') ?>" placeholder="Ej: Convocatoria Joaquina" required>
    <?php if(isset($errores['titulo'])): ?><p style="color:red;"><?= $errores['titulo'] ?></p><?php endif; ?>
    <br>

    <label>Descripción:</label>
    <textarea name="descripcion" required><?= htmlspecialchars($convocatoria['descripcion'] ?? $old['descripcion'] ?? '') ?></textarea>
    <?php if(isset($errores['descripcion'])): ?><p style="color:red;"><?= $errores['descripcion'] ?></p><?php endif; ?>
    <br>

    <label>Oficios requeridos:</label>
    
    <?php  foreach ($oficios_disponibles as $oficio):
            $checked = isset($oficios_cargados[$oficio]) ? 'checked' : '';
            $cantidad = $oficios_cargados[$oficio] ?? ($old['cant_oficios'][$oficio] ?? '');
    ?> 
        <input type="checkbox" name="oficios[<?= $oficio ?>]" value="1" <?= $checked ?>
               onchange="document.getElementById('cant_<?= $oficio ?>').disabled = !this.checked;"> <?= $oficio ?>
        <input type="number" id="cant_<?= $oficio ?>" name="cant_oficios[<?= $oficio ?>]" min="1"
               value="<?= $cantidad ?>" <?= $checked ? '' : 'disabled' ?> placeholder="Cantidad" style="margin-bottom:12px;"> 
    <?php endforeach; ?>
    <?php if(isset($errores['oficios'])): ?><p style="color:red;"><?= $errores['oficios'] ?></p><?php endif; ?>

    <label>Requisitos:</label>
    <textarea name="requisitos"><?= htmlspecialchars($convocatoria['requisitos'] ?? $old['requisitos'] ?? '') ?></textarea>
    <?php if(isset($errores['requisitos'])): ?><p style="color:red;"><?= $errores['requisitos'] ?></p><?php endif; ?>
    <br>

    <label>Documentos requeridos:</label>
     <textarea name="documentos"><?= htmlspecialchars($convocatoria['documentos_requeridos'] ?? $old['documentos_requeridos'] ?? '') ?></textarea>
    <?php if(isset($errores['documentos'])): ?><p style="color:red;"><?= $errores['documentos'] ?></p><?php endif; ?>
    <br>
    
    
    <?php if ($modo === "editar"): ?>
        <label>Cupos:</label>
        <input type="number" name="cupos" min="1" 
            value="<?= htmlspecialchars($convocatoria['cupos']) ?>" 
            readonly
            style="background:#eee; cursor:not-allowed;">
        <br>
    <?php endif; ?>
    <?php if(isset($errores['cupos'])): ?><p style="color:red;"><?= $errores['cupos'] ?></p><?php endif; ?>
    <br>

    <label>Fecha de cierre:</label>
    <input type="date" name="fecha_cierre" min="<?= date('Y-m-d') ?>" value="<?= htmlspecialchars($convocatoria['fecha_cierre'] ?? $old['fecha_cierre'] ?? '') ?>" required>
    <?php if(isset($errores['fecha_cierre'])): ?><p style="color:red;"><?= $errores['fecha_cierre'] ?></p><?php endif; ?>
    <br><br>

    <!-- <button type="submit">Publicar Convocatoria</button> -->
     
    <button type="submit" class="btn-oficio" style="font-size:1.4rem;"><?= $modo === "editar" ? "Guardar Cambios" : "Publicar Convocatoria" ?></button>
    <a href="index.php" class="btn-cancelar">Cancelar</a>
    
</form>

</div>
<!-- <a href="index.php"> Volver a inicio</a> -->
<?php include 'modales.php'; ?>
</main>
<?php include 'footer.php'; ?>
</div>