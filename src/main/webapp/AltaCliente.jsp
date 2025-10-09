<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<style type="text/css">
	<jsp:include page="css\StyleSheet.css"></jsp:include>
</style>
<title>Alta Clientes</title>
</head>
<body>

<div class="navbar"> 
	<h2>Menu</h2> 
	<div class="menu"> 
		<a href="ServletCliente?Param=1">Registrar Cliente</a>
 		<a href="ServletCliente?Param=2">Listar Cliente</a> 
 	</div> 
 </div>


<div class="content">
<%
String usuario = (String) session.getAttribute("Usuario");

%>



<p>USUARIO: <%= usuario %></p>

<form  method="post" action="ServletCliente">
	<p>DNI: <input type="text" inputmode="numeric" placeholder="Ingrese su DNI" minlength="6" maxlength="8" name="dni" required></p>
	
	<p>CUIL: <input type="text" inputmode="numeric" placeholder="Ingrese su CUIL" minlength="11" maxlength="11" name="cuil" required></p>
    
    <p>Nombre: <input type="text" name="nombre" minlength="1" maxlength="50" pattern="[a-zA-ZáéíóúüñÁÉÍÓÚÜÑ]+"required></p>
    
    <p>Apellido: <input type="text" name="apellido" minlength="1" maxlength="50" pattern="[a-zA-ZáéíóúüñÁÉÍÓÚÜÑ]+" required></p>
      
    <p>
       	Sexo: 
      	<select id="sexo" name="sexo" required>
  			<option value="">Seleccione una opción</option>
 			<option value="M">Masculino</option>
  			<option value="F">Femenino</option>
  			<option value="O">Otro</option>
		</select>
    </p>
    
    <p>Fecha de nacimiento: <input type="date" id="nacimiento" name="nacimiento" min="1800-01-01" required></p>
    <p>
        <div id="mensajeError" style="color: red; font-size: 14px; margin-top: 5px; display: none;">
            La fecha no puede ser futura. Por favor, selecciona una fecha pasada o actual.
        </div>
    
    <p>Dirección: <input type="text" name="direccion" minlength="5" maxlength="200" pattern="[a-zA-Z0-9áéíóúüñÁÉÍÓÚÜÑ\s\-.,#\/]+" required></p>
    
    <p>Nacionalidad: <input type="text" name="nacionalidad" minlength="1" maxlength="50" pattern="[a-zA-ZáéíóúüñÁÉÍÓÚÜÑ]+" required></p>
    
    <p>Localidad: <input type="text" name="localidad" minlength="1" maxlength="50" pattern="[a-zA-ZáéíóúüñÁÉÍÓÚÜÑ]+" required></p>
    
    <p>Provincia: <input type="text" name="provincia" minlength="1" maxlength="50" pattern="[a-zA-ZáéíóúüñÁÉÍÓÚÜÑ]+" required></p>
    
    <p>Correo electronico: <input type="email" name="correo" required></p>
    
    <p>Telefono: <input type="tel" name="telefono" minlength="10" maxlength="10" required></p>


	<button class="cssbuttons-io-button" type="submit" name="btnEnviar">
 		<svg
  			  height="24"
  			  width="24"
   			 viewBox="0 0 24 24"
			    xmlns="http://www.w3.org/2000/svg"
 		 >
  		  <path d="M0 0h24v24H0z" fill="none"></path>
  		  <path d="M11 11V5h2v6h6v2h-6v6h-2v-6H5v-2z" fill="currentColor"></path>
 		 </svg>
 	 <span>Agregar</span>
	</button>

</form>
</div>
     
    <script>
     
        const fechaInput = document.getElementById('nacimiento');
        const mensajeError = document.getElementById('mensajeError');


        function validarFecha() {
            const fechaSeleccionada = new Date(fechaInput.value);
            const fechaActual = new Date(); 
            fechaActual.setHours(0, 0, 0, 0); 
            fechaSeleccionada.setHours(0, 0, 0, 0);

            mensajeError.style.display = 'none';

            if (!fechaInput.value) {
                return;
            }

            if (fechaSeleccionada > fechaActual) {
                mensajeError.style.display = 'block';
                fechaInput.setCustomValidity('Fecha futura no permitida'); 
                return false;
            } else {
                fechaInput.setCustomValidity(''); 
                return true;
            }
        }

        fechaInput.addEventListener('input', validarFecha); 
        fechaInput.addEventListener('change', validarFecha); 


        document.getElementById('miFormulario').addEventListener('submit', function(event) {
            if (!validarFecha()) {
                event.preventDefault();
            }
        });

        const hoy = new Date().toISOString().split('T')[0];
        fechaInput.max = hoy;
    </script>
            
            
      
</body>
</html>