<?php
session_start();

require_once 'conexion.php';

// Traemos la lista de oficios para mostrar botones
/* $oficiosRes = $conn->query("SELECT id, nombre,descripcion FROM oficios"); */
$oficiosRes = $conn->query("
    SELECT o.id, o.nombre, o.descripcion
    FROM oficios o
    WHERE EXISTS (
        SELECT 1 
        FROM trabajos t 
        WHERE t.oficio_id = o.id
    )
");
//convertimos todas las filas del resultado en un array de arrays asociativos.[  ["id" => 1, "nombre" => "Construcción"],...]
$oficios = $oficiosRes->fetch_all(MYSQLI_ASSOC);


// Traemos algunas calificaciones altas para la sección de reseñas
$califRes = $conn->query("
    SELECT c.puntuacion, c.comentario, p.nombre
    FROM calificaciones c
    JOIN personal p ON c.personal_id = p.id
    ORDER BY c.puntuacion DESC
    LIMIT 6
");
$calificaciones = $califRes->fetch_all(MYSQLI_ASSOC);
?>

<!-- //
// -->
<?php include 'header.php'; ?>

<!-- ==================== SECCIÓN HERO ==================== -->
<div id="heroCarousel" class="  carousel slide pt-4 " data-bs-ride="carousel" data-bs-interval="6000">
  <div class="carousel-inner ">

        <!-- SLIDE 1 - BIENVENIDA -->
        <div class="carousel-item active hero-text-box">
        <section class="container seccion-hero d-flex flex-column flex-md-row align-items-center">
            <div class="col-md-5 mb-2 mb-md-0">
            <?php if (!isset($_SESSION['usuario'])): ?>
                <img src="pagina/logo.png" class="img-fluid  shadow hero-img" alt="DG Construcciones">
            <?php else: ?>
               <img id="img_admin" src="pagina/logo_admin.png" class="img-fluid shadow" alt="DG Construcciones">
            <?php endif; ?>
            </div>
            <div class="col-md-6 ps-md-3 text-center text-md-start ">
            <h1 class="fw-bold titulo-seccion-hero">Bienvenidos a <span class="hero-title">DG Construcciones y Soluciones</span></h1>
            <p class="lead hero-p">Servicios profesionales de construcción y oficios, con compromiso, transparencia y confianza.</p>
            
            <?php if (!isset($_SESSION['usuario'])): ?>
                <a href="solicitud_trabajo.php" class="btn btn-hero btn-lg mt-3">Solicitar presupuesto</a>
            <?php else: ?>
                <a href="publicar_trabajos.php" class="btn btn-hero btn-lg mt-3">Publicar Trabajo</a>
            <?php endif; ?>

            </div>
        </section>
        </div>

        <?php if (!isset($_SESSION['usuario'])): ?>
        <!-- SLIDE 2 - HISTORIA PERSONAL -->
        <div class="carousel-item hero-text-box">
        <section class="container seccion-hero d-flex flex-column flex-md-row align-items-center">
            <div class="col-md-5 mb-2 mb-md-0">
            <img src="pagina/logo2.png" class="img-fluid  shadow hero-img" alt="Historia DG Construcciones">
            </div>
            <div class="col-md-6 ps-md-3 text-center text-md-start ">
            <h1 class="fw-bold titulo-seccion-hero">Nuestra Historia</h1>
            <p class="lead hero-p">
                DG Construcciones y Soluciones nace del compromiso con el buen trabajo.<br>
                Soy <span class="fw-bold" > Maestro Mayor de Obras matriculado</span>, formado en escuela técnica y con experiencia en obra, dirección y trabajos de oficio.
                <br>Cada proyecto, grande o pequeño, es una oportunidad para construir confianza y calidad. 
                Porque más que construir estructuras… 
            </p>
            <p class="fw-bold lead hero-title" style="text-align: right;font-family: Big Shoulders, sans-serif;font-size:1.4rem"> construyo tranquilidad y hogar ❤️</p>
            </div>
        </section>
        </div>
   </div>

    <!-- CONTROLES -->
    <button class="carousel-control-prev m-4" type="button" data-bs-target="#heroCarousel" data-bs-slide="prev">
        <span class="carousel-control-prev-icon"></span>
    </button>

    <button class="carousel-control-next m-4" type="button" data-bs-target="#heroCarousel" data-bs-slide="next">
        <span class="carousel-control-next-icon"></span>
    </button>
    <?php endif; ?>
</div>


 <!-- ==================== SECCIÓN CALIFICACIONES ==================== -->
<?php if (!isset($_SESSION['usuario'])): ?>

<section id="calificaciones" class="py-5 seccion-calificaciones" >
    <div class="container">

        <h2 class="text-center fw-bold mb-4 titulo-seccion-calificacion">Nuestros Clientes</h2>

        <?php if (count($calificaciones) > 0): ?>
        <div id="carouselCalificaciones" class="carousel slide" data-bs-ride="carousel">
            <div class="carousel-inner">

                <?php 
                $chunks = array_chunk($calificaciones, 3); 
                $active = true;
                foreach($chunks as $grupo):
                ?>
                <div class="carousel-item <?= $active ? 'active' : '' ?>">
                    <!-- <div class="row g-3 justify-content-center"> -->
                    <div class="d-flex justify-content-center gap-2 flex-wrap">
                        <?php foreach($grupo as $c): ?>
                        <!-- <div class="col-md-4"> -->
                        <div id="itemCarrusel">
                            <div class="tarjeta-calificacion p-3">
                                <div class="d-flex align-items-center mb-2">
                                    <span class="fs-5 star">
                                        <?php for($i=1;$i<=5;$i++): echo $i <= $c['puntuacion'] ? "★" : "☆"; endfor; ?>
                                    </span>
                                    <strong class="ms-2"><?= number_format($c['puntuacion'],1) ?></strong>
                                </div>
                                    <em class="comentario">"<?= htmlspecialchars($c['comentario']) ?>"</em>
                                    <p class="autor text-end">Oficial: <?= htmlspecialchars($c['nombre']) ?></p>
                            </div>
                        </div>
                        <?php endforeach; ?>
                    </div>
                </div>
                <?php 
                $active = false;
                endforeach; 
                ?>
            </div>
            
            <button class="carousel-control-prev" type="button" data-bs-target="#carouselCalificaciones" data-bs-slide="prev">
                <span class="carousel-control-prev-icon"></span>
            </button>

            <button class="carousel-control-next" type="button" data-bs-target="#carouselCalificaciones" data-bs-slide="next">
                <span class="carousel-control-next-icon"></span>
            </button>   
        </div>

        <?php else: ?>
            <p class="text-center">Aún no hay calificaciones.</p>
        <?php endif; ?>        
    </div>
</section>

<?php else: ?>
 <section id="calificaciones" class="py-5 seccion-calificaciones" style="min-height:20vh;">
  <div class="container ">
      <h2 class="text-center mb-2 titulo-seccion-calificacion">Calificaciones de tu personal</h2>
      <p class="text-center mb-2 " style="font-size:1.7rem;color:#333">
        Aquí podras listar,revisar y filtrar las evaluaciones que recibiste de tus clientes.
      </p>
      <div class="text-center mb-4">             
                <i class="bi bi-chat-square-heart-fill" style="font-size:4rem;color:red;"></i>
      </div>
      <div class="text-center">
        <a href="listar_calificaciones.php" class="btn btn-calificacion btn-lg">Ver calificaciones</a>
      </div>
  </div>
</section>
<?php endif; ?>  

<!-- ==================== SECCIÓN OFICIOS ==================== -->
<section id="nuestrosOficios" class="py-5" style="min-height:40vh;">
    <div class="container">
        <?php if (!isset($_SESSION['usuario'])): ?>
            <h2 class="text-center mb-5 titulo-seccion">Nuestros Oficios</h2>
            <div class="contenedor-btn">
                <a href="solicitud_trabajo.php" class="btn btn-hero btn-lg ">Solicitar presupuesto</a>
            </div>
        <?php else: ?>
            <h2 class="text-center mb-5 titulo-seccion">Mira tus trabajos</h2>
            <div class="contenedor-btn">
                <a href="publicar_trabajos.php" class="btn btn-hero btn-lg mt-3">Publicar Trabajo</a>
            </div>    
        <?php endif;?>
        <div class="row g-4 justify-content-center ">
            <?php foreach ($oficios as $of): ?>
            <!-- <div class="col-md-4 col-sm-6 "> -->
            <div class="seccion-oficios" >
                <div class="card-oficio position-relative h-100">

                    <!-- Imagen traslúcida -->
                    <div class="bg-oficio" style="background-image: url('pagina/<?= $of['nombre'] ?>.jpg');"></div>

                    <div class="card-oficio-header p-3 text-center">
                        <h4 class="card-titulo m-0"><?= htmlspecialchars($of['nombre']) ?></h4>
                    </div>

                    <div class="card-oficio-body p-4 text-center">
                        <p class="descripcion">
                            <?= htmlspecialchars($of['descripcion']) ?>
                        </p>
                        <a href="listar_trabajos.php?oficio=<?= $of['id'] ?>" class="btn-oficio mt-3">
                            Ver trabajos
                        </a>
                    </div>

                </div>
            </div>
            <?php endforeach; ?>
        </div>
    </div>
</section>

<!-- ==================== SECCIÓN CONVOCATORIAS UNIFICADA ==================== -->
<section id="convocatorias" class="py-5" style="min-height:25vh;">
  <div class="container seccion-convocatorias">
    <h2 class="text-center fw-bold mb-4 titulo-seccion-convocatorias">Convocatorias</h2>
    <div class="row g-4 align-items-center justify-content-center">
    
    <!-- Bloque Trabajadores -->
    <?php if (!isset($_SESSION['usuario'])): ?> 
      <div class="col-md-6">
        <div class="box-convocatoria text-center p-4">
          <h2 class="mb-2 convocatorias-h">¿Sos albañil o trabajás en algún oficio?</h2>
          <p class="lead convocatorias-p" >Sumate a nuestra base de convocatorias para proyectos de obra por trabajo eventual</p>

          <a href="listar_convocatorias.php" class="btn btn-convocatoria">
            Ver convocatorias activas
          </a>

          <!-- Indicador (cuando haya nuevas) -->
          <?php if($hayNuevasConvocatorias ?? false): ?>
            <p class="mt-3 aviso-nuevo">📢 Nueva convocatoria disponible</p>
          <?php endif; ?>
        </div>
       </div>
    <?php else: ?>
        <div class="col-md-6">
            <div id="admin-conv" class=" text-center p-4">
                <h2 class="text-center convocatorias-h mb-4">Gestión de Convocatorias</h2>
                <p class="text-center convocatorias-p mb-2 " style="color:#333">
                    Aquí podés crear y administrar las convocatorias para sumar personal eventual.
                </p>
            </div>
        </div>
    <?php endif; ?>
        
    <!-- Bloque Empresas -->
      <?php if (!isset($_SESSION['usuario'])): ?> 
      <div class="col-md-6">
        <div class="box-convocatoria text-center p-4">
          <h2 class="mb-2 convocatorias-h">¿Sos una empresa buscando un equipo?</h2>
          <p class="lead convocatorias-p">Armamos equipos de trabajo completos y organizados según las necesidades de tu proyecto.</p>

          <?php 
            /*  $telefono = "549" . preg_replace('/\D+/', '', "2664238168"); */
            $telefono = "5492664238168"; 
            $mensaje = rawurlencode("Hola DG Construcciones y Soluciones, quiero solicitar un equipo de trabajo para un proyecto.");
          ?>
          <a href="https://wa.me/<?= $telefono ?>?text=<?= $mensaje ?>" target="_blank" class="btn btn-convocatoria">
            Contactar por WhatsApp
          </a>
        </div>
      </div>
      <?php else: ?>
      <div class="col-md-6">
        <div id="admin-cov2" class=" d-flex justify-content-center py-4" >
                <div><a href="publicar_convocatoria.php" style="height: 130px;width: 250px;font-size:2.5rem;margin:10px;" class=" btn btn-hero" >
                Publicar convocatoria
                </a>
                <a href="listar_convocatorias.php" style="height: 130px;width: 250px;font-size:2.5rem; margin:10px;" class=" btn btn-hero" >
                Administrar convocatorias
                </a></div>
        </div>
       </div>
      <?php endif;?>
      
    </div>    
      
  </div>
</section>

<?php include 'modales.php'; ?>
<?php include 'footer.php'; ?>
