<?php
session_start();
if (!isset($_SESSION['usuario'])) {
    header("Location: login.php");
    exit;
}
require_once 'conexion.php';

// Tomamos el ID que llega por GET
$id = $_GET['id'] ?? null;


// Consulta la solicitud junto con los datos del cliente
$sql = "SELECT s.id, s.titulo, s.descripcion, s.oficios, s.fecha_finalizacion, s.estado, s.archivos,
               c.nombre, c.apellido, c.direccion, c.telefono, c.email
        FROM solicitudes s
        JOIN clientes c ON s.id_cliente = c.id
        WHERE s.id = ?";

$stmt = mysqli_prepare($conn, $sql);
mysqli_stmt_bind_param($stmt, "i", $id);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);

$solicitud = mysqli_fetch_assoc($result);

if (!$solicitud) {
    echo "Solicitud no encontrada";
    exit;
}

// Convertimos oficios en array
$oficiosArray = !empty($solicitud['oficios']) ? array_map('trim', explode(',', $solicitud['oficios'])) : [];

// Convertimos archivos en array
$archivosArray = [];
if (!empty($solicitud['archivos'])) {
    $archivosArray = array_map('trim', explode(',', $solicitud['archivos']));
}

// 🔹 Consulta del personal asignado
$sqlAsignaciones = "SELECT p.nombre, o.nombre AS oficio
                    FROM solicitud_personal sp
                    JOIN personal p ON sp.personal_id = p.id
                    JOIN oficios o ON p.oficio_id = o.id
                    WHERE sp.solicitud_id = ?";
$stmtA = mysqli_prepare($conn, $sqlAsignaciones);
mysqli_stmt_bind_param($stmtA, "i", $id);
mysqli_stmt_execute($stmtA);
$resA = mysqli_stmt_get_result($stmtA);
$trabajadoresAsignados = mysqli_fetch_all($resA, MYSQLI_ASSOC);


?>
<?php include 'header.php'; ?>
<div class="page-wrapper d-flex flex-column min-vh-100">   
<main class="flex-fill pt-header"> 
   
<div class="container detalle-solicitud" style="padding-top:140px;" >
<h2 class="text-center titulo-seccion mb-5 ">Detalle de la solicitud de trabajo #<?= htmlspecialchars($solicitud["id"])?></h2>
<div class="detalle-grid">
    <!-- Columna izquierda: Datos cliente + detalle -->
    <div class="detalle-left">

        <h3 class="detalle-h">Datos del cliente</h3>
        <p><strong>Nombre:</strong> <?= htmlspecialchars($solicitud["nombre"] . " " . $solicitud["apellido"]) ?></p>
        <p><strong>Dirección:</strong> <?= htmlspecialchars($solicitud["direccion"]) ?></p>
        <p><strong>Teléfono:</strong> <?= htmlspecialchars($solicitud["telefono"]) ?></p>
        <p><strong>Email:</strong> <?= htmlspecialchars($solicitud["email"]) ?></p>
        <br>
        <h3 class="detalle-h">Datos de la solicitud</h3>
        <p><strong>Título:</strong> <?= htmlspecialchars($solicitud["titulo"]) ?></p>
        <p><strong>Descripción:</strong> <?= htmlspecialchars($solicitud["descripcion"]) ?></p>
        <p><strong>Oficios requeridos:</strong> <?= implode(", ", $oficiosArray) ?></p>
        <p><strong>Fecha de finalización:</strong> <?= htmlspecialchars($solicitud["fecha_finalizacion"]) ?></p>
        <p><strong>Estado:</strong> <?= htmlspecialchars($solicitud["estado"]) ?></p>

        <?php if ($solicitud['estado'] === 'presupuestado'): ?>
            <a href="asignar_trabajo.php?id=<?= urlencode($solicitud['id']) ?>" class="btn-detalle">Asignar personal</a>
        <?php endif; ?>

        <br>

        <?php if ($solicitud['estado'] === 'pendiente'): ?>
            <a href="presupuestar.php?id=<?= urlencode($solicitud['id']) ?>" class="btn-detalle">Presupuestar</a>
        <?php endif; ?>
        <br>
        <a href="listar_solicitudes.php" class="btn-detalle"> Volver al listado</a>
    </div>
    <!-- Columna derecha: Archivos + personal asignado -->
    <div class="detalle-right">
        <h3 class="detalle-h">Archivos adjuntos</h3>
        <?php if (!empty($archivosArray)): ?>
            <div class="archivos-grid">
                <?php foreach ($archivosArray as $archivo): ?>
                    <div class="archivo-item">

                        <?php if (preg_match('/\.(jpg|jpeg|png|gif)$/i', $archivo)): ?>
                            <img src="<?= htmlspecialchars($archivo) ?>" alt="Archivo" width="150" class="archivo-img" onclick="abrirModal(this.src)">
                        <?php elseif (preg_match('/\.(mp4|avi|mov)$/i', $archivo)): ?>
                            <?php
                            $ext = strtolower(pathinfo($archivo, PATHINFO_EXTENSION));
                            $type = '';
                            if ($ext === 'mp4') $type = 'video/mp4';
                            elseif ($ext === 'avi') $type = 'video/x-msvideo';
                            elseif ($ext === 'mov') $type = 'video/quicktime';
                            ?>
                            <video width="220" controls>
                                <source src="<?= htmlspecialchars($archivo) ?>" type="<?= $type ?>">
                                Tu navegador no soporta videos.
                            </video><br>
                        <?php endif; ?>
                        <p class="archivo-nombre"><a href="<?= htmlspecialchars($archivo) ?>" target="_blank"><?= basename($archivo) ?></a></p>
                    </div>
                <?php endforeach; ?>
            </div>
            <?php else: ?>
                <p>No se adjuntaron archivos.</p>
            <?php endif; ?>

            <br><h3 class="detalle-h">Personal asignado</h3><br>
            <?php

            if (count($trabajadoresAsignados) > 0): ?>
                <ul class="personal-asignado">
                <?php foreach ($trabajadoresAsignados as $t): ?>
                    <li><?= htmlspecialchars($t['nombre'] . " - " . $t['oficio']) ?></li>
                <?php endforeach; ?>
                </ul>
            <?php else: ?>
                <p>Aún no se ha asignado personal a esta solicitud.</p>
            <?php endif; ?>
        </div>
    </div>       
</div>

<!-- MODAL para agrandar imagen -->
<div id="modalImagen" class="modal-img" onclick="cerrarModal(event)">
    <!-- Contenedor del contenido del modal -->
    <div class="modal-content" onclick="event.stopPropagation()"> 
        <!-- Botón de cierre -->
        <span class="modal-close" onclick="cerrarModal()">&times;</span>
        <!-- Flechas -->
        <span class="modal-arrow left" onclick="cambiarModal(-1)">&#10094;</span>
        <span class="modal-arrow right" onclick="cambiarModal(1)">&#10095;</span>
        <!-- Imagen -->
        <img id="modalImagenSrc">
    </div>
</div>
<!-- <a href="index.php"> Volver a inicio</a> -->
</main>
<?php include 'footer.php'; ?>
</div>