<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Error</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/estilos/estilo-error.css">
</head>
<body>
<div class="container">
    <h1>¡Ups! Ocurrió un error o hicistes algo mal</h1>
    <p> volve al inicio</p>
    <a class="btn-home" href="${pageContext.request.contextPath}/vistas/inicio.jsp">Volver al inicio</a>
</div>
</body>
</html>