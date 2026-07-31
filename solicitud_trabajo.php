
<?php
session_start();
$errores = $_SESSION['errores'] ?? [];
$old = $_SESSION['old'] ?? [];
unset($_SESSION['errores'], $_SESSION['old']);
require_once 'conexion.php';

// Traemos la lista de oficios
$oficiosRes = $conn->query("SELECT id, nombre FROM oficios");
$oficios = $oficiosRes->fetch_all(MYSQLI_ASSOC);
?>

<?php include 'header.php'; ?>
<div class="page-wrapper d-flex flex-column min-vh-100">   
<main class="flex-fill pt-header"> 
<div class="container convocatorias-container pb-5" style="padding-top:140px " >
  <h2 class="text-center titulo-seccion mb-5 ">Solicitar presupuesto</h2>
  <!-- Formulario para solicitar-->
  
  <form action="guardar_solicitud.php" method="post" enctype="multipart/form-data" >
  <h2>Datos del cliente</h2>  
    <!-- Datos del cliente -->
    <label for="nombre">Nombre:</label>
    <input type="text" id="nombre" name="nombre" value="<?= $old['nombre'] ?? '' ?>" placeholder="Ej: Juan" required>
    <?php if(isset($errores['nombre'])): ?><p style="color:red;"><?= $errores['nombre'] ?></p><?php endif; ?><br>

    <label for="apellido">Apellido:</label>
    <input type="text" id="apellido" name="apellido" value="<?= $old['apellido'] ?? '' ?>" placeholder="Ej: Pérez" required>
     <?php if(isset($errores['apellido'])): ?><p style="color:red;"><?= $errores['apellido'] ?></p><?php endif; ?><br>

    <label for="direccion">Dirección o barrio:</label>
    <input type="text" id="direccion" name="direccion" value="<?= $old['direccion'] ?? '' ?>" placeholder="Ej: Barrio Oeste / Calle X" required>
     <?php if(isset($errores['direccion'])): ?><p style="color:red;"><?= $errores['direccion'] ?></p><?php endif; ?><br>

    <label for="telefono">Teléfono:</label>
    <input type="tel" id="telefono" name="telefono" value="<?= $old['telefono'] ?? '' ?>" placeholder="Ej: 266XXXXXXX (sin 0 ni 15)"  maxlength="10" required>
    <?php if(isset($errores['telefono'])): ?><p style="color:red;"><?= $errores['telefono'] ?></p><?php endif; ?><br>

    <label for="email">Email:</label>
    <input type="email" id="email" name="email" value="<?= $old['email'] ?? '' ?>" placeholder="Ej: email@gmail.com (Opcional)">
    <?php if(isset($errores['email'])): ?><p style="color:red;"><?= $errores['email'] ?></p><?php endif; ?><br><br>

    <h2>Datos del trabajo que necesita</h2>

    <label for="titulo">Título del trabajo:</label>
    <input type="text" id="titulo" name="titulo" value="<?= $old['titulo'] ?? '' ?>"  placeholder="Ej: Arreglar caño roto" required>
    <?php if(isset($errores['titulo'])): ?><p style="color:red;"><?= $errores['titulo'] ?></p><?php endif; ?><br>

    <fieldset>
      <legend>Oficios requeridos:</legend>
      <?php foreach ($oficios as $of): ?>
        <input type="checkbox" id="oficio<?= $of['id'] ?>" name="oficios[]" value="<?= $of['nombre'] ?>"
        <?= (isset($old['oficios']) && in_array($of['nombre'], $old['oficios'])) ? 'checked' : '' ?>>
        <label class="label-checked" for="oficio<?= $of['id'] ?>">
          <?= htmlspecialchars($of['nombre']) ?>
        </label>
      <?php endforeach; ?>
      <br>

      <input type="checkbox" id="oficiosOtro" name="oficios[]" value="otro" onclick="mostrarOtro()"
       <?= (isset($old['oficios']) && in_array("otro", $old['oficios'])) ? 'checked' : '' ?>>
      <label class="label-checked" for="oficioOtro">Otro</label>

      <div id="campoOtro" style="margin-top:6px;<?= (isset($old['oficios']) && in_array("otro", $old['oficios'])) ? 'display:block;' : 'display:none;' ?>">
        <input type="text" name="otro_oficio" value="<?= $old['otro_oficio'] ?? '' ?>" placeholder="Especifique el oficio">
        <?php if(isset($errores['otro_oficio'])): ?><p style="color:red;"><?= $errores['otro_oficio'] ?></p><?php endif; ?>
      </div>
      <?php if(isset($errores['oficios'])): ?><p style="color:red;"><?= $errores['oficios'] ?></p><?php endif; ?>
    </fieldset><br>

    <label for="descripcion">Descripción detallada:</label>
    <textarea id="descripcion" name="descripcion" rows="4" minlength="10" placeholder="Describa el problema o trabajo a realizar..." required><?= $old['descripcion'] ?? '' ?></textarea>
    <?php if(isset($errores['descripcion'])): ?><p style="color:red;"><?= $errores['descripcion'] ?></p><?php endif; ?>
    <br><br>

    <label for="fecha_finalizacion">Fecha de finalizacion del trabajo esperada:</label>
    <input type="date" id="fecha_finalizacion" name="fecha_finalizacion" value="<?= $old['fecha_finalizacion'] ?? '' ?>" min="<?= date('Y-m-d') ?>" required><br><br>

    <!-- Subir archivos -->
    <label for="archivo">Subir fotos del trabajo (3 o 4 max):</label>
    <input type="file" id="archivo" name="archivo[]" multiple accept="image/*,video/*"><br><br>

    <button type="submit">Guardar solicitud</button>
    <a href="index.php" class="btn-cancelar">Cancelar</a>

  </form>
  <!-- <a href="index.php"> Volver a inicio </a> -->
</div>
</main>
<?php include 'footer.php'; ?>
</div>

