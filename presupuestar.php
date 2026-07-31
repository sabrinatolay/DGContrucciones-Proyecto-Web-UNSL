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
$sql = "SELECT s.id, s.titulo, s.descripcion, s.oficios, s.fecha_finalizacion, s.estado, s.archivos, s.presupuesto, s.prioridad, s.color,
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

// Convertimos oficios y archivos en array
$oficiosArray = !empty($solicitud['oficios']) ? array_map('trim', explode(',', $solicitud['oficios'])) : [];
$archivosArray = [];
if (!empty($solicitud['archivos'])) {
    $archivosArray = array_map('trim', explode(',', $solicitud['archivos']));
}

// Si se envía el formulario
if (isset($_POST['enviar_presupuesto'])) {
    $presupuesto = $_POST['presupuesto'] ?? '';
    $prioridad = $_POST['prioridad'] ?? 'normal';
    $fecha_estim = $_POST['fecha_estim'] ?? '';
    $fecha_formateada = date("d-m-Y", strtotime($fecha_estim));
    
    // Definir color según prioridad
    $color = '#5fee42';
    if ($prioridad === 'baja') $color = '#f0ed49';
    elseif ($prioridad === 'alta') $color = '#f04949';

    // Actualizamos la tabla
    $sqlUpd = "UPDATE solicitudes SET estado='Presupuestado', presupuesto=?, prioridad=?, fecha_finalizacion=?, color=? WHERE id=?";
    $stmtUpd = mysqli_prepare($conn, $sqlUpd);
    mysqli_stmt_bind_param($stmtUpd, "ssssi", $presupuesto, $prioridad, $fecha_estim, $color, $id);
    mysqli_stmt_execute($stmtUpd);

    // Preparamos WhatsApp
    $telefono = preg_replace('/\D+/', '', $solicitud['telefono']);
    if ($telefono && $telefono[0] === '0') $telefono = substr($telefono, 1);
    $telefono = '54' . $telefono;
    $textoWhats = rawurlencode(
        "Hola {$solicitud['nombre']},\n\nSomos DG soluciones y hemos leido su solicitud.\nAcontinuacion le informaremos un presupuesto aproximado y fecha, si desea contactarnos para organizar una cita personal y hablar mejor esperaremos su mensaje.\n\nPresupuesto estimado para:" . $solicitud['titulo'] . "\nMonto:$".$presupuesto."\nFecha estimada de finalización: ".$fecha_formateada
    );

    // Redirigimos a WhatsApp
    /* header("Location: https://wa.me/$telefono?text=$textoWhats"); */
    // URL de WhatsApp ya formateada
    $whatsappURL = "https://wa.me/$telefono?text=$textoWhats";

    // Redirigir a index con parámetros
    header("Location: index.php?modal=Presupuesto&whatsapp=" . urlencode($whatsappURL));
    exit;
}
?>

<?php include 'header.php'; ?>
<div class="page-wrapper d-flex flex-column min-vh-100">
    
<main class="flex-fill pt-header"> 

<div class="container detalle-solicitud" style="padding-top:140px;" >
<h2 class="text-center titulo-seccion mb-5 " style="color: var(--dg-amarillo); font-weight: 700;">Presupuestar solicitud #<?= htmlspecialchars($solicitud['id']) ?></h2>
    <div class="detalle-grid">
        <!-- Columna izquierda: Datos cliente + detalle -->
        <div class="detalle-left">
            <h3 class="detalle-h">Datos del cliente</h3>
            <p><strong>Nombre:</strong> <?= htmlspecialchars($solicitud["nombre"] . " " . $solicitud["apellido"]) ?></p>
            <p><strong>Teléfono:</strong> <?= htmlspecialchars($solicitud["telefono"]) ?></p>

            <br><h3 class="detalle-h">Datos de la solicitud</h3>
            <p><strong>Título:</strong> <?= htmlspecialchars($solicitud["titulo"]) ?></p>
            <p><strong>Descripción:</strong> <?= htmlspecialchars($solicitud["descripcion"]) ?></p>

            <!-- <br><a href="ver_solicitud.php?id=<?= urlencode($id) ?>" class="btn-detalle">Volver al detalle</a> -->
            <button type="button" class="btn-cancelar" onclick="window.history.back()" >Regresar</button>
            <a href="listar_solicitudes.php" class="btn-detalle"> Regresar al listado</a>
        </div>
        <!-- Columna derecha: formulario -->
        <div class="detalle-right">
            <form method="post" style="margin-top:0px;margin-bottom:25px;">
                <label>Presupuesto: <input type="number" name="presupuesto" required></label>
                <label>Prioridad:
                    <select name="prioridad">
                        <option value="baja">Baja</option>
                        <option value="normal" selected>Normal</option>
                        <option value="alta">Alta</option>
                    </select>
                </label>
                <label>Fecha estimada de finalización: <input type="date" name="fecha_estim"  min="<?= date('Y-m-d') ?>" required></label>
                <button type="submit" name="enviar_presupuesto">Enviar presupuesto y WhatsApp</button>
                
            </form>
        </div>       
    </div>
</div>
</main>
<?php include 'footer.php'; ?>
</div>