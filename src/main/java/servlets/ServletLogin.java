package servlets;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import negocio.NegocioUsuario;


@WebServlet("/ServletLogin")
public class ServletLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	 public ServletLogin() {
	        super();
	    }

		protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
			response.getWriter().append("Served at: ").append(request.getContextPath());
		}

		protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
			doGet(request, response);
			String usuario = request.getParameter("txtUsuario");
	        String contrasena = request.getParameter("txtContrasena");

	        NegocioUsuario negUsuario = new NegocioUsuario();
	        boolean existe = negUsuario.verificarUsuario(usuario, contrasena);
	        
	        if(existe) 
	        {
	        	request.getSession().setAttribute("Usuario", usuario);
	        	RequestDispatcher dispatcher = request.getRequestDispatcher("/ServletCliente.jsp");
	        	dispatcher = request.getRequestDispatcher("/AltaCliente.jsp");
	        	dispatcher.forward(request, response);
	        }
	        

		}
	}