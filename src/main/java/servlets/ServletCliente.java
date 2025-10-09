package servlets;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import entidad.Cliente;
import negocio.NegocioCliente;

/**
 * Servlet implementation class ServletCliente
 */
@WebServlet("/ServletCliente")
public class ServletCliente extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public ServletCliente() {
        super();

    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		if(request.getParameter("Param")!=null) {

        	NegocioCliente negCliente = new NegocioCliente();
    		ArrayList<Cliente> lista = negCliente.obtenerClientes();
    		request.setAttribute("listaC", lista);
    		RequestDispatcher rd = request.getRequestDispatcher("/ListaCliente.jsp");
    		rd.forward(request, response);
    		
    		response.getWriter().append("Served at: ").append(request.getContextPath());
        	
        	
		}
		
		
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int filas = 0;
		if(request.getParameter("btnEnviar")!=null)
		{
			Cliente cliente = new Cliente();
			cliente.setDni(Integer.parseInt(request.getParameter("dni")));
			cliente.setCuil(request.getParameter("cuil"));
			cliente.setNombre(request.getParameter("nombre"));
			cliente.setApellido(request.getParameter("apellido"));
			cliente.setSexo(request.getParameter("sexo"));
			cliente.setFecha_nacimiento(request.getParameter("nacimiento"));
			cliente.setDireccion(request.getParameter("direccion"));
			cliente.setNacionalidad(request.getParameter("nacionalidad"));
			cliente.setLocalidad(request.getParameter("localidad"));
			cliente.setProvincia(request.getParameter("provincia"));
			cliente.setCorreo_electronico(request.getParameter("correo"));
			cliente.setTelefono(request.getParameter("telefono"));
			
			NegocioCliente negCliente = new NegocioCliente();
			filas = negCliente.AltaCliente(cliente);
			
			request.setAttribute("CantFilas", filas);
			RequestDispatcher rd = request.getRequestDispatcher("AltaCliente.jsp"); rd.forward(request, response);
		}
		doGet(request, response);
		doGet(request, response);
	}


}
