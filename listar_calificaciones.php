<?php
require_once 'conexion.php';
session_start();

if (!isset($_SESSION['usuario'])) {
    header("Location: login.php");
    exit;
}

$filtro = $_GET['personal'] ?? '';
$filtro_puntaje = $_GET['puntuacion'] ?? '';

$sql = "SELECT c.*, p.nombre, o.nombre AS oficio
        FROM calificaciones c
        JOIN personal p ON c.personal_id = p.id
        JOIN oficios o ON p.oficio_id = o.id";

$where = [];

// Filtro por trabajador
if ($filtro !== '') {
    $where[] = "p.id = " . intval($filtro);
}

// Filtro por puntuación
if ($filtro_puntaje === 'bajas') {
    $where[] = "c.puntuacion <= 3";
} elseif ($filtro_puntaje === 'altas') {
    $where[] = "c.puntuacion >= 4";
}

// Si hay filtros, los unimos con AND
if (!empty($where)) {
    $sql .= " WHERE " . implode(" AND ", $where);
}

$sql .= " ORDER BY c.fecha_calificacion DESC";

$res = mysqli_query($conn, $sql);
?>

<?php include 'header.php'; ?>
<div class="page-wrapper d-flex flex-column min-vh-100">   
<main class="flex-fill pt-header"> 
  
<div class="container convocatorias-container pb-5" style="padding-top:140px " >
<h2 class="text-center  mb-5 ">Consultar Calificaciones</h2>

<form method="get" class="form-filtro" style="margin-bottom: 15px;">
  <label>Filtrar por trabajador:</label>
  <select name="personal" onchange="this.form.submit()">
    <option value="">Todos</option>
    <?php
    $persons = mysqli_query($conn, "SELECT id, nombre FROM personal");
    while ($pp = mysqli_fetch_assoc($persons)):
    ?>
      <option value="<?= $pp['id'] ?>" <?= $filtro == $pp['id'] ? 'selected' : '' ?>>
        <?= $pp['nombre'] ?>
      </option>
    <?php endwhile; ?>
  </select>
  <label>Filtrar por calificación:</label>
  <select name="puntuacion" onchange="this.form.submit()">
    <option value="">Todas</option>
    <option value="bajas" <?= ($filtro_puntaje == 'bajas') ? 'selected' : '' ?>>Bajas (≤ 3)</option>
    <option value="altas" <?= ($filtro_puntaje == 'altas') ? 'selected' : '' ?>>Altas (4 - 5)</option>
  </select>
    <a href="listar_calificaciones.php" class="btn btn-secondary">Quitar filtros</a>
 
</form>
<div class="table-responsive">
<table border="1" cellpadding="5">
<tr>
  <th>Trabajador</th>
  <th>Oficio</th>
  <th>Puntuación</th>
  <th>Comentario</th>
  <th>Fecha</th>
</tr>
<?php if (mysqli_num_rows($res) > 0): ?>
  <?php while ($row = mysqli_fetch_assoc($res)) : ?>
  <tr>
    <td ><?= $row['nombre'] ?></td>
    <td><?= $row['oficio'] ?></td>
    <td><?= $row['puntuacion'] ?></td>
    <td><?= $row['comentario'] ?></td>
    <td><?= $row['fecha_calificacion'] ?></td>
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
