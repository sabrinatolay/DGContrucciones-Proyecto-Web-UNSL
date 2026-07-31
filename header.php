<?php
require_once 'conexion.php';
// Ejemplo rápido (ajustar nombres de tus tablas)
$pendientesSolicitudes = $conn->query("SELECT COUNT(*) AS total FROM solicitudes WHERE estado = 'pendiente'");
$sol = $pendientesSolicitudes->fetch_assoc()['total'];
$pendientesPostulaciones = $conn->query("SELECT COUNT(*) AS total FROM postulaciones WHERE estado = 'pendiente'");
$pos = $pendientesPostulaciones->fetch_assoc()['total'];
?>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>DG contrucciones y soluciones</title>
<!-- Bootstrap 5 CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
<link rel="stylesheet" href="estilos.css">
</head>
<body>

<!-- ==========================
      NAVBAR VISITANTE
=========================== -->
<?php if (!isset($_SESSION['admin'])): ?>
<nav class="navbar navbar-expand-lg navbar-visitante fixed-top">
  <div class="container-fluid">
    
    <a class="navbar-brand" href="index.php">
      <img src="pagina/logo_nav.png" class="img-fluid shadow nav-img " alt="DG Construcciones"> Construcciones y soluciones
    </a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarVisitante" aria-controls="navbarVisitante" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarVisitante">
      <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
        <li class="nav-item">
          <a class="nav-link" href="index.php#heroCarousel">Nosotros</a>   
        </li>
        <li class="nav-item">
          <a class="nav-link" href="index.php#nuestrosOficios">Oficios brindados</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="index.php#convocatorias">Convocatorias</a>
        </li>
        <!-- Calificaciones -->
        <li class="nav-item">
          <a class="nav-link" href="index.php#calificaciones">Opiniones</a>
        </li>
      </ul>
      <!-- <ul class="navbar-nav ms-auto">
        <li class="nav-item">
          <a class="nav-link" href="login.php">Iniciar sesión</a>
        </li>
      </ul> -->
    </div>
  </div>
</nav>
<?php endif; ?>

<!-- ==========================
      NAVBAR ADMINISTRADOR
=========================== -->
<?php if (isset($_SESSION['admin'])): ?>
<nav class="navbar navbar-expand-lg navbar-admin fixed-top">
  <div class="container-fluid">
    <a class="navbar-brand" href="index.php">
      <img src="pagina/logo_nav.png" class="img-fluid shadow nav-img" alt="DG Construcciones"> Construcciones y soluciones
    </a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarAdmin" aria-controls="navbarAdmin" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarAdmin">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        
        <!-- Publicar / Gestión -->
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" id="publicarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
            Gestión
          </a>
          <ul class="dropdown-menu" aria-labelledby="publicarDropdown">
            <!-- Trabajos -->
            <li class="dropdown-submenu ">
              <a class="dropdown-item dropdown-toggle" href="#">Trabajos</a>
              <ul class="dropdown-menu">
                <li><a class="dropdown-item" href="index.php#nuestrosOficios">Ver mis trabajos</a></li>
                <li><a class="dropdown-item" href="publicar_trabajos.php">Publicar trabajo</a></li>
              </ul>
            </li>
            <!-- Convocatorias -->
            <li class="dropdown-submenu">
              <a class="dropdown-item dropdown-toggle " href="#">Convocatorias</a>
              <ul class="dropdown-menu">
                <li><a class="dropdown-item" href="listar_convocatorias.php">Ver convocatorias</a></li>
                <li><a class="dropdown-item" href="index.php#convocatorias">Publicar convocatoria</a></li>
              </ul>
            </li>
          </ul>
        </li>

        <!-- Solicitudes con campanita -->
        <li class="nav-item">
          <a class="nav-link" href="listar_solicitudes.php">
            Solicitudes 
            <?php if($sol > 0): ?>
              <span class="badge bg-danger nav-badge"><?= $sol ?></span>
            <?php endif; ?>
          </a>
        </li>

        <!-- Postulaciones con campanita -->
        <li class="nav-item">
          <a class="nav-link" href="listar_postulaciones.php">
            Postulaciones
            <?php if($pos > 0): ?>
              <span class="badge bg-danger nav-badge"><?= $pos ?></span>
            <?php endif; ?>
          </a>
        </li>

        <!-- Calificaciones -->
        <li class="nav-item">
          <a class="nav-link" href="index.php#calificaciones">Calificaciones</a>
        </li>

      </ul>
      <ul class="navbar-nav ms-auto">
        <li class="nav-item">
          <a class="nav-link" href="logout.php">Cerrar sesión</a>
        </li>
      </ul>
    </div>
  </div>
</nav>
<?php endif; ?>

