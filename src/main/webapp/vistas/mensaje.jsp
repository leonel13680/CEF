<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Muro de Comentarios - Centro de Estudiantes</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/estilos/estilo-mensaje.css">
</head>
<body>

    <h1>💬 Comentarios publicados:</h1>

   <%
    List<String> autores = (List<String>) request.getAttribute("autores");
    List<String> comentarios = (List<String>) request.getAttribute("comentarios");
    List<String> fechas = (List<String>) request.getAttribute("fechas");

    if (autores != null && !autores.isEmpty()) {
        for (int i = 0; i < autores.size(); i++) {
%>
    <div class="comentario">
        <p><strong><%= autores.get(i) %>:</strong> <%= comentarios.get(i) %></p>
        <p class="fecha"><em><%= fechas.get(i) %></em></p>
    </div>
<%
        }
    } else {
%>
    <p>No hay comentarios todavía.</p>
<%
    }
%>

    <!-- Botones -->
    <div class="botones">
        <a href="${pageContext.request.contextPath}/vistas/datosusuario.jsp" class="btn" >Mandar mensaje</a>
        <a href="${pageContext.request.contextPath}/vistas/verencuesta.jsp" class="btn">ver encuestas</a>
    </div>

</body>
</html>
