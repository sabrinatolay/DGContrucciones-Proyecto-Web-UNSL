<?php
require_once "conexion.php";
session_start();
setcookie("id_postulante", $id_postulante_generado, time() + (86400 * 365), "/");

$errores = $_SESSION['errores'] ?? [];
$old = $_SESSION['old'] ?? [];

// Limpiamos para que no se repitan al refrescar
unset($_SESSION['errores'], $_SESSION['old']);


if (!isset($_GET['id'])) {
    die("Convocatoria no especificada.");
}

$id_convocatoria = intval($_GET['id']);

// Traemos datos de la convocatoria
$sql = "SELECT * FROM convocatorias WHERE id = $id_convocatoria";
$result = $conn->query($sql);
$convocatoria = $result->fetch_assoc();

//para llenar select
$oficios_requeridos = $convocatoria['oficios_requeridos'] ?? '';

// Paso 1: separar por coma
$oficios_array = explode(',', $oficios_requeridos);

// Paso 2: limpiar espacios y quedarte solo con el nombre del oficio
$oficios_limpios = [];
foreach ($oficios_array as $item) {
    // eliminar espacios al inicio y final
    $item = trim($item);
    // eliminar el número y la "x " (por ejemplo "3 x Albañil" → "Albañil")
    $partes = explode('x', $item);
    if (isset($partes[1])) {
        $oficios_limpios[] = trim($partes[1]);
    }
}

if (!$convocatoria) {
    die("Convocatoria no encontrada.");
}
?>

<?php include 'header.php'; ?>  
<!-- <div class="container mt-4">  --> 
<div class="page-wrapper d-flex flex-column min-vh-100">   
<main class="flex-fill pt-header"> 
<div class="container convocatorias-container pb-5" style="padding-top:140px " >
  <h2 class="text-center titulo-seccion mb-5 ">Postularse a <?= htmlspecialchars($convocatoria['titulo']) ?></h2>
    <form action="guardar_postulacion.php" method="POST" enctype="multipart/form-data">
     <h2>Datos Postulante</h2>   
        <input type="hidden" name="convocatoria_id" value="<?= $id_convocatoria ?>">

        <!-- <div class="mb-3"> -->
            <label>Nombre:</label>
            <input type="text" name="nombre" value="<?= $old['nombre'] ?? '' ?>" placeholder="Ej: Juan" required>
            <p style="color:red;"><?= $errores['nombre'] ?? '' ?></p>
        <!-- </div> -->

       <!--  <div class="mb-3"> -->
            <label>Apellido:</label>
            <input type="text" name="apellido" value="<?= $old['apellido'] ?? '' ?>" placeholder="Ej: Perez" required>
            <p style="color:red;"><?= $errores['apellido'] ?? '' ?></p>
        <!-- </div>
 -->
        <!-- <div class="mb-3"> -->
            <label>Teléfono:</label>
            <input type="text" name="telefono" value="<?= $old['telefono'] ?? '' ?>" maxlength= "10" placeholder="Ej: 266XXXXXXX (sin 0 ni 15)" required>
            <p style="color:red;"><?= $errores['telefono'] ?? '' ?></p>
        <!-- </div> -->

        <!-- <div class="mb-3"> -->
            <label>Email:</label>
            <input type="email" name="email" value="<?= $old['email'] ?? '' ?>" placeholder="Ej: email@gmail.com" required><!-- class="form-control"  -->
            <p style="color:red;"><?= $errores['email'] ?? '' ?></p>
        <!-- </div> -->

        <!-- <div class="mb-3"> -->
            <label>Oficio / Profesión:</label>
            <select name="oficio" id="oficio" required>
                <option value="" <?= ($old['oficio'] ?? '') == '' ? 'selected' : '' ?>>Seleccione...</option>
                <?php foreach ($oficios_limpios as $oficio): ?>
                    <option value="<?= htmlspecialchars($oficio) ?>" 
                        <?= ($old['oficio'] ?? '') == $oficio ? 'selected' : '' ?>>
                        <?= htmlspecialchars($oficio) ?>
                    </option>
                <?php endforeach; ?>               
                <!-- <option value="Otro" <?= ($old['oficio'] ?? '') == 'Otro' ? 'selected' : '' ?>>Otro</option> -->
            </select>
            <p style="color:red;"><?= $_SESSION['errores']['oficio'] ?? '' ?></p>
        <!-- </div> -->

        <!-- <div  id="campoOtro" style="display: <?= ($old['oficio'] ?? '') == 'Otro' ? 'block' : 'none' ?>;">
            <label>Especifique profesión:</label><br>
            <input type="text" name="oficio_otro" value="<?= $old['oficio_otro'] ?? '' ?>">
            <p style="color:red;"><?= $errores['oficio_otro'] ?? '' ?></p>
        </div> --><!-- class="mb-3" -->

        <!-- <div class="mb-3"> -->
            <label>¿Matriculado?</label>
            <select name="matriculado" required>
                <option value="">Seleccione...</option>
                <option value="si" <?= (isset($old['matriculado']) && $old['matriculado']=="si") ? "selected" : "" ?>>Sí</option>
                <option value="no" <?= (isset($old['matriculado']) && $old['matriculado']=="no") ? "selected" : "" ?>>No</option>
            </select>
            <p style="color:red;"><?= $errores['matriculado'] ?? '' ?></p>
        <!-- </div> -->

        <!-- <div class="mb-3"> -->
            <label>Antecedentes Penales (PDF o imagen):</label>
            <input type="file" name="antecedentes" >
            <p style="color:red;"><?= $errores['antecedentes'] ?? '' ?></p>
        <!-- </div> -->

        <!-- <div class="mb-3"> -->
            <label>Experiencia / Habilidades:</label>
            <textarea name="experiencia" rows="4" placeholder="Ej: Enumere sus experiencias y/o habilidades, uno debajo de otro" required><?= $old['experiencia'] ?? '' ?></textarea>
            <p style="color:red;"><?= $errores['experiencia'] ?? '' ?></p>
        <!-- </div> -->

        <!-- <div class="mb-3"> -->
            <label>Fotos de trabajos (opcional):</label>
            <input type="file" name="fotos[]" accept="image/*" multiple>
            <p style="color:red;"><?= $errores['fotos'] ?? '' ?></p>
        <!-- </div> -->

        <button type="submit" class="btn-trabajo">Enviar postulación</button>
        <a href="index.php" class="btn-cancelar">Cancelar</a>
    </form>
    <!-- <a href="index.php"> Volver a inicio </a><br> -->
</div>
</main>
<?php include 'footer.php'; ?>
</div>