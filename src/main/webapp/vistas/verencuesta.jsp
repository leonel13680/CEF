<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>

<%
List<String> nombres = (List<String>) request.getAttribute("nombres");

List<String> temas = (List<String>) request.getAttribute("temas");

List<String> descripciones = (List<String>) request.getAttribute("descripciones");

List<String> tiposVoto = (List<String>) request.getAttribute("tiposVoto");

List<String> opciones = (List<String>) request.getAttribute("opciones");
%>

<!DOCTYPE html>
<html lang="es">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Ver encuestas</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/estilos/estilo-verencuesta.css">

</head>

<body>

	<div class="container">

		<h1>Encuestas del Centro de Estudiantes</h1>

		<%
		if (nombres == null || nombres.isEmpty()) {
		%>

		<p>No hay encuestas publicadas.</p>

		<%
		} else {

		for (int i = 0; i < nombres.size(); i++) {
		%>

		<div class="card">

			<h2>
				<%=temas.get(i)%>
			</h2>

			<p>
				<strong>Creada por:</strong>
				<%=nombres.get(i)%>
			</p>

			<p>
				<strong>Descripción:</strong>
				<%=descripciones.get(i)%>
			</p>

			<p>
				<strong>Tipo de voto:</strong>
				<%=tiposVoto.get(i)%>
			</p>

			<h3>Opciones:</h3>

			<%
			String[] listaOpciones = opciones.get(i).split("\\|");

			for (String op : listaOpciones) {
			%>

			<label> <input type="radio" name="encuesta_<%=i%>">

				<%=op%>

			</label> <br>

			<%
			}
			%>

			<br>

			<button>Votar</button>

		</div>

		<br>

		<%
		}
		}
		%>

		<a href="${pageContext.request.contextPath}/vistas/index.jsp">Volver </a>

	</div>

</body>
</html>