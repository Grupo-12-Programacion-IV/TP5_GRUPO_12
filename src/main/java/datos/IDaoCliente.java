package datos;
import java.util.ArrayList;

import entidad.Cliente;

public interface IDaoCliente {
	public int AltaCliente(Cliente cliente);
	
	public ArrayList<Cliente> obtenerClientes();
}