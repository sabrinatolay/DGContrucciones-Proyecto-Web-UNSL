<?php
session_start();
if (!isset($_SESSION['usuario'])) {
    header("Location: login.php");
    exit;
}

require_once 'conexion.php';

// Tomamos el ID de la postulación por GET
$id_postulacion = $_GET['id'] ?? null;
if (!$id_postulacion) {
    echo "Postulación no encontrada.";
    exit;
}

// Consulta la postulación junto con los datos del postulante y convocatoria
$sql = "SELECT p.id, p.fecha_postulacion, p.estado AS estado,
               post.nombre, post.apellido, post.telefono, post.email, post.oficio, post.matriculado, post.antecedentes, post.archivos AS archivos_postulante,post.experiencia,
               c.titulo AS titulo_convocatoria, c.descripcion AS descripcion_convocatoria
        FROM postulaciones p
        JOIN postulantes post ON p.id_postulante = post.id
        JOIN convocatorias c ON p.id_convocatoria = c.id
        WHERE p.id = ?";

$stmt = mysqli_prepare($conn, $sql);
mysqli_stmt_bind_param($stmt, "i", $id_postulacion);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);
$postulacion = mysqli_fetch_assoc($result);

if (!$postulacion) {
    echo "Postulación no encontrada.";
    exit;
}

// Convertimos los archivos en array
$archivosArray = [];
if (!empty($postulacion['archivos_postulante'])) {
    $archivosArray = array_map('trim', explode(", ", $postulacion['archivos_postulante']));
}
?>

<?php include 'header.php'; ?>
<div class="page-wrapper d-flex flex-column min-vh-100">   
<main class="flex-fill pt-header"> 
    
<div class="container detalle-solicitud" style="padding-top:140px;" >
<h2 class="text-center titulo-seccion mb-5 ">Detalle de la postulación #<?= htmlspecialchars($postulacion['id']) ?></h2>
<div class="detalle-grid">
    <!-- Columna izquierda: Datos postulante + detalle -->
    <div class="detalle-left">
        <h3 class="detalle-h">Convocatoria</h3>
        <p><strong>Título:</strong> <?= htmlspecialchars($postulacion['titulo_convocatoria']) ?></p>
        <p><strong>Descripción:</strong> <?= htmlspecialchars($postulacion['descripcion_convocatoria']) ?></p><br>

        <h3 class="detalle-h">Datos del postulante</h3>
        <p><strong>Nombre:</strong> <?= htmlspecialchars($postulacion['nombre'] . ' ' . $postulacion['apellido']) ?></p>
        <p><strong>Teléfono:</strong> <?= htmlspecialchars($postulacion['telefono']) ?></p>
        <p><strong>Email:</strong> <?= htmlspecialchars($postulacion['email']) ?></p>
        <p><strong>Oficio:</strong> <?= htmlspecialchars($postulacion['oficio']) ?></p>
        <p><strong>Matriculado:</strong> <?= htmlspecialchars($postulacion['matriculado']) ?></p>
        <p><strong>Estado de la postulación:</strong> <?= htmlspecialchars($postulacion['estado']) ?></p>
        <p><strong>Fecha de postulación:</strong> <?= htmlspecialchars($postulacion['fecha_postulacion']) ?></p>
        <p><strong>Experiencia/Habilidades:</strong> <?= htmlspecialchars($postulacion['experiencia']) ?></p><br>
        <a href="listar_postulaciones.php" class="btn-detalle"> Volver al listado</a>
    </div>
    <!-- Columna derecha: Archivos -->
    <div class="detalle-right">
        <h3 class="detalle-h">Archivos del postulante</h3>

        <?php if (!empty($postulacion['antecedentes'])): ?>
            <p><strong>Antecedentes:</strong></p>
            <div class="archivos-grid">
                <div class="archivo-item">
                    <img src="pagina/pdf.png" alt="Foto" width="150" class="archivo-img" >
                    <p class="archivo-nombre"><a href="<?= htmlspecialchars($postulacion['antecedentes']) ?>" target="_blank">Ver archivo</a></p>
                </div>
            </div>
        <?php endif; ?>
        
        <?php if (!empty($archivosArray)): ?>
            <p ><strong>Fotos de trabajos:</strong></p>
            <div class="archivos-grid">   
                <?php foreach ($archivosArray as $archivo): ?>
                    <div class="archivo-item">
                        <img src="<?= htmlspecialchars($archivo) ?>" alt="Foto" width="150" class="archivo-img" onclick="abrirModal(this.src)">
                        <p class="archivo-nombre"><a href="<?= htmlspecialchars($archivo) ?>" target="_blank"><?= basename($archivo) ?></a></p>
                    </div>
                <?php endforeach; ?>
            </div>
        <?php else: ?>
            <p>No se subieron fotos.</p>
        <?php endif; ?>
    </div>
</div>
</div>
<!-- MODAL para agrandar imagen-->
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