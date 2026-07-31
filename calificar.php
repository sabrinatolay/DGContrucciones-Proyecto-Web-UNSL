<?php
session_start();
require_once 'conexion.php';

// --- Validar ID o token ---
$solicitud_id = $_GET['solicitud'] ?? null;

if (!$solicitud_id) {
    echo "Solicitud no especificada.";
    exit;
}

// Obtener título del trabajo y nombre del solicitante
$sql_info = "SELECT s.titulo, c.nombre, c.apellido 
             FROM solicitudes s
             JOIN clientes c ON s.id_cliente = c.id
             WHERE s.id = ?";
$stmt_info = mysqli_prepare($conn, $sql_info);
mysqli_stmt_bind_param($stmt_info, "i", $solicitud_id);
mysqli_stmt_execute($stmt_info);
$res_info = mysqli_stmt_get_result($stmt_info);
$info_solicitud = mysqli_fetch_assoc($res_info);

//PROCESO DE CALIFICACION

// --- Verificar si ya fue calificada ---
$sql_check = "SELECT COUNT(*) AS total FROM calificaciones WHERE solicitud_id = ?";
$stmt_check = mysqli_prepare($conn, $sql_check);
mysqli_stmt_bind_param($stmt_check, "i", $solicitud_id);
mysqli_stmt_execute($stmt_check);
$res_check = mysqli_stmt_get_result($stmt_check);
$row_check = mysqli_fetch_assoc($res_check);

if ($row_check['total'] > 0) {
    /* echo "<p>✅ Usted ya calificó este trabajo anteriormente. ¡Gracias por su valoración!</p>"; */
    header("Location: index.php?modal=YaCalificado");
    exit;
}

// --- Obtener los trabajadores asignados ---
$sql = "SELECT p.id AS personal_id, p.nombre, o.nombre AS oficio
        FROM solicitud_personal sp
        JOIN personal p ON sp.personal_id = p.id
        JOIN oficios o ON p.oficio_id = o.id
        WHERE sp.solicitud_id = ?";

$stmt = mysqli_prepare($conn, $sql);
mysqli_stmt_bind_param($stmt, "i", $solicitud_id);
mysqli_stmt_execute($stmt);
$res = mysqli_stmt_get_result($stmt);

$trabajadores = mysqli_fetch_all($res, MYSQLI_ASSOC);

if (!$trabajadores) {
    echo "No hay trabajadores asignados para esta solicitud.";
    exit;
}

// --- Guardar calificaciones ---
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    foreach ($trabajadores as $trab) {
        $id_personal = $trab['personal_id'];
        $puntuacion = $_POST["puntuacion_$id_personal"] ?? null;
        $comentario = $_POST["comentario_$id_personal"] ?? '';

        if ($puntuacion) {
            $insert = "INSERT INTO calificaciones (solicitud_id, personal_id, puntuacion, comentario)
                       VALUES (?, ?, ?, ?)";
            $stmt2 = mysqli_prepare($conn, $insert);
            mysqli_stmt_bind_param($stmt2, "iiis", $solicitud_id, $id_personal, $puntuacion, $comentario);
            mysqli_stmt_execute($stmt2);
        }
    }

    // ✅ NUEVO: cambiar el estado de la solicitud a "calificada"
    $update = "UPDATE solicitudes SET estado = 'calificada' WHERE id = ?";
    $stmt3 = mysqli_prepare($conn, $update);
    mysqli_stmt_bind_param($stmt3, "i", $solicitud_id);
    mysqli_stmt_execute($stmt3);

   header("Location: index.php?modal=Gracias");

  exit;
}

?>

<?php include 'header.php'; ?>

<div class="page-wrapper d-flex flex-column min-vh-100">   
<main class="flex-fill pt-header"> 
<div class="container convocatorias-container pb-5" style="padding-top:140px " >
<h2 class="text-center titulo-seccion mb-5 ">Calificación del trabajo: <?= htmlspecialchars($info_solicitud['titulo']) ?></h2>
<form method="post" >
 
 <h2>Hola, <?= htmlspecialchars($info_solicitud['nombre'] . ' ' . $info_solicitud['apellido']) ?></h2>
 <p style="margin: 10px;font-size:1.7rem;">Nos gustaria que califiques el desempeño de cada trabajador que participó en tu solicitud. Esto nos ayuda a mejorar personalmente.
  <strong>¡Tu opinion nos importa!</strong>. Muchas Gracias.</p>
  <?php foreach ($trabajadores as $trab): ?>

    <fieldset style="margin-bottom: 20px;">
      <legend style="font-size:1.6rem;"><?= htmlspecialchars($trab['nombre'] ) ?> (<?= htmlspecialchars($trab['oficio']) ?>)</legend>

      <legend class="legend-radio">Puntuación:</legend>
      <div class="radio-grupo">
        <?php for ($i = 1; $i <= 5; $i++): ?>
          <label class="radio-item">
          <?= $i ?><input type="radio" name="puntuacion_<?= $trab['personal_id'] ?>" value="<?= $i ?>" required>          </label>
        <?php endfor; ?>
      </div>
      <br>
      <legend class="legend-radio">Comentario:</legend>
      <textarea class="comentario_calificacion" name="comentario_<?= $trab['personal_id'] ?>" rows="3" cols="40" placeholder="Comentar nos permite conocer su experiencia y crecer como empresa" minlength="8" maxlength="150"></textarea>
      <span class="contador">150</span> caracteres restantes
    </fieldset>

  <?php endforeach; ?>
  

  <button type="submit">Enviar calificaciones</button>
</form>
</div>
</main>
<?php include 'footer.php'; ?>
</div>