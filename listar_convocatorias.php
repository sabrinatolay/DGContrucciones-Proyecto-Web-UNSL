<?php
session_start();
require_once 'conexion.php';


// --- FILTRO ---
$estado_filtro = $_GET['estado'] ?? '';

// Base de consulta
$sql = "SELECT id, titulo, descripcion, oficios_requeridos, requisitos, documentos_requeridos, cupos, 
               fecha_publicacion, fecha_cierre, estado 
        FROM convocatorias";

// Agregar filtro SOLO si tiene un valor real
if ($estado_filtro === 'Abierta' || $estado_filtro === 'Cerrada') {
    $sql .= " WHERE estado='" . $conn->real_escape_string($estado_filtro) . "'";
}

$sql .= " ORDER BY fecha_publicacion DESC";
$res = mysqli_query($conn, $sql);

if (!$res) {
    die("Error en la consulta: " . mysqli_error($conn));
}


$hoy = strtotime(date("Y-m-d"));
$convocatorias = [];

while ($row = mysqli_fetch_assoc($res)) {

    $fechaCierre = strtotime($row['fecha_cierre']);

    if ($fechaCierre !== false && $fechaCierre < $hoy && $row['estado'] === 'Abierta') {
        $idConv = (int)$row['id'];
        mysqli_query($conn,
            "UPDATE convocatorias SET estado='Cerrada' WHERE id=$idConv"
        );
        $row['estado'] = "Cerrada";
    }

    $convocatorias[] = $row;
}

?>

<?php include 'header.php'; ?>
<div class="page-wrapper d-flex flex-column min-vh-100">   
<main class="flex-fill pt-header"> 
  
<div class="container convocatorias-container pb-5" style="padding-top:140px " >
    <h2 class="text-center titulo-seccion mb-5 ">Convocatorias Publicadas</h2>

<!-- Formulario de filtro -->
    <form method="get" class="form-filtro" style="margin-bottom: 15px;">
        <label for="estado">Filtrar por estado:</label>
        <select id="estado" name="estado" onchange="this.form.submit()">
            <option value="">Todos</option>
            <option value="Abierta" <?= ($estado_filtro === 'Abierta') ? 'selected' : '' ?>>Abierta</option>
            <option value="Cerrada" <?= ($estado_filtro === 'Cerrada') ? 'selected' : '' ?>>Cerrada</option>
        </select>
        <a href="listar_convocatorias.php" class="btn btn-secondary">Quitar filtros</a>
    </form>

<?php if (mysqli_num_rows($res) > 0): ?>
  <div class="grid-convocatorias">
    <?php foreach ($convocatorias as $row): ?>
       <div class="card-oficio card-convocatoria">
                    <div class="bg-oficio" style="background-image: url('pagina/bg-convocatoria.jpg');"></div>

                    <div class="card-oficio-header text-center p-3" style="background: #e4b400 ; color: #000000ff;">
                        <h3 style="font-size:2.2rem;"><?= htmlspecialchars($row['titulo']) ?></h3>
                    </div>

                    <div class="card-oficio-body p-4" style="color:white;font-size:1.3rem;">
                        <p><strong>Descripción:</strong> <?= htmlspecialchars($row['descripcion']) ?></p>
                        <p><strong>Oficios requeridos:</strong> <?= nl2br(htmlspecialchars($row['oficios_requeridos'])) ?></p>
                        <p><strong>Requisitos:</strong> <?= nl2br(htmlspecialchars($row['requisitos'])) ?></p>
                        <p><strong>Documentacion requerida:</strong> <?= nl2br(htmlspecialchars($row['documentos_requeridos'])) ?></p>
                        <p><strong>Cupos totales:</strong> <?= htmlspecialchars($row['cupos']) ?></p>
                        <p><strong>Fecha de cierre:</strong> <?= htmlspecialchars($row['fecha_cierre']) ?></p>

                        <div class="estado-postulacion">
                            <span><strong>Estado:</strong> <?= htmlspecialchars($row['estado']) ?></span>
                        </div>

                        <div class="acciones-card pb-2">
                            <?php if (isset($_SESSION['admin'])): ?>
                                <a href="publicar_convocatoria.php?editar=<?= $row['id'] ?>" class="btn-oficio btn-editar" style="margin-right:20px;">Modificar</a>
                                <form class="form-eliminar " action="eliminar_convocatoria.php" method="POST" style="display:inline;">
                                    <input type="hidden" name="id" value="<?= $row['id'] ?>">
                                    <button type="submit" class="btn-oficio btn-eliminar " onclick="return confirm('¿Seguro que deseas eliminar esta convocatoria?');">
                                        Eliminar
                                    </button>
                                </form>
                                <?php elseif ($row['estado'] === 'Abierta'): ?>
                                <a href="postular.php?id=<?= $row['id'] ?>" class="btn-oficio">Postularse</a>
                                <?php else: ?>
                                    <span class="cerrada"> </span>
                                <?php endif; ?>
                            
                        </div>
                    </div>
                </div>
     
    <?php endforeach; ?>
        </div>
        
    <?php else: ?>
        <p class="text-center mt-5">No hay convocatorias publicadas.</p>
    <?php endif; ?>

    <?php if (isset($_SESSION['admin'])): ?>
        <div class="text-center mt-5 mb-5">
            <a href="publicar_convocatoria.php" class="btn btn-hero">Publicar nueva convocatoria</a>
        </div>
    <?php endif; ?>
  <div class="pt-4"><a class="btn-cancelar" href="index.php">Inicio</a></div>  
</div>


<?php include 'modales.php'; ?>
</main>
<?php include 'footer.php'; ?>
</div>
