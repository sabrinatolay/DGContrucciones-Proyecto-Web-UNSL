<?php
session_start();
require_once 'conexion.php';

// Verificamos que esté logueado el admin
if (!isset($_SESSION['usuario'])) {
    header("Location: login.php");
    exit;
}

// 1️⃣ Verificar que venga el id de la solicitud
if (!isset($_GET['id'])) {
    echo "<p>ID de solicitud no especificado.</p>";
    exit;
}

$solicitud_id = intval($_GET['id']);

// 2️⃣ Obtener los datos de la solicitud
$sql = "SELECT s.id, s.titulo, s.oficios, s.estado, c.telefono,c.nombre AS  cliente_nombre, c.apellido AS cliente_apellido
        FROM solicitudes s
        JOIN clientes c ON s.id_cliente = c.id
        WHERE s.id = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $solicitud_id);
$stmt->execute();
$result = $stmt->get_result();
$solicitud = $result->fetch_assoc();

if (!$solicitud) {
    echo "<p>Solicitud no encontrada.</p>";
    exit;
}

// 3️⃣ Procesar envío del formulario
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!empty($_POST['trabajadores']&&$_POST['fecha_visita'])) {
        $trabajadores = $_POST['trabajadores'];
        $fecha_visita= $_POST['fecha_visita'] ?? '';
        
        // -------------------PARA WHASTAPP-----------------------------
        // Obtener nombres del personal asignado Para whatsapp
            $nombresAsignados = [];
            $queryNombre = $conn->prepare("SELECT nombre FROM personal WHERE id = ?");
            /* foreach ($trabajadores as $id_personal) { */
            foreach ($trabajadores as $index => $id_personal) {
                $queryNombre->bind_param("i", $id_personal);
                $queryNombre->execute();
                $resultado = $queryNombre->get_result()->fetch_assoc();
                if ($resultado) {
                    $nombresAsignados[] = $resultado['nombre'];
                }
            }

            // Convertir a texto legible (Ej: Juan, Pedro y Luis)
            $nombresTexto = implode(", ", $nombresAsignados);
        //-----------------------------------------------------------------------------
        
        // Insertar cada asignación en la tabla intermedia
        $insert = $conn->prepare("INSERT INTO solicitud_personal (solicitud_id, personal_id) VALUES (?, ?)");
        foreach ($trabajadores as $id_personal) {
            $insert->bind_param("ii", $solicitud_id, $id_personal);
            $insert->execute();
        }

        // Cambiar estado de la solicitud a "asignado"
        $update = $conn->prepare("UPDATE solicitudes SET estado = 'asignado' WHERE id = ?");
        $update->bind_param("i", $solicitud_id);
        $update->execute();


        
        
        // -------------------PARA mensaje WHASTAPP-----------------------------
        // Obtener teléfono
        $telefono = preg_replace('/\D+/', '', $solicitud['telefono']);
        if ($telefono && $telefono[0] === '0') $telefono = substr($telefono, 1);
        $telefono = '54' . $telefono;

        // Construir texto trabajador + fecha
        $lineas = [];
        /* foreach ($trabajadores as $id_personal) { */
        foreach ($trabajadores as $index => $id_personal) {

            // nombre ya lo obtenés arriba
            $nombre = $nombresAsignados[$index];

            // convertir fecha a formato d-m-Y
            $fecha_original = $fecha_visita[$index];
            $fecha_formateada = date("d-m-Y", strtotime($fecha_original));

            // agregar linea para Whatsapp
            $lineas[] = "$nombre : $fecha_formateada";
        }

        $detalleTrabajadores = implode(", ", $lineas);
        $textoWhats = rawurlencode(
            "Hola {$solicitud['cliente_nombre']},\n\n".
            "Somos DG Soluciones. Hemos asignado los siguientes trabajadores y fechas de su visita:\n".
            implode("\n", $lineas).
            "\n\nHorario a convenir. Quedamos atentos a su confirmación."
        );

        // Redirigimos a WhatsApp
        /* header("Location: https://wa.me/$telefono?text=$textoWhats"); */
        // URL de WhatsApp ya formateada
        $whatsappURL = "https://wa.me/$telefono?text=$textoWhats";

        // Redirigir a index con parámetros
        header("Location: index.php?modal=Asignacion&whatsapp=" . urlencode($whatsappURL));
        exit;
    } else {
        echo "<p>Debe seleccionar al menos un trabajador.</p>";
    }
}

// 4️⃣ Separar los oficios (ejemplo: "electricidad, plomeria")
$oficios = array_map('trim', explode(',', $solicitud['oficios']));

// 5️⃣ Generar selects dinámicos
?>

<?php include 'header.php'; ?>
<div class="page-wrapper d-flex flex-column min-vh-100">   
<main class="flex-fill pt-header"> 

<div class="container detalle-solicitud" style="padding-top:140px;" >
        <h2 class="text-center titulo-seccion  mb-5 " style="color: var(--dg-amarillo); font-weight: 700;">Asignar trabajador a la solicitud <?= htmlspecialchars($solicitud['titulo']) ?></h2>
    <div class="detalle-grid">
        <!-- Columna izquierda: Datos cliente + detalle -->
        <div class="detalle-left">
            <h3 class="detalle-h">Detalle de la solicitud</h3><br>
            <p><strong>Cliente:</strong> <?= htmlspecialchars($solicitud['cliente_nombre'] . ' ' . $solicitud['cliente_apellido']) ?></p>
            <p><strong>Título:</strong> <?= htmlspecialchars($solicitud['titulo']) ?></p>
            <p><strong>Oficio requerido/s:</strong> <?= htmlspecialchars($solicitud['oficios']) ?></p>
            <p><strong>Estado actual:</strong> <?= htmlspecialchars($solicitud['estado']) ?></p>
            <br>
            <!-- <a href="index.php" class="btn-detalle"> Inicio</a> -->
            <button type="button" class="btn-cancelar" onclick="window.history.back()">Cancelar</button>
        </div>
        <!-- Columna derecha: formulario -->
        <div class="detalle-right">
            <form method="post" style="margin-top:0px;margin-bottom:25px;">
            <?php
            foreach ($oficios as $oficio_nombre):
                // Buscar trabajadores de este oficio
                $sql_personal = "SELECT p.id, p.nombre 
                                FROM personal p
                                JOIN oficios o ON p.oficio_id = o.id
                                WHERE o.nombre = ?";
                $stmt2 = $conn->prepare($sql_personal);
                $stmt2->bind_param("s", $oficio_nombre);
                $stmt2->execute();
                $res2 = $stmt2->get_result();
            ?>
           
                <label><strong>Asignar trabajador de <?= htmlspecialchars($oficio_nombre) ?>:</strong></label>
                <select name="trabajadores[]" required>
                    <option value="">-- Seleccionar trabajador --</option>
                    <?php while ($p = $res2->fetch_assoc()): ?>
                        <option value="<?= $p['id'] ?>"><?= htmlspecialchars($p['nombre']) ?></option>
                    <?php endwhile; ?>
                </select>
                <br>
                <label>Fecha de visita: 
                <!-- <input type="date" name="fecha_visita"  min="<?= date('Y-m-d') ?>" required></label> -->
                <input type="date" name="fecha_visita[]" min="<?= date('Y-m-d') ?>" required><br>
            <?php endforeach; ?>

                <button type="submit">Asignar trabajador/es</button>
               
            </form>
        </div>        
    </div>
</div>
</main>
<?php include 'footer.php'; ?>
</div>