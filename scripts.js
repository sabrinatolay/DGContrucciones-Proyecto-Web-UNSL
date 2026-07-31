// Script para los submenús del dropdown del NAV (Bootstrap 5 no lo soporta nativamente)
document.querySelectorAll('.dropdown-submenu .dropdown-toggle').forEach(function(element){
    element.addEventListener('click', function(e){
        e.preventDefault();
        e.stopPropagation();
        let submenu = this.nextElementSibling;
        if(submenu){
            submenu.classList.toggle('show');
        }
    });
});

//funcion mostra otro para publicar trabajo
function mostrarOtro1() {
        document.getElementById('campoOtro1').style.display =
            (document.getElementById('oficio1').value === 'otro') ? 'block' : 'none';
}
// Cargar descripción automática según categoría
function cargarDescripcionPredefinida() {
  const categoria = document.getElementById("nuevo_oficio").value;
  const descripcion = document.getElementById("descripcion_categoria");

  const descripciones = {
    Electricidad: "Instalaciones, reparaciones y mantenimiento eléctrico en hogares y comercios de manera profesional y segura.",
    Pintura: "Trabajos de pintura interior y exterior con acabados finos, garantizando calidad y durabilidad.",
    Soldaduras: "Servicios de soldadura y estructuras metálicas para proyectos variados, cumpliendo normas de seguridad.",
    Cielorasos: "Instalación y reparación de cielos rasos en interiores, usando materiales resistentes y terminaciones prolijas.",
    Carpinteria: "Elaboración y montaje de muebles, puertas y estructuras de madera con acabados profesionales y precisos.",
    Gas:"Instalación de gas domiciliario, revisión de pérdidas, conexión de calefones, estufas y cocinas según normas vigentes.",
    Construccion:"Trabajos de albañilería: elevación de paredes, revoques, colocación de cerámicos, terminaciones finas y estructuras sólidas",
    Plomeria:"Instalación y reparación de sanitarios, colocación de cañerías, mantenimiento de baño y cocina y detección de filtraciones."
  };

  if (descripciones[categoria]) {
    descripcion.value = descripciones[categoria];
  } else {
    descripcion.value = "";
  }
}
window.addEventListener("DOMContentLoaded", function() {
    let oficio = "<?= $valorOficio ?>";
    if (oficio === "otro") {
        document.getElementById('campoOtro1').style.display = "block";
    }
});
// Ejecutar automáticamente al cargar
document.addEventListener("DOMContentLoaded", function() {
    mostrarOtro1();
    mostrarOtro();
});

//funcion mostra otro para solicitar trabajo
 function mostrarOtro() {
    document.getElementById("campoOtro").style.display =
    document.getElementById("oficiosOtro").checked ? "block" : "none";
  }

//carrusel opiniones
const carouselCalificaciones = document.querySelector('#carouselCalificaciones');
if (carouselCalificaciones) {
    new bootstrap.Carousel(carouselCalificaciones, {
        interval: 4800,
        ride: 'carousel'
    });
}
//para caracteres de textarea
const textareas = document.querySelectorAll('textarea.comentario_calificacion');

textareas.forEach(textarea => {
    const contador = textarea.nextElementSibling; // el span que está justo después
    const limite = parseInt(textarea.getAttribute('maxlength'), 10);

    textarea.addEventListener('input', function() {
        const longitudActual = textarea.value.length;
        const caracteresRestantes = limite - longitudActual;
        contador.textContent = caracteresRestantes;
    });
});

// Evita que el dropdown quede abierto por clic
document.querySelectorAll('.navbar-admin .dropdown-toggle').forEach(el => {
  el.addEventListener('click', e => e.preventDefault());
});


// Mostrar modal automáticamente si viene con parámetro en la URL
document.addEventListener("DOMContentLoaded", function () {
  const urlParams = new URLSearchParams(window.location.search);
  const modalID = urlParams.get('modal');
  
  if (modalID) {
    const modal = new bootstrap.Modal(document.getElementById('modal' + modalID.charAt(0).toUpperCase() + modalID.slice(1)));
    modal.show();
  }
});

//PARA DESTILDAR CHECK NUMERO ,DE CONVOCATORIA, Y VACIAR
document.querySelectorAll("input[type=checkbox][name^='oficios']").forEach(chk => {
    chk.addEventListener("change", function() {
        const oficio = this.name.replace("oficios[", "").replace("]", "");
        const inputCant = document.getElementById("cant_" + oficio);

        if (!this.checked) {
            inputCant.value = "";
            inputCant.disabled = true;
        } else {
            inputCant.disabled = false;
        }
    });
});

/* PARA SLIDE DE LISTAR TRABAJOS */
function moverSlide(btn, dir) {

    const box = btn.closest(".t-carousel-box");
    const items = box.querySelectorAll(".t-carousel-item");

    let index = parseInt(box.dataset.index) || 0;

    index += dir;

    if (index < 0) index = items.length - 1;
    if (index >= items.length) index = 0;

    box.dataset.index = index;

    // quitar active a todas
    items.forEach(i => i.classList.remove("active"));

    // activar la siguiente
    items[index].classList.add("active");
}

/* MODAL PARA IMAGEN DE LISTA DE TRABAJOS/VER SOLICITUD/VER POSTULACION */

let indiceActual = 0;
let imagenesModal = [];

// Abre el modal y prepara las imágenes
function abrirModal(src, index, lista) {
    // Debug: imprimir en consola los valores recibidos
    console.log("Array de imágenes:", lista);
    console.log("Índice inicial:", index);
    indiceActual = index;
    imagenesModal = lista;

    document.getElementById("modalImagenSrc").src = src;
    document.getElementById("modalImagen").style.display = "flex";
}

// Cerrar modal
function cerrarModal(e) {
    document.getElementById("modalImagen").style.display = "none";
}

// Flechas dentro del modal
function cambiarModal(direccion) {
    indiceActual += direccion;

    if (indiceActual < 0) indiceActual = imagenesModal.length - 1;
    if (indiceActual >= imagenesModal.length) indiceActual = 0;

    document.getElementById("modalImagenSrc").src = imagenesModal[indiceActual];
} 
/* -------------------------------------------------------------------------------- */


//PARA VER LA CONTRASEÑA
document.addEventListener("DOMContentLoaded", function() {
    const passInput = document.getElementById("clave");
    const btn = document.getElementById("togglePass");
    const icon = btn.querySelector("i");

    btn.addEventListener("click", () => {
        if (passInput.type === "password") {
            passInput.type = "text";
            icon.classList.remove("bi-eye");
            icon.classList.add("bi-eye-slash");
        } else {
            passInput.type = "password";
            icon.classList.remove("bi-eye-slash");
            icon.classList.add("bi-eye");
        }
    });
});

//para eliminar una foto de modificar trabajo
function eliminarFoto(nombreFoto) {
    if (confirm("¿Eliminar esta foto definitivamente?")) {
        document.getElementById("fotoAEliminar").value = nombreFoto;
        document.getElementById("formEliminarFoto").submit();
    }
}

//PARA MODAL DE REDIRIGIR A WHASTAPP
document.addEventListener("DOMContentLoaded", function() {
    const urlParams = new URLSearchParams(window.location.search);
    const modal = urlParams.get('modal');
    const whatsapp = urlParams.get('whatsapp');

    function limpiarBackdrop() {
        const backdrop = document.querySelector('.modal-backdrop');
        if (backdrop) backdrop.remove();
        document.body.classList.remove('modal-open');
    }

    if(modal === 'Asignacion') {
        // Mostrar el modal
        const modalEl = new bootstrap.Modal(document.getElementById('modalAsignacion'));
        modalEl.show();

        // Asignar link de WhatsApp al botón
        if(whatsapp) {
            document.getElementById('btnWhatsAppAsignacion').href = whatsapp;
        }

        // Agregar listener para eliminar el fondo gris al cerrar
        document.getElementById('modalAsignacion').addEventListener('hidden.bs.modal', limpiarBackdrop);
        // Opcional: limpiar parámetros de la URL para que al refrescar no se vuelva a abrir
        window.history.replaceState({}, document.title, window.location.pathname);
    }
    if(modal === 'Presupuesto') {
        const modalEl = new bootstrap.Modal(document.getElementById('modalPresupuesto'));
        modalEl.show();
        if(whatsapp) {
            document.getElementById('btnWhatsAppPresupuesto').href = whatsapp;
        }
        // Agregar listener para eliminar el fondo gris al cerrar
        document.getElementById('modalPresupuesto').addEventListener('hidden.bs.modal', limpiarBackdrop);
        // Opcional: limpiar parámetros de la URL para que al refrescar no se vuelva a abrir
        window.history.replaceState({}, document.title, window.location.pathname);
    }
});