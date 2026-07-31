
<?php
session_start();
// === USUARIOS REGISTRADOS CON HASH REAL ===
$usuarios = [
    "admin" => '$2y$10$PBJYKIwlQU3UYiKV9OJGIehYEvMU5IIsTEOoSPmBtrGZDZ7DDSdru',
    "dariog" => '$2y$10$.W1wpvzT89DcVwGCReuVXuYO4h.st/SdFRAuZzfu.Ideib38Cqjfu'
];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Normalizamos entrada
    $usuario = strtolower(trim($_POST['usuario'] ?? ''));
    $clave   = $_POST['clave'] ?? '';

    if ($usuario === '' || $clave === '') {
        $error = "Complete usuario y contraseña.";
    } else {
        if (isset($usuarios[$usuario]) && password_verify($clave, $usuarios[$usuario])) {
            $_SESSION['admin'] = true;
            $_SESSION['usuario'] = $usuario;
            header("Location: index.php");
            exit;
        } else {
            $error = "Usuario o contraseña incorrectos";
        }
    }
}
?>

<?php include 'header.php'; ?>

<div class="page-wrapper d-flex flex-column min-vh-100">   
<main class="flex-fill pt-header"> 
  
<div class="container detalle-solicitud pb-5" style="padding-top:140px " >
 
  <div class="detalle-grid" style="padding-bottom:0px;">
    <div class="detalle-left">
        <img src="pagina/login.jpg" alt="Archivo" width="100%" height="410px" >
    </div>
    <div class="detalle-right">
        <?php if (!empty($error)): ?>
          <p style="color:red;"><?= htmlspecialchars($error) ?></p>
        <?php endif; ?>
        
        <form action="" method="post" style="margin-top:0px;margin-bottom:0px;">
        <h2 class="text-center  mb-5 " style="color: var(--dg-amarillo); font-weight: 700;">Inicio de sesión</h2>  
          <label>Usuario:</label>
          <input type="text" name="usuario" required><br>

          <label>Contraseña:</label>
          <div class="input-group mb-3">
            <input type="password" name="clave" id="clave" class="form-control" required><br>
            <button class="btn btn-outline-ligth" type="button" id="togglePass"><i class="bi bi-eye"></i></button>
          </div>

          <button type="submit" class="btn-detalle">Ingresar</button>
        </form>
    </div>
  </div>
</div>
</main>
<?php include 'footer.php'; ?>
</div>