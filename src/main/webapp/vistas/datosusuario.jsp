<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	
<%
	Boolean permiso = (Boolean) session.getAttribute("permisoEncuesta");

if (permiso == null || !permiso) {
	response.sendRedirect("error.jsp");
	return;
}
%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Centro de Estudiantes</title>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/estilos/estilo-datosusuario.css"><!-- agregar contextPath -->

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

</head>
<body>

	<img src="logo.png" alt="Logo izquierdo" class="logo">
	<img src="logo2.png" alt="Logo derecho" class="logo-right">


	<div class="main-content">
		<div class="container">
			<h2>enviar aviso</h2>
			<form action="${pageContext.request.contextPath}/AltaServlet" method="post">
				
				<label>Tu aviso:</label>
				<textarea name="comentarios" rows="4" required></textarea>
				<br>
				<br>

				<button type="submit">Publicar</button>
			</form>

		</div>
	</div>

	<footer class="footer">
		<div class="footer-content">
			<p>Seguinos en nuestras redes:</p>
			<div class="social-icons">
				<a href="https://www.instagram.com/itnsf.cef" target="_blank"> <i
					class="fab fa-instagram"></i> Instagram
				</a> <a
					href="https://mail.google.com/mail/?view=cm&fs=1&to=centrofatima2882@gmail.com&su=Asunto&body=Hola,%20escribo%20para%20consultar...">
					<i class="fas fa-envelope"></i> Correo
				</a>
			</div>
			<p class="instituto">Instituto Técnico Ntra Señora de Fátima</p>
		</div>
	</footer>

</body>
</html>