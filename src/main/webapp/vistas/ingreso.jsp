<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ingreso</title>
<link href="https://fonts.googleapis.com/css2?family=Rajdhani:wght@500;600;700&family=Barlow:wght@300;400;500;600&family=Barlow+Condensed:wght@400;500;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/estilos/estilo-ingreso.css">
</head>
<body>
<div class="card-auth">
    <h1>ITNSF</h1>
    <p class="subtitle">ingreso de cuenta</p>

    <form action="${pageContext.request.contextPath}/ingreso" method="post">

        <input type="hidden" name="tipo" value="alumno">

        <div class="input-group">
            <input type="email" name="gmail" placeholder="Correo Institucional" required>
        </div>

        <div class="input-group">
            <input type="password" name="contrasena" placeholder="Contraseña" required>
        </div>
           
        <button type="submit" class="btn-submit">Ingresar</button>
        
        <a href="${pageContext.request.contextPath}/vistas/crearContraseña.jsp">Crear contraseña</a>
        
        <a href="${pageContext.request.contextPath}/vistas/cambiarcontraseña.jsp">cambiar contraseña</a>
        
        <a href="${pageContext.request.contextPath}/vistas/ingresoProfesor.jsp">ingresa como profesor/preceptora</a>
    </form>
</div>
</body>
</html>
