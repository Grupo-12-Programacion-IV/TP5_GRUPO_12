<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="entidad.Cliente"%>
        <%@ page import="java.util.ArrayList"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<style type="text/css">
	<jsp:include page="css\StyleSheet.css"></jsp:include>
</style>
<title>Lista Clientes</title>
<link rel="stylesheet" type="text/css" href="//cdn.datatables.net/2.3.4/css/dataTables.dataTables.min.css">
<script src= "https://ajax.googleapis.com/ajax/libs/jquery/2.1.4/jquery.min.js"></script>
<script type="text/javascript" charset="utf8" src="//cdn.datatables.net/2.3.4/js/dataTables.min.js"></script>

<script type="text/javascript">
	$(document).ready(function() {
		$('#table_id').DataTable();
	} );
	
</script>

</head>
<body>


<div class="navbar"> 
	<h2>Menu</h2> 
	<div class="menu"> 
		<a href="AltaCliente.jsp">Registrar Cliente</a>
 		<a href="ListaCliente.jsp">Listar Cliente</a> 
 	</div> 
 </div>

<%
String usuario = (String) session.getAttribute("Usuario");

%>
<p>USUARIO: <%= usuario %></p>

<% ArrayList<Cliente> listaClientes = null;
                    if(request.getAttribute("listaC") != null)
                    {
                    listaClientes = (ArrayList<Cliente>) request.getAttribute("listaC");
                        }
                        %>
                        <table id="table_id" class="display">
    <thead>
        <tr>
            <th>DNI</th>
            <th>CUIL</th>
            <th>Nombre</th>
            <th>Apellido</th>
            <th>Sexo</th>
            <th>Fecha de nacimiento</th>
            <th>Direccion</th>
            <th>Nacionalidad</th>
            <th>Localidad</th>
            <th>Provincia</th>
        </tr>
    </thead>
    <tbody>
        <% 
        if (listaClientes != null) { 
            for (Cliente cli : listaClientes) { 
        %>
            <tr>
                <td><%= cli.getDni() %></td>
                <td><%= cli.getCuil() %></td>
                <td><%= cli.getNombre() %></td>
                <td><%= cli.getApellido() %></td>
                <td><%= cli.getSexo() %></td>
                <td><%= cli.getFecha_nacimiento() %></td>
                <td><%= cli.getDireccion() %></td>
                <td><%= cli.getNacionalidad() %></td>
                <td><%= cli.getLocalidad() %></td>
                <td><%= cli.getProvincia() %></td>
            </tr>
        <% 
            } 
        } 
        %>
    </tbody>
</table>
</body>
</html>