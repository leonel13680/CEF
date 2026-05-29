<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Eliminar mensaje</title>
   <link rel="stylesheet" href="${pageContext.request.contextPath}/estilos/estilo-eliminar.css">
</head>

<body>

    <div class="card">
        <h2>Confirmar eliminación</h2>
        <p>¿Seguro que querés eliminar este mensaje?</p>

        <div class="botones">
           
            <button onclick="location.href='mensajes.html'">Sí, eliminar</button>
            <button onclick="location.href='mensajes.html'">Cancelar</button>
        </div>
    </div>

</body>
</html>