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
  
		<p>Dirección: <input type="text" name="direccion" minlength="5" maxlength="200" pattern="[a-zA-Z0-9áéíóúüñÁÉÍÓÚÜÑ\s\-.,#\/]+" required></p>
    	<p>Nacionalidad: <input type="text" name="nacionalidad" minlength="1" maxlength="50" pattern="[a-zA-ZáéíóúüñÁÉÍÓÚÜÑ]+" required></p>

	</form>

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