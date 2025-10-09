package negocio;

import java.util.ArrayList;
import java.time.LocalDate;

import datos.DaoCliente;
import datos.IDaoCliente;
import entidad.Cliente;

public class NegocioCliente implements INegocioCliente
{
	private IDaoCliente daoCliente;
	
	public NegocioCliente()
    {
		daoCliente = new DaoCliente();
	}
	
    @Override
    public boolean ValidarCampos(Cliente cliente)
    {
        String regexLetras = "[a-zA-Z ]+";

        String dni = String.valueOf(cliente.getDni());
        String cuil = cliente.getCuil();
        String nombre = cliente.getNombre();
        String apellido = cliente.getApellido();
	    String sexo = cliente.getSexo();
	    String fecha_nacimiento = cliente.getFecha_nacimiento();
	    String direccion = cliente.getDireccion();
	    String nacionalidad = cliente.getNacionalidad();
	    String localidad = cliente.getLocalidad();
	    String provincia  = cliente.getProvincia();
	    String correo_electronico = cliente.getCorreo_electronico();
	    String telefono = cliente.getTelefono();

        LocalDate fecha = LocalDate.parse(fecha_nacimiento);

        if
        (
            dni.isEmpty() ||
            cuil.isEmpty() ||
            nombre.isEmpty() ||
            apellido.isEmpty() ||
            sexo.isEmpty() ||
            fecha_nacimiento.isEmpty() ||
            direccion.isEmpty() ||
            nacionalidad.isEmpty() ||
            localidad.isEmpty() ||
            provincia.isEmpty() ||
            correo_electronico.isEmpty() ||
            telefono.isEmpty()
        )
        {
            return false;   // Hay campos vacíos
        }
        if
        (
            !dni.matches("\\d{6,8}") ||
            !cuil.matches("\\d{11}") ||
            !nombre.matches(regexLetras) ||
            !apellido.matches(regexLetras) ||
            !sexo.matches("M|F|Otro") ||
            !nacionalidad.matches(regexLetras) ||
            !localidad.matches(regexLetras) ||
            !provincia.matches(regexLetras) ||
            !correo_electronico.matches("[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}") ||
            !telefono.matches("\\d{10}") ||
        )
        {
            return false;   // Falla de validación de formato
        }
        if
        (
            !fecha.isBefore(LocalDate.now()) ||
            !fecha.isEqual(LocalDate.now())
        )
        {
            return false;   // Fecha de nacimiento inválida (futura)
        }
        return true;    // Validaciones exitosas
    }

	@Override
	public boolean AltaCliente(Cliente cliente)
    {
	    if(!ValidarCampos(cliente))
        {
            return false;   // Validación de campos fallida
        }

		int filas = daoCliente.AltaCliente(cliente);
		return (filas == 1); // Si devuelve una fila afectada (true), se logro el alta. Si no devuelve false, no se logró el alta
	}

	@Override
	public ArrayList<Cliente> obtenerClientes()
    {
		return daoCliente.obtenerClientes();
	}
}