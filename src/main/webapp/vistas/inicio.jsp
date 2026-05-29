<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Centro de Estudiantes</title>
      <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Rajdhani:wght@500;600;700&family=Barlow:wght@300;400;500;600&family=Barlow+Condensed:wght@400;500;700&display=swap" rel="stylesheet">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/estilos/estilo-inicio.css"> 
      
</head>

<body>

   
    <div class="main-content">
        <div class="container">
            <h1>Bienvenido al Centro de Estudiantes</h1>
            
            <p>Inicia sesion para comenzar</p>
          
            <a href="${pageContext.request.contextPath}/vistas/index.jsp">Ingresar</a>
            
        </div>
    </div>

    <footer class="footer">
        <div class="footer-content">
            <p>Seguinos en nuestras redes:</p>
            <div class="social-icons">
                <a href="https://www.instagram.com/itnsf.cef" target="_blank">
                    <i class="fab fa-instagram"></i> Instagram
                </a>
                <a href="https://mail.google.com/mail/?view=cm&fs=1&to=centrofatima2882@gmail.com&su=Asunto&body=Hola,%20escribo%20para%20consultar...">
                    <i class="fas fa-envelope"></i> Correo
                </a>
            </div>
            <p class="instituto">Instituto Técnico Ntra Señora de Fátima</p>
        </div>
    </footer>

</body>
</html>