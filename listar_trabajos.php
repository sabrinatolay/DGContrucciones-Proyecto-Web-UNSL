<?php
session_start();
require_once 'conexion.php';

$oficio_id = $_GET['oficio'] ?? null;
if (!$oficio_id) {
    echo "Oficio no seleccionado.";
    exit;
}
// Obtener nombre del oficio
$sqlOficio = "SELECT nombre FROM oficios WHERE id = ?";
$stmtOficio = $conn->prepare($sqlOficio);
$stmtOficio->bind_param("i", $oficio_id);
$stmtOficio->execute();
$resultOficio = $stmtOficio->get_result();
$oficio = $resultOficio->fetch_assoc();

// Traemos trabajos de ese oficio con consulta preparada
$sql = "SELECT * FROM trabajos WHERE oficio_id = ? ORDER BY fecha_realizacion DESC";
$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $oficio_id);
$stmt->execute();
$result = $stmt->get_result();

$trabajos = $result->fetch_all(MYSQLI_ASSOC);
?>


<?php include 'header.php'; ?>
<div class="page-wrapper d-flex flex-column min-vh-100">   
<main class="flex-fill pt-header"> 

<div class="container trabajos-container" style="padding-top:140px;">
<a href="index.php#nuestrosOficios" class="btn-detalle" >Volver</a>
    <h2 class="text-center titulo-seccion mb-5" style="color: var(--dg-amarillo); font-weight:700;">
        Trabajos de <?= htmlspecialchars($oficio['nombre'] ?? 'Oficio seleccionado') ?>
    </h2>
    

    <?php if ($trabajos): ?>
        <div class="trabajos-wrapper">

        <?php foreach ($trabajos as $trabajo): ?>
            
            <div class="trabajo-card">

                <!-- TARJETA IZQUIERDA -->
                <div class="card-trabajo-left">
                    <div class="info-card">
                    <h3><?= htmlspecialchars($trabajo['titulo']) ?></h3>
                    <p class="descripcion" style="white-space: pre-wrap;"><?= htmlspecialchars($trabajo['descripcion']) ?></p>

                    <p style="color:white;"><strong>Fecha de realización:</strong>
                        <?= htmlspecialchars($trabajo['fecha_realizacion']) ?>
                    </p>
                    </div>
                    <?php if (isset($_SESSION['admin'])): ?>
                        <div class="botones-admin">
                            <a href="publicar_trabajos.php?editar=<?= $trabajo['id_trabajo'] ?>" class="btn-oficio btn-editar">Modificar</a>
                            <form class="form-eliminar " action="eliminar_trabajo.php" method="POST" style="display:inline;">
                                    <input type="hidden" name="id" value="<?= $trabajo['id_trabajo'] ?>">
                                    <button type="submit" class="btn-oficio btn-eliminar " onclick="return confirm('¿Seguro que deseas eliminar este trabajo?');">
                                        Eliminar
                                    </button>
                            </form>
    

                        </div>
                    <?php endif; ?>
                </div>
                

                <!-- CARRUSEL FOTOS FLOTANTES -->
                <div class="t-carousel-box" data-index="0">

                    <?php $archivosArray = array_map('trim', explode(',', $trabajo['archivos'])); ?>

                    <div class="t-carousel" data-index="0">

                        <?php foreach ($archivosArray as $i => $img): ?>
                        <div class="t-carousel-item <?= $i === 0 ? 'active' : '' ?>">
                            <!-- <div class="t-carousel-item"> -->
                              <!--   <img 
                                    src="trabajos/<?= htmlspecialchars($img) ?>" 
                                    class="t-carousel-img"
                                    onclick="abrirModal(this.src)"> -->
                            <img 
                                src="trabajos/<?= htmlspecialchars($img) ?>" 
                                class="t-carousel-img"
                                onclick='abrirModal("trabajos/<?= htmlspecialchars($img) ?>", <?= $i ?>, <?= json_encode(array_map(fn($a) => "trabajos/".$a, $archivosArray)) ?>)'
                            >    
                        </div>
                        <?php endforeach; ?>

                    </div>
                

                    <!-- Flechas -->
                    <button class="t-arrow t-arrow-left" onclick="moverSlide(this, -1)">&#10094;</button>
                    <button class="t-arrow t-arrow-right" onclick="moverSlide(this, 1)">&#10095;</button>

                </div>

            </div>

        <?php endforeach; ?>

        </div>

    <?php else: ?>
        <p>No hay trabajos publicados para este oficio.</p>
    <?php endif; ?>

    <div><a href="index.php#nuestrosOficios" class="btn-detalle" >Volver</a></div>

</div>

<!-- MODAL -->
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

<?php include 'modales.php'; ?>
</main>
<?php include 'footer.php'; ?>
</div>