<?php

session_start();
if (!isset($_SESSION['usuario'])) {
    header("Location: login.php");
    exit;
}

$errores = $_SESSION['errores'] ?? [];
$old = $_SESSION['old'] ?? [];
unset($_SESSION['errores'], $_SESSION['old']);

require_once 'conexion.php';

// Traemos lista de oficios para los select
$oficiosRes = $conn->query("SELECT id, nombre FROM oficios");
$oficios = $oficiosRes->fetch_all(MYSQLI_ASSOC);//guardamos como array asociativo

$otrasCategorias = ['Construccion','Gas','Plomeria','Electricidad','Pintura','Soldaduras','Cielorasos','Carpinteria'];
$categoriasExistentes = []; // inicializamos el array

foreach ($oficios as $of) {
    $categoriasExistentes[] = $of['nombre']; // vamos guardando los nombres
}

// Ruta de la carpeta donde se guardarán las fotos de trabajos
$upload_dir = "trabajos/";

$textoPredefinido = "Descripción:\nTarea/s que se realizó:\nMateriales usados:\nTiempo de trabajo:\nDificultades:\nSoluciones:";
$valorTextarea = $old['descripcion'] ?? $textoPredefinido;


// ===== MODO EDICIÓN =====
$modo = "crear";

if (isset($_GET['editar'])) {
    $modo = "editar";
    $id = (int) $_GET['editar'];
    $res = mysqli_query($conn, "SELECT * FROM trabajos WHERE id_trabajo = $id");
    $trabajo = mysqli_fetch_assoc($res);
    if (!$trabajo) {
        die("Trabajo no encontrada.");
    }
}
//--------------------------------------------------
// Si es edición, cargar fotos actuales para conservarlas
$fotosActuales = [];
if ($modo === "editar") {
    $resFotos = mysqli_query($conn, "SELECT archivos FROM trabajos WHERE id_trabajo = $id");
    $datoFotos = mysqli_fetch_assoc($resFotos);
    if ($datoFotos && !empty($datoFotos['archivos'])) {
        $fotosActuales = array_map('trim', explode(",", $datoFotos['archivos']));
    }
}
//-------------------------------------------------


$valorOficio = $old['oficio1'] ?? ($trabajo['oficio_id'] ?? '');
//procesar formulario
if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $titulo = $_POST['titulo'];
    $descripcion = $_POST['descripcion'];
    $fecha_realizacion = $_POST['fecha_realizacion'];
    $oficio_id = $_POST['oficio1'];
    $nuevo_oficio = trim($_POST['nuevo_oficio'] ?? "");
    $descripcion_categoria=trim($_POST['descripcion_categoria'] ?? "");
    $nombre_oficial = trim($_POST['nombre_oficial'] ?? "");
    $telefono_oficial = trim($_POST['telefono_oficial'] ?? "");
    $email_oficial = trim($_POST['email_oficial'] ?? "");
    // --- VALIDACIONES ---

    // Título
    if (strlen($titulo) < 3) {
        $errores['titulo'] = "El título debe tener al menos 3 caracteres.";
    }
    // Descripción
    if (strlen($descripcion) < 10) {
        $errores['descripcion'] = "La descripción debe tener al menos 10 caracteres.";
    }
    // Fecha
    if (empty($fecha_realizacion)) {
        $errores['fecha_realizacion'] = "Debe seleccionar una fecha.";
    }
    // Oficio
    if ($oficio_id === "") {
        $errores['oficio1'] = "Debe seleccionar un oficio.";
    }elseif ($oficio_id === "otro") {  // Si selecciona "otro"
        if (empty($nuevo_oficio)) {
            $errores['nuevo_oficio'] = "Debe seleccionar una nueva categoría.";
        }
        if (empty($nombre_oficial) || !preg_match("/^[a-zA-ZÁÉÍÓÚáéíóúñÑ\s]{6,}$/", $_POST['nombre_oficial'])) {
            $errores['nombre_oficial'] = "Campo vacio o El nombre debe tener solo letras y mínimo 6 caracteres.";
        }
        if (empty($telefono_oficial) || !preg_match("/^[0-9]{10}$/", $_POST['telefono_oficial'])) {
        $errores['telefono_oficial'] = "Campo vacio o El teléfono debe tener solo números y 10 dígitos.";
        }
         if (!filter_var($email_oficial, FILTER_VALIDATE_EMAIL)) {
        $errores['email_oficial'] = "Debe ingresar un email válido. Ej: email@gmail.com";
        }
        
    }

    // Validación de imágenes (5MB máximo cada una)
    if ($modo === "crear") {
        // En crear, se exige al menos una foto
        if (empty($_FILES['fotos']['name'][0])) {
            $errores['fotos'] = "Debe subir al menos una imagen del trabajo.";
        } else {

            $permitidas = ['jpg','jpeg','png','webp'];

            foreach ($_FILES['fotos']['name'] as $key => $name) {

                $ext = strtolower(pathinfo($name, PATHINFO_EXTENSION));

                // Validar extensión
                if (!in_array($ext, $permitidas)) {
                    $errores['fotos'] = "Solo se permiten imágenes JPG, JPEG, PNG, o WEBP.";
                    break;
                }

                // Validar tamaño máximo 5MB
                if ($_FILES['fotos']['size'][$key] > 5 * 1024 * 1024) {
                    $errores['fotos'] = "Cada imagen debe pesar como máximo 5MB.";
                    break;
                }
            
            }
        }
    } elseif ($modo === "editar") {
        // En editar, sólo validar si sube nuevas fotos
        if (!empty($_FILES['fotos']['name'][0])) {
            $permitidas = ['jpg','jpeg','png','webp'];
            foreach ($_FILES['fotos']['name'] as $key => $name) {
                $ext = strtolower(pathinfo($name, PATHINFO_EXTENSION));
                if (!in_array($ext, $permitidas)) {
                    $errores['fotos'] = "Solo se permiten imágenes JPG, JPEG, PNG, o WEBP.";
                    break;
                }
                if ($_FILES['fotos']['size'][$key] > 5 * 1024 * 1024) {
                    $errores['fotos'] = "Cada imagen debe pesar como máximo 5MB.";
                    break;
                }
            }
        }
    }


    // Si hay errores → Recargar formulario
    if (!empty($errores)) {
        // Guardamos lo que puso el usuario
         $old = [
            'titulo' => $_POST['titulo'] ?? '',
            'descripcion' => $_POST['descripcion'] ?? '',
            'fecha_realizacion' => $_POST['fecha_realizacion'] ?? '',
            'oficio1' => $_POST['oficio1'] ?? '',// Esto asegura que "otro" quede seleccionado
            'nuevo_oficio' => $_POST['nuevo_oficio'] ?? '',
            'descripcion_categoria' => $_POST['descripcion_categoria'] ?? '',
            'nombre_oficial' => $_POST['nombre_oficial'] ?? '',
            'telefono_oficial' => $_POST['telefono_oficial'] ?? '',
            'email_oficial' => $_POST['email_oficial'] ?? ''
        ];
        
        $_SESSION['errores'] = $errores;
        $_SESSION['old'] = $old;
        header("Location: publicar_trabajos.php");
        exit;
    }

    // --- SI ELIGE “OTRO”: insertar nueva categoría y obtener su ID ---
    if ($oficio_id === "otro") {
        $stmt = $conn->prepare("INSERT INTO oficios (nombre, descripcion) VALUES (?, ?)");
        $stmt->bind_param("ss", $nuevo_oficio, $descripcion_categoria);
        $stmt->execute();
        $oficio_id = $stmt->insert_id; // Usamos este ID recién creado

        // Insertar oficial relacionado al nuevo oficio
        $stmt2 = $conn->prepare("INSERT INTO personal (nombre, telefono,email, oficio_id) VALUES (?, ?, ?, ?)");
        $stmt2->bind_param("sssi", $nombre_oficial, $telefono_oficial,$email_oficial, $oficio_id);
        $stmt2->execute();
    }

    // Si NO hay errores → Guardar imágenes

    $archivosSubidos = [];

    if (!empty($_FILES['fotos']['tmp_name'][0])) {
        foreach ($_FILES['fotos']['tmp_name'] as $key => $tmp_name) {
            if ($_FILES['fotos']['error'][$key] === 0) {
                $ext = strtolower(pathinfo($_FILES['fotos']['name'][$key], PATHINFO_EXTENSION));
                $nombreArchivo = uniqid("trab_") . "." . $ext;
                $rutaDestino = $upload_dir . $nombreArchivo;
                if (move_uploaded_file($tmp_name, $rutaDestino)) {
                    $archivosSubidos[] = $nombreArchivo; // Guardamos solo el nombre
                }
            }
        }
    }

    /* $archivosText = implode(", ", $archivosSubidos); */
    // Combinar fotos viejas con nuevas
    $archivosFinales = array_merge($fotosActuales, $archivosSubidos);
    // Eliminar duplicados por si acaso
    $archivosFinales = array_unique($archivosFinales);
    // Convertir a texto
    $archivosText = implode(", ", $archivosFinales);

     // ===== CREAR O MODIFICAR SEGÚN MODO =====
    if ($modo === "editar") {
        $sql = "UPDATE trabajos 
                SET titulo=?, descripcion=?, fecha_realizacion=?, archivos=?, oficio_id=?
                WHERE id_trabajo=?";
        $stmt = mysqli_prepare($conn, $sql);
        mysqli_stmt_bind_param($stmt, "ssssii",
            $titulo, $descripcion, $fecha_realizacion, $archivosText, $oficio_id,$id 
        );
        mysqli_stmt_execute($stmt);
        header("Location: index.php?modal=Modificado#nuestrosOficios");
        exit;
    } else {
    // Guardamos en la base de datos
    $sql = "INSERT INTO trabajos (titulo, descripcion, fecha_realizacion, archivos, oficio_id) 
            VALUES (?, ?, ?, ?, ?)";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("ssssi", $titulo, $descripcion, $fecha_realizacion, $archivosText, $oficio_id);
    $stmt->execute();
    

    // Redirigir con modal de éxito
    header("Location: index.php?modal=Trabajo#nuestrosOficios");
    exit;
    }
}


?>

<?php include 'header.php'; ?>
<div class="page-wrapper d-flex flex-column min-vh-100">   
<main class="flex-fill pt-header"> 
<div class="container convocatorias-container pb-5" style="padding-top:140px " >
  <h2 class="text-center titulo-seccion mb-5 "> <?= $modo === "editar" ? "Modificar trabajo realizado" : "Publicar trabajo realizado" ?></h2>
  
<!-- <form method="post" enctype="multipart/form-data" action="publicar_trabajos.php<?= ($modo === 'editar') ? '?editar='.$trabajo['id_trabajo'] : '' ?>"> -->
<form method="post" enctype="multipart/form-data" action="publicar_trabajos.php<?= ($modo === 'editar') ? '?editar='.$id : '' ?>">
    <h2 class="text-center  mb-4">Datos del trabajo</h2>  
    <p>
        <label>Título:</label>
        <input type="text" name="titulo" value="<?= htmlspecialchars($trabajo['titulo'] ?? $old['titulo'] ?? '') ?>" placeholder="Ej:Cambio de flexible en calefón"required>
        <?php if(isset($errores['titulo'])): ?><p style="color:red;"><?= $errores['titulo'] ?></p><?php endif; ?>
    </p>
    <p>
        <label for="descripcion" >Descripción:</label>
        <!-- <textarea name="descripcion" rows="8" minlength="10" required><?= htmlspecialchars($valorTextarea) ?></textarea> -->
        <textarea name="descripcion" rows="8" minlength="10" required><?= htmlspecialchars($trabajo['descripcion'] ?? $old['descripcion'] ?? htmlspecialchars($valorTextarea)) ?></textarea>
        <?php if(isset($errores['descripcion'])): ?><p style="color:red;"><?= $errores['descripcion'] ?></p><?php endif; ?>
    </p>
    <p>
        <label>Fecha de finalización:</label>
        <input type="date" name="fecha_realizacion" value="<?= htmlspecialchars($trabajo['fecha_realizacion'] ?? $old['fecha_realizacion'] ?? '') ?>" max="<?= date('Y-m-d'); ?>" required>
        <?php if(isset($errores['fecha_realizacion'])): ?><p style="color:red;"><?= $errores['fecha_realizacion'] ?></p><?php endif; ?>
    </p>
    <p>
    <label>Oficio:</label>
    <select name="oficio1" id="oficio1" required onchange="mostrarOtro1()">
        <option value="">Seleccione...</option>

        <?php foreach ($oficios as $of): ?>
            <option value="<?= $of['id'] ?>" <?= ($valorOficio === (string)$of['id']) ? 'selected' : '' ?>>
            <?= htmlspecialchars($of['nombre']) ?>
        </option>
        <?php endforeach; ?>

        <option value="otro" <?= ($valorOficio === 'otro' || ($modo === "editar" && !in_array((int)$valorOficio, array_column($oficios, 'id')))) ? 'selected' : '' ?>>Otro
        </option>
    </select>

    <div id="campoOtro1" style="display:none; margin-top:10px;">
        <select name="nuevo_oficio" id="nuevo_oficio" onchange="cargarDescripcionPredefinida()">
            <option value="">Seleccione nueva categoria...</option>

            <?php foreach ($otrasCategorias as $cat): ?>
                <?php if (!in_array($cat, $categoriasExistentes)): ?>
                    <option value="<?= htmlspecialchars($cat) ?>"
                        <?= ($old['nuevo_oficio'] ?? '') == $cat ? 'selected' : '' ?>>
                        <?= htmlspecialchars($cat) ?>
                    </option>
                <?php endif; ?>
            <?php endforeach; ?>
        </select>

        <label for="descripcion_categoria">Descripción de la nueva categoría:</label>
        <textarea name="descripcion_categoria" id="descripcion_categoria" rows="4" minlength="15"
            placeholder="Se completará automáticamente al seleccionar una categoría..." 
            required readonly><?= $old['descripcion_categoria'] ?? '' ?></textarea>
        
        <label for="nombre_oficial">Nombre del oficial:</label>
        <input type="text" name="nombre_oficial" id="nombre_oficial" value="<?= $old['nombre_oficial'] ?? '' ?>">
        <?php if(isset($errores['nombre_oficial'])): ?><p style="color:red;"><?= $errores['nombre_oficial'] ?></p><?php endif; ?>
        
        <label for="telefono_oficial">Teléfono del oficial:</label>
        <input type="text" name="telefono_oficial" id="telefono_oficial" value="<?= $old['telefono_oficial'] ?? '' ?>" placeholder="Ej: 266XXXXXXX (sin 0 ni 15)"  maxlength="10">
        <?php if(isset($errores['telefono_oficial'])): ?><p style="color:red;"><?= $errores['telefono_oficial'] ?></p><?php endif; ?>
        
        <label for="email_oficial">Email del oficial:</label>
        <input type="email" name="email_oficial" id="email_oficial" value="<?= $old['email_oficial'] ?? '' ?>">

        <?php if(isset($errores['nuevo_oficio'])): ?>
            <p style="color:red;"><?= $errores['nuevo_oficio'] ?></p>
        <?php endif; ?>
    </div>

    </p>
    <p>
        <label><?= ($modo === "editar") ? "Adicionar más fotos:" : "Fotos del trabajo:" ?></label>
        <input type="file" name="fotos[]" multiple accept="image/*" <?= ($modo === "editar") ? "" : "required" ?>>
        <!-- <input type="file" name="fotos[]" multiple accept="image/*" required> -->
        <?php if(isset($errores['fotos'])): ?> <p style="color:red;"><?= $errores['fotos'] ?></p> <?php endif; ?> 
            <!--  ---------------------------------------------------- -->
    </p>
    <?php if ($modo === "editar"): ?>
    <p>
        <label>Fotos actuales (click en ❌ para eliminar):</label>
         <div id="fotos-actuales">
            <?php foreach (explode(", ", $trabajo['archivos']) as $foto): 
                if (trim($foto) === "") continue;
            ?>
            <div class="foto-edit">
                <img src="trabajos/<?= $foto ?>" alt="">
                <button type="button" class="btn-delete-foto" onclick="eliminarFoto('<?= $foto ?>')">❌</button>
            </div>
            <?php endforeach; ?>
        </div>
    </p>
    <?php endif; ?>

    

    <p>
        <button class="btn-trabajo" type="submit"><?= $modo === "editar" ? "Guardar Cambios" : "Publicar trabajo" ?></button>
        <a href="index.php" class="btn-cancelar">Cancelar</a>
    </p>
</form>
<form id="formEliminarFoto" method="POST" action="eliminar_foto.php" style="display:none;">
    <input type="hidden" name="id_trabajo" value="<?= $trabajo['id_trabajo'] ?>">
    <input type="hidden" name="foto" id="fotoAEliminar">
</form>
</div>
<!-- <a href="index.php"> Volver a inicio</a> -->
<?php include 'modales.php'; ?>
</main>
<?php include 'footer.php'; ?>
</div>