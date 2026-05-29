<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Editar mensaje</title>
   <link rel="stylesheet" href="${pageContext.request.contextPath}/estilos/estilo-editar.css">
</head>
<body>

<div class="card">
    <h2>Editar mensaje</h2>

    <label>Nombre:</label>
    <input type="text" id="nombre">

    <label>Mensaje:</label>
    <textarea id="mensaje"></textarea>

    <div class="botones">
        <button class="btn-guardar" onclick="guardarCambios()">Guardar cambios</button>
        <button class="btn-cancelar" onclick="history.back()">Cancelar</button>
    </div>
</div>

<script>
    // Obtener los parámetros de la URL
    const params = new URLSearchParams(window.location.search);

    const nombre = params.get("nombre");
    const mensaje = params.get("mensaje");

    // colocar los valores en el formulario
    document.getElementById("nombre").value = nombre;
    document.getElementById("mensaje").value = mensaje;

    function guardarCambios() {
        alert("✅ Cambios guardados (cuando estés en Java acá irá la BD)");
        window.location.href = "mensajes.html";  // volver al muro
    }
</script>

</body>
</html>