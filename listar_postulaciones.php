<?php

session_start();
if (!isset($_SESSION['usuario'])) {
    header("Location: login.php");
    exit;
}

require_once 'conexion.php';

// --- FILTROS ---
$estado = $_GET['estado'] ?? '';
$convocatoria = $_GET['convocatoria'] ?? '';

// Base de consulta
$sql = "SELECT 
            p.id AS id_postulacion, 
            p.fecha_postulacion, 
            p.estado AS estado_postulacion,
            post.nombre, post.apellido, post.telefono, post.email,
            c.titulo AS titulo_convocatoria
        FROM postulaciones p
        JOIN postulantes post ON p.id_postulante = post.id
        JOIN convocatorias c ON p.id_convocatoria = c.id";

$where = [];

// Filtro por estado
if ($estado !== '') {
    $where[] = "p.estado = '" . $conn->real_escape_string($estado) . "'";
}

// Filtro por nombre/título de convocatoria (sin distinguir mayúsculas)
if ($convocatoria !== '') {
    $conv = strtolower($conn->real_escape_string($convocatoria));
    $where[] = "LOWER(c.titulo) LIKE '%$conv%'";
}

// Si hay filtros agregamos WHERE
if (!empty($where)) {
    $sql .= " WHERE " . implode(" AND ", $where);
}

$sql .= " ORDER BY p.fecha_postulacion DESC";

$res = mysqli_query($conn, $sql);
if (!$res) {
    die("Error en la consulta: " . mysqli_error($conn));
}
?>

<?php include 'header.php'; ?>
<div class="page-wrapper d-flex flex-column min-vh-100">   
<main class="flex-fill pt-header"> 
  
<div class="container convocatorias-container pb-5" style="padding-top:140px " >
<h2 class="text-center titulo-seccion mb-5 ">Postulaciones recibidas</h2>


<form method="GET" class="form-filtro" style="margin-bottom: 15px;">

   <label>Estado:</label>
    <select name="estado" onchange="this.form.submit()">
        <option value="">Todos</option>
        <option value="pendiente" <?= ($estado == 'pendiente') ? 'selected' : '' ?>>Pendiente</option>
        <option value="aceptado" <?= ($estado == 'aceptado') ? 'selected' : '' ?>>Aceptado</option>
        <option value="rechazado" <?= ($estado == 'rechazado') ? 'selected' : '' ?>>Rechazado</option>
    </select>

    &nbsp;&nbsp;

   <label>Cliente:</label>
    <input type="text" name="convocatoria" value="<?= htmlspecialchars($convocatoria) ?>">

    &nbsp;&nbsp;

    <button type="submit">Filtrar</button>
    <a href="listar_postulaciones.php" class="btn btn-secondary">Quitar filtros</a>

</form>
<div class="table-responsive">
<table border="1" cellpadding="8">
    <tr>
        <!-- <th>ID Postulación</th> -->
        <th>Convocatoria</th>
        <th>Postulante</th>
        <th>Teléfono</th>
        <th>Email</th>
        <th>Estado</th>
        <th>Acciones</th>
    </tr>

    <?php if (mysqli_num_rows($res) > 0): ?>
        <?php while ($row = mysqli_fetch_assoc($res)): ?>
        <tr>
            <!-- <td><?= htmlspecialchars($row['id_postulacion']) ?></td> -->
            <td><?= htmlspecialchars($row['titulo_convocatoria']) ?></td>
            <td><?= htmlspecialchars($row['nombre'] . ' ' . $row['apellido']) ?></td>
            <td><?= htmlspecialchars($row['telefono']) ?></td>
            <td><?= htmlspecialchars($row['email']) ?></td>
            <td><?= htmlspecialchars($row['estado_postulacion']) ?></td>
            <td>
                <a href="ver_postulacion.php?id=<?= $row['id_postulacion'] ?>">Ver</a> 
                <a href="gestionar_postulacion.php?id=<?= $row['id_postulacion'] ?>&accion=aceptar">Aceptar</a> 
                <a href="gestionar_postulacion.php?id=<?= $row['id_postulacion'] ?>&accion=rechazar" onclick="return confirm('¿Seguro que deseas rechazar esta postulación?');">Rechazar</a>
                <?php 
                    // Generar link de WhatsApp
                    $telefono = preg_replace('/\D+/', '', $row['telefono']);
                    if ($telefono) {
                        $texto = rawurlencode("Hola " . $row['nombre'] . ",\n\nQueremos comunicarnos sobre su postulación a la convocatoria '" . $row['titulo_convocatoria'] . "'.");
                        echo ' <a target="_blank" href="https://wa.me/' . $telefono . '?text=' . $texto . '">WhatsApp</a>';
                    }
                ?>
            </td>
        </tr>
        
        <?php endwhile; ?>
    <?php else: ?>
        <tr>
            <td colspan="7" style="text-align:center;">No hay resultados para mostrar</td>
        </tr>
    <?php endif; ?>
    
</table>
</div>
<div class="pt-4"><a class="btn-cancelar" href="index.php">Inicio</a></div>
</div>
</main>
<?php include 'footer.php'; ?>
</div>
