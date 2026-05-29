<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Centro de Estudiantes</title>

    <!-- Enlace al archivo CSS externo -->
   <link rel="stylesheet" href="${pageContext.request.contextPath}/estilos/estilo-informacion.css">

    <!-- Íconos Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>

<body>

    <header>
        <img src="logo.png" alt="Logo del Instituto" class="logo">
        <img src="logo2.png" alt="Logo del Centro de Estudiantes" class="logo-right">
    </header>

    <section class="info-section">
        <div class="container">
            <h1>¿Qué es el Centro de Estudiantes?</h1>
            <p>
                CENTRO es una plataforma creada para fomentar la participación y la voz de los estudiantes 
                en la vida escolar. Este sitio está diseñado para que todos puedan estar informados 
                y conectados con la comunidad estudiantil.
            </p>
        </div>
    </section>

    <section class="porque-existe">
        <div class="container">
            <h2>¿Por qué existe este sitio?</h2>
            <p>
                Este sitio fue creado con el fin de proporcionar un espacio donde los estudiantes 
                puedan compartir ideas, realizar sugerencias y mantenerse informados 
                sobre las actividades del centro de estudiantes.
            </p>
        </div>
    </section>

    <div class="buttons">
        
         <a href="${pageContext.request.contextPath}/vistas/index.jsp">Volver al inicio</a>
         
          <a href="${pageContext.request.contextPath}/vistas/verencuesta.jsp">ver las encuestas</a>
        
         <a href="${pageContext.request.contextPath}/vistas/mensaje.jsp">ver los mensajes</a>
         
          <a href="${pageContext.request.contextPath}/vistas/encuesta.jsp">crear encuesta</a>
        
    </div>

    <footer class="footer">
        <div class="footer-content">
            <p>Seguinos en nuestras redes:</p>
            <div class="social-icons">
                <a href="https://www.instagram.com/itnsf.cef" target="_blank">
                    <i class="fab fa-instagram"></i> Instagram
                </a>
                <a href="mailto:centrofatima2882@gmail.com">
                    <i class="fas fa-envelope"></i> Correo
                </a>
            </div>
            <p class="instituto">Instituto Técnico Ntra. Señora de Fátima</p>
        </div>
    </footer>

</body>
</html>