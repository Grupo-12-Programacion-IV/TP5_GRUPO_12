<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Clientes</title>
</head>
<body>
	<h2>Alta Cliente</h2>

	<form method="post" action="ServletClientes">
	
		<p>DNI: <input type="text" inputmode="numeric" placeholder="Ingrese su DNI" minlength="6" maxlength="8" name="dni" required></p>
		<p>CUIL: <input type="text" inputmode="numeric" placeholder="Ingrese su CUIL" minlength="11" maxlength="11" name="cuil" required></p>
		
		<p>Nombre: <input type="text" pattern="[A-Za-z\s]+" name="nombre" required></p>
		<p>Apellido: <input type="text" pattern="[A-Za-z\s]+" name="apellido" required></p>
		
		<p>Email: <input type="email" name="email" required></p>
		<p>Teléfono: <input type="text" pattern="\d{10}" title="telefono" required></p>
		
		<p>Localidad: <input type="text" pattern="[A-Za-z\s]+" name="localidad" required></p>
		<p>Provincia: <input type="text" pattern="[A-Za-z\s]+" name="provincia" required></p>
	</form>

</body>
</html>