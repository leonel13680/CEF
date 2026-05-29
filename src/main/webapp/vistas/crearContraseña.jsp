<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Crear contraseña</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/estilos/estilo-ingreso.css">

</head>
<body>

	<div class="card-auth">

		<h1>ITNSF</h1>

		<p class="subtitle">Crear contraseña</p>

		<form action="${pageContext.request.contextPath}/contrasena" method="post">

			<label>Tipo de usuario:</label> <select name="tipo" required>
				<option value="">Seleccionar</option>
				<option value="alumno">Alumno</option>
				<option value="profesor">Profesor</option>
			</select> <br>
			<br>

			<div class="input-group">
				<input type="email" name="gmail" placeholder="Correo institucional"
					required>
			</div>

			<div class="input-group">
				<input type="password" name="contrasena"placeholder="Nueva contraseña" required>
			</div>

			<div class="input-group">
				<input type="password" name="confirmar"placeholder="Repetir contraseña" required>
			</div>

			<button type="submit" class="btn-submit">Crear contraseña</button>

		</form>

	</div>

</body>
</html>