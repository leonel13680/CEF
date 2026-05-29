<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Centro de Estudiantes | ITNSF</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Rajdhani:wght@500;600;700&family=Barlow:wght@300;400;500;600&family=Barlow+Condensed:wght@400;500;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/estilos/estilo-index.css">

</head>
<body>

    <!-- ===== Barra nomas lol ===== -->
    <div class="utility-bar">

    </div>

    <!-- ===== MAIN NAVBAR ===== -->
    <nav class="navbar">
        <a href="${pageContext.request.contextPath}/vistas/inicio.jsp" class="navbar-brand">
            <img src="https://media.licdn.com/dms/image/v2/C4E0BAQG160jzL6-JqQ/company-logo_200_200/company-logo_200_200/0/1630600241937?e=2147483647&v=beta&t=79lDsncCWhCvwrjJzii6eOau3_IAdsIR1xH7r_7PbVY"
                 alt="Logo ITNSF" class="logo">
            <div class="brand-text">
                <span class="brand-name">CEF — ITNSF</span>
                <span class="brand-sub">Centro de Estudiantes</span>
            </div>
        </a>

        <ul class="nav-links">
            <li class="active"><a href="${pageContext.request.contextPath}/vistas/inicio.jsp">Inicio</a></li>
            <li><a href="${pageContext.request.contextPath}/vistas/verencuesta.jsp">Encuestas</a></li>
            <li><a href="${pageContext.request.contextPath}/vistas/mensaje.jsp">avisos</a></li>
            <li><a href="${pageContext.request.contextPath}/vistas/informacion.jsp">Información</a></li>
            <li><a href="${pageContext.request.contextPath}/vistas/ingreso.jsp">ingreso</a></li>
        </ul>

        <a href="${pageContext.request.contextPath}/vistas/encuesta.jsp" class="btn-cta">
            <i class="fa-solid fa-square-plus" style="margin-right:6px;"></i> Crear Encuesta
        </a>
    </nav>

    <!-- ===== HERO ===== -->
    <section class="hero">
        <div class="hero-bg"></div>
        <div class="hero-overlay"></div>
        <div class="hero-accent-line"></div>

      
        <div class="hero-content">
            <p class="hero-eyebrow">Instituto Técnico Ntra. Señora de Fátima</p>
            <h1 class="hero-title">Centro de <span class="highlight">Estudiantes</span></h1>
            <p class="hero-subtitle">Un espacio para tu voz, tu participación y tu comunidad.</p>
            <div class="hero-actions">

            </div>
        </div>

    </section>

    <!-- ===== FOOTER ===== -->
    <footer class="footer">
        <div class ="footer-inner">
            <div class="footer-brand">
                <strong>Centro de Estudiantes — ITNSF</strong>
                Instituto Técnico Ntra. Señora de Fátima
            </div>
            <div class="social-row">
                <a href="https://www.instagram.com/itnsf.cef" target="_blank" class="social-btn instagram" title="Instagram">
                    <i class="fab fa-instagram"></i>
                </a>
                <a href="https://mail.google.com/mail/?view=cm&fs=1&to=centrofatima2882@gmail.com" target="_blank" class="social-btn email" title="Correo">
                    <i class="fas fa-envelope"></i>
                </a>
            </div>
        </div>
    </footer>

</body>
</html>