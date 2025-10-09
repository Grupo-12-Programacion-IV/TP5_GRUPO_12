package datos;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import entidad.Cliente;

public class DaoCliente implements IDaoCliente{
	
	private String host = "jdbc:mysql://localhost:3306/";
	private String user = "root";
	private String pass = "root";
	private String dbName = "sistema_clientes";
	@Override
	public int AltaCliente(Cliente cliente) {
		int filasAfectadas = 0;
		try {
			Class.forName("com.mysql.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			e.printStackTrace();
		}
		Connection conn = null;
		boolean exito = false;
		try {
			conn = DriverManager.getConnection(host + dbName, user, pass);
			PreparedStatement ps = null;
			String sql = "INSERT INTO Clientes (dni, cuil, nombre, apellido, sexo, fecha_nacimiento, direccion, nacionalidad, localidad, provincia, correo_electronico, telefono) " + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
			ps = conn.prepareStatement(sql);
			ps.setInt(1, cliente.getDni());
			ps.setString(2, cliente.getCuil());
			ps.setString(3, cliente.getNombre());
			ps.setString(4, cliente.getApellido());
			ps.setString(5, cliente.getSexo());
			ps.setDate(6, java.sql.Date.valueOf(cliente.getFecha_nacimiento()));
			ps.setString(7, cliente.getDireccion());
			ps.setString(8, cliente.getNacionalidad());
			ps.setString(9, cliente.getLocalidad());
			ps.setString(10, cliente.getProvincia());
			ps.setString(11, cliente.getCorreo_electronico());
			ps.setString(12, cliente.getTelefono());
			
			filasAfectadas = ps.executeUpdate();
			if (filasAfectadas > 0) {
				exito = true;
			}
			conn.close();
		}
		catch (Exception e) {
			e.printStackTrace();
		}
		return filasAfectadas;
	}
	
	@Override
	public ArrayList<Cliente> obtenerClientes(){
		
		ArrayList<Cliente> lista = new ArrayList<Cliente>();
       String query = "SELECT dni, cuil, nombre, apellido, sexo, fecha_nacimiento, direccion, nacionalidad, localidad, provincia FROM clientes";
       try {
			Class.forName("com.mysql.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			e.printStackTrace();
		}
       
       try
       {
           Connection conn = DriverManager.getConnection(host + dbName, user, pass);
           PreparedStatement ps = conn.prepareStatement(query);
           ResultSet rs = ps.executeQuery();
           while (rs.next())
           {
               Cliente c = new Cliente();
               c.setDni(rs.getInt("dni"));
               c.setCuil(rs.getString("cuil"));
               c.setNombre(rs.getString("nombre"));
               c.setApellido(rs.getString("apellido"));
               c.setSexo(rs.getString("sexo"));
               c.setFecha_nacimiento(rs.getString("fecha_nacimiento"));
               c.setDireccion(rs.getString("direccion"));
               c.setNacionalidad(rs.getString("nacionalidad"));
               c.setLocalidad(rs.getString("localidad"));
               c.setProvincia(rs.getString("provincia"));
               lista.add(c);
           }
       }
       catch (Exception e)
       {
           e.printStackTrace();
       }
       return lista;
	}
	
	
	
}