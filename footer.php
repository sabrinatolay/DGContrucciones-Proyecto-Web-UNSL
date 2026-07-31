<footer id="footer" class="py-2">
  <div class="container text-center">

    <!-- Logo -->
    <a href="index.php">
      <img src="pagina/logo_footer.png" alt="DG Logo" class="footer-logo mb-3">
    </a>

    <!-- Slogan  -->
    <p class="footer-slogan">Compromiso, Transparencia y Calidad en cada proyecto.</p>

    <!-- Redes -->
    <div class="footer-redes mt-3">
      <a href="https://www.facebook.com/construcciones.dg.256422" target="_blank" class="footer-icon me-3">
        <i class="bi bi-facebook"></i>
      </a>

      <a href="https://maps.google.com" target="_blank" class="footer-icon">
        <i class="bi bi-geo-alt-fill"></i>
      </a>
    </div>
    
    <!-- Línea final -->
    <p class="copy mt-4">© 2025 DG Construcciones y Soluciones — Todos los derechos reservados.</p>

    <!-- Admin -->
    <?php if (!isset($_SESSION['usuario'])): ?>
      <a href="login.php" target="_blank" class="footer-admin-icon">
        <i class="bi bi-person-fill-lock"></i>
      </a>
    <?php else: ?>
     <a href="index.php" class="footer-admin-icon">
      <i class="bi bi-person-fill-lock"></i>
    </a>  
    <?php endif;?>

  </div>
</footer>
<!-- Bootstrap JS Bundle (Popper incluido) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>  
<script src="scripts.js"></script>
</body>
</html>