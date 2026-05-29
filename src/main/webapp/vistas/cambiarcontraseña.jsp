<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Cambiar contraseña</title>

<link
	href="https://fonts.googleapis.com/css2?family=Rajdhani:wght@500;600;700&family=Barlow:wght@300;400;500;600&family=Barlow+Condensed:wght@400;500;700&display=swap"
	rel="stylesheet">

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/estilos/estilo-ingreso.css">

</head>

<body>

	<div class="card-auth">

		<h1>ITNSF</h1>

		<p class="subtitle">Cambiar contraseña</p>

		<form action="${pageContext.request.contextPath}/contrasena" method="post">

			<label> Tipo de usuario: </label> <select name="tipo" required>

				<option value="">Seleccionar</option>

				<option value="alumno">Alumno</option>

				<option value="profesor">Profesor</option>

			</select> <br> <br>

			<div class="input-group">

				<input type="email" name="gmail" placeholder="Correo institucional" required>

			</div>

			<div class="input-group">

				<input type="password" name="contrasenaActual" placeholder="Contraseña actual" required>

			</div>

			<div class="input-group">

				<input type="password" name="nuevaContrasena" placeholder="Nueva contraseña" required>

			</div>

			<div class="input-group">

				<input type="password" name="confirmarContrasena"placeholder="Repetir nueva contraseña" required>

			</div>

			<button type="submit" class="btn-submit">Cambiar contraseña</button>

		</form>

		<br> <a href="${pageContext.request.contextPath}/vistas/ingreso.jsp">Volver al ingreso </a>

	</div>

</body>

</html>