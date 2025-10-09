<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<style type="text/css">
	<jsp:include page="css\StyleSheet.css"></jsp:include>
</style>
<title>Login</title>
</head>
<body>

<div class="form-container">
	<p class="title">Login</p>
	<form class="form" method="post" action="ServletLogin">
		<div class="input-group">
			<label for="username">Usuario</label>
			<input type="text" name="txtUsuario">
		</div>
		<div class="input-group">
			<label for="password">Contraseña</label>
			<input type="password" name="txtContrasena">
			<div class="forgot">
			</div>
		</div>
		<button class="btn" type="submit" name="btnLogin">Iniciar sesion</button>
	</form>
</div>


<%

if(request.getParameter("btnLogin") != null) {
	request.setAttribute("Nombre", "txtUsuario");
	RequestDispatcher dispatcher = request.getRequestDispatcher("/ServletLogin");
	dispatcher.forward(request, response);

	request.setAttribute("Contrasenia", "txtContrasena");
	dispatcher = request.getRequestDispatcher("/ServletLogin");
	dispatcher.forward(request, response);
	
}


%>

</body>
</html>