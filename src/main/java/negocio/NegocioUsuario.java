package negocio;

import datos.DaoUsuario;

public class NegocioUsuario {

	public boolean verificarUsuario(String usuario, String contrasena) 
	{
		DaoUsuario dao = new DaoUsuario();
		return dao.verificarUsuario(usuario,contrasena);
	}
	
}
