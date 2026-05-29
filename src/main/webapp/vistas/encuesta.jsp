<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
Boolean permiso = (Boolean) session.getAttribute("permisoEncuesta");

if (permiso == null || !permiso) {

	response.sendRedirect(request.getContextPath() + "/vistas/error.jsp");

	return;
}
%>

<!DOCTYPE html>
<html lang="es">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Encuesta Estudiantil</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/estilos/estilo-encuesta.css">

<style>
.fila-opcion {
	margin-bottom: 10px;
	display: flex;
	gap: 10px;
	align-items: center;
}

.fila-opcion input {
	flex: 1;
}

.btn-opcion {
	background: #d32f2f;
	color: white;
	border: none;
	padding: 8px 12px;
	border-radius: 8px;
	cursor: pointer;
}

.btn-agregar {
	background: #2e7d32;
	color: white;
	border: none;
	padding: 10px;
	border-radius: 8px;
	cursor: pointer;
	margin-top: 10px;
}
</style>

</head>

<body>

	<h1>Encuesta del Centro de Estudiantes</h1>

	<form action="${pageContext.request.contextPath}/AltaServlet" method="post">

		<!-- NOMBRE -->

		<label for="nombre"> Nombre: </label> <input type="text" id="nombre"name="nombre" required> <br>
		<br>

		<!-- AÑOS -->

		<label> Años permitidos: </label>

		<div class="opciones">

			<label> <input type="checkbox" name="anio" value="1">
				1°
			</label> <label> <input type="checkbox" name="anio" value="2">
				2°
			</label> <label> <input type="checkbox" name="anio" value="3">
				3°
			</label> <label> <input type="checkbox" name="anio" value="4">
				4°
			</label> <label> <input type="checkbox" name="anio" value="5">
				5°
			</label> <label> <input type="checkbox" name="anio" value="6">
				6°
			</label>

		</div>

		<br>

		<!-- CURSOS -->

		<label> Cursos permitidos: </label>

		<div class="opciones">

			<label> <input type="checkbox" name="orientacion" value="TC">
				TC
			</label> <label> <input type="checkbox" name="orientacion" value="TM">TM
			
			</label> <label> <input type="checkbox" name="orientacion"value="TGAO"> TGAO
			
			</label> <label> <input type="checkbox" name="orientacion" value="bachiller"> Bachiller
			
			</label> <label> <input type="checkbox" name="orientacion" value="A">
				A
			</label> <label> <input type="checkbox" name="orientacion" value="B">
				B
			</label> <label> <input type="checkbox" name="orientacion" value="C">
				C
			</label>

		</div>

		<br>
		<br>

		<!-- TIPO ENCUESTA -->

		<label for="tipoencuesta"> Tipo de encuesta: </label> <select
			id="tipoencuesta" name="tipoencuesta" required>

            <option value="normal">Encuesta normal</option>
            
			<option value="multiple">Encuesta múltiple</option>

		</select> <br>
		<br>

		<!-- TIPO VOTO -->

		<label for="tipoVoto"> Tipo de votación: </label> 
		<select id="tipoVoto" name="tipoVoto" required>

			<option value="cantado">Voto cantado</option>

			<option value="anonimo">Voto anónimo</option>

		</select> <br>
		<br>

		<!-- TEMA -->

		<label for="tema"> Tema: </label> <input type="text" id="tema"
			name="tema" required> <br>
		<br>

		<!-- DESCRIPCIÓN -->

		<label for="descripcion"> Descripción del tema: </label>

		<textarea id="descripcion" name="descripcion"
			placeholder="Escribí tu tema..." required>
		</textarea>

		<br>
		<br>

		<!-- OPCIONES -->

		<label> Opciones para votar: </label>

		<div id="contenedorOpciones">

			<div class="fila-opcion">

				<input type="text" name="opciones" placeholder="Opción 1" required>

			</div>

			<div class="fila-opcion">

				<input type="text" name="opciones" placeholder="Opción 2" required>

			</div>

		</div>

		<button type="button" class="btn-agregar" onclick="agregarOpcion()"> + Agregar opción</button>

		<br>
		<br>

		<button type="submit" class="button">Publicar encuesta</button>

	</form>

	<br>

	<a class="button" href="${pageContext.request.contextPath}/vistas/verencuesta.jsp">Ver encuestas </a>

	<script>
		function agregarOpcion() {

			const contenedor = document.getElementById("contenedorOpciones");

			const cantidad = document
					.querySelectorAll('input[name="opciones"]').length + 1;

			const div = document.createElement("div");

			div.className = "fila-opcion";

			div.innerHTML =

			'<input ' +
		'type="text" ' +
		'name="opciones" ' +
		'placeholder="Opción ' +
		cantidad +
		'" required>'
					+

					'<button '
					+ 'type="button" '
					+ 'class="btn-opcion" '
					+ 'onclick="eliminarOpcion(this)">❌</button>';

			contenedor.appendChild(div);
		}

		function eliminarOpcion(btn) {

			const total = document.querySelectorAll('input[name="opciones"]').length;

			if (total <= 2) {

				alert("Debe haber mínimo 2 opciones");

				return;
			}

			btn.parentElement.remove();
		}
	</script>

</body>

</html>