<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>
</head>
<body>
<h3>Iniciar sesión</h3>
<form action="ServletLogin" method="post">
	Usuario
	<br>
	<input type="text" name="txtUsuario">
	<br>
	Contraseña
	<br>
	<input type="password" name="txtContrasena">
	<br>
	<br>
	<input type="submit" name="btnLogin" value="Ingresar">
</form>
</body>
</html>