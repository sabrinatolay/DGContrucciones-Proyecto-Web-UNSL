<?php

session_start();
if (!isset($_SESSION['usuario'])) {
    header("Location: login.php");
    exit;
}

require_once 'conexion.php';


// --- FILTROS ---
$estado = $_GET['estado'] ?? '';
$cliente = $_GET['cliente'] ?? '';

// Base de consulta
$sql = "SELECT s.id, s.titulo, s.oficios, s.fecha_finalizacion, s.estado,
               c.nombre, c.apellido, c.telefono, c.email
        FROM solicitudes s
        JOIN clientes c ON s.id_cliente = c.id";

$where = [];

// Filtro por estado (si seleccionó uno)
if ($estado !== '') {
    $where[] = "s.estado = '" . $conn->real_escape_string($estado) . "'";
}

// Filtro por cliente (sin distinguir mayúsculas / minúsculas)
if ($cliente !== '') {
    $cliente = strtolower($conn->real_escape_string($cliente));
    $where[] = "(LOWER(c.nombre) LIKE '%$cliente%' OR LOWER(c.apellido) LIKE '%$cliente%')";
}

// Si hay filtros, agregamos WHERE
if ($where) {
    $sql .= " WHERE " . implode(" AND ", $where);
}

$sql .= " ORDER BY s.fecha_solicitud DESC";

$res = mysqli_query($conn, $sql);

if (!$res) {
    echo "<p>Error en la consulta: " . htmlspecialchars(mysqli_error($conn)) . "</p>";
    exit;
}
?>

<?php include 'header.php'; ?>
<div class="page-wrapper d-flex flex-column min-vh-100">   
<main class="flex-fill pt-header"> 
  
<div class="container convocatorias-container pb-5" style="padding-top:140px " >

<h2 class="text-center titulo-seccion mb-5 ">Solicitudes de trabajo</h2>


<form method="GET" action="listar_solicitudes.php" class="form-filtro" style="margin-bottom:15px;">
    <label>Estado:</label>
    <select name="estado" onchange="this.form.submit()">
        <option value="">Todos</option>
        <option value="pendiente" <?= ($_GET['estado'] ?? '')=='pendiente' ? 'selected':'' ?>>Pendiente</option>
        <option value="presupuestado" <?= ($_GET['estado'] ?? '')=='presupuestado' ? 'selected':'' ?>>Presupuestado</option>
        <option value="asignado" <?= ($_GET['estado'] ?? '')=='asignado' ? 'selected':'' ?>>Asignado</option>
        <option value="finalizado" <?= ($_GET['estado'] ?? '')=='finalizado' ? 'selected':'' ?>>Finalizado</option> 
        <option value="calificada" <?= ($_GET['estado'] ?? '')=='calificada' ? 'selected':'' ?>>Calificada</option>   
    </select>

    <label>Cliente:</label>
    <input type="text" name="cliente" value="<?= htmlspecialchars($_GET['cliente'] ?? '') ?>" placeholder="Nombre del cliente">

    <button type="submit">Filtrar</button>
    <a href="listar_solicitudes.php" class="btn btn-secondary">Quitar filtros</a>
    
</form>
<div class="table-responsive">
<table border="1" cellpadding="8">
    <tr>
      <!-- <th>ID</th> -->
      <th>Cliente</th>
      <th>Título</th>
      <th>Oficios</th>
      <th>Fecha finalizacion</th>
      <th>Estado</th>
      <th>Acciones</th>
    </tr>
    <?php if (mysqli_num_rows($res) > 0): ?>
        <?php while ($row = mysqli_fetch_assoc($res)): ?>
        <tr>
        <!-- <td><?= htmlspecialchars($row['id']) ?></td> -->
        <td><?= htmlspecialchars($row['nombre'] . ' ' . $row['apellido']) ?></td>
        <td><?= htmlspecialchars($row['titulo']) ?></td>
        <td><?= htmlspecialchars($row['oficios']) ?></td>
        <td><?= htmlspecialchars($row['fecha_finalizacion']) ?></td>
        <td><?= htmlspecialchars($row['estado']) ?></td>
        <td>
            <a href="ver_solicitud.php?id=<?= $row['id'] ?>">Ver</a>
            
            <?php
            // Generar link de WhatsApp 
            $telefono = preg_replace('/\D+/', '', $row['telefono']); // deja solo números
            if ($telefono) {
                $texto = rawurlencode(
                    "Hola " . $row['nombre'] . ",\n\n Somos DG soluciones nos contactamos para: "
                );
                echo '<a target="_blank" href="https://wa.me/' . $telefono . '?text=' . $texto . '">WhatsApp</a>';
            } else {
                echo 'WhatsApp';
            }
            ?>
            
            <?php if ($row['estado'] == 'presupuestado'): ?>
                <a href="asignar_trabajo.php?id=<?= $row['id'] ?>">Asignar</a>
            <?php elseif ($row['estado'] === 'asignado'): ?>
                <span class="asignado">Asignado</span>
            <?php else: ?>
                <span></span>
            <?php endif; ?>
            
            <?php if ($row['estado'] === 'asignado'): ?>
                <a href="finalizar_solicitud.php?id=<?= $row['id'] ?>">Finalizar</a>
            <?php elseif ($row['estado'] === 'finalizado'): ?>
                <span class="finalizado">Finalizado</span>
            <?php else: ?>
                <span></span>
            <?php endif; ?>
             
            <?php if ($row['estado'] === 'calificada'): ?>
                <a class="calificada" href="listar_calificaciones.php">Calificación</a>
            <?php else: ?>
                <span></span>
            <?php endif; ?>
            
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

<!-- 
preg_replace('/\D+/', '', $row['telefono']): elimina todo lo que no sea un dígito (\D significa “no dígito”).WhatsApp no acepta espacios, guiones o paréntesis.
rawurlencode(): asegura que cualquier valor extraño (espacios, acentos, símbolos, barras, &, ?, etc.) 
 se transforme en una forma que la URL pueda entender. Reemplaza los espacios con %20 (más fiel al estándar actual).-->