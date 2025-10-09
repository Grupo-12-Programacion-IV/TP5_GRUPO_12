package negocio;

import java.util.ArrayList;
import entidad.Cliente;

public interface INegocioCliente
{	
	public boolean ValidarCampos(Cliente cliente);
	public int AltaCliente(Cliente cliente);
	public ArrayList<Cliente> obtenerClientes();
}