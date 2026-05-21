/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Controllers;

import Model.ConexionBD;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author Asus
 */
public class GestionarMascotas {

    public boolean agregarMascota(String nombre, String raza, int edad,
        int idTipoMascota, String genero, String foto, int idPropietario) 
        throws SQLException {

    String sql = "INSERT INTO mascota(nombre, raza, edad, genero, foto, "
            + "idTipoMascota, idPropietario) VALUES (?, ?, ?, ?, ?, ?, ?)";

    try (Connection con = ConexionBD.getConexion();
         PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, nombre);
            ps.setString(2, raza);
            ps.setInt(3, edad);
            ps.setString(4, genero);
            ps.setString(5, foto);
            ps.setInt(6, idTipoMascota);
            ps.setInt(7, idPropietario);
        
            return ps.executeUpdate() > 0;
        }
    }
 /**
 * Metodo para listar mascotas
 * @return
 * @throws SQLException
 */
    public List<Mascota> listarMascotas() throws SQLException {

    List<Mascota> lista = new ArrayList<>();

    String sql = "SELECT m.*, t.nombre AS tipoNombre, p.nombres, p.apellidos " +
                 "FROM mascota m " +
                 "LEFT JOIN TipoMascota t ON m.idTipoMascota = t.idTipoMascota " +
                 "LEFT JOIN propietario p ON m.idPropietario = p.idPropietario";

    try (Connection con = ConexionBD.getConexion();
         PreparedStatement ps = con.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {
            Mascota m = new Mascota();

            m.setIdMascota(rs.getInt("idMascota"));
            m.setNombre(rs.getString("nombre"));
            m.setRaza(rs.getString("raza"));
            m.setEdad(rs.getInt("edad"));
            m.setTipo(rs.getString("tipoNombre"));
            m.setGenero(rs.getString("genero"));
            m.setFoto(rs.getString("foto"));
            m.setIdPropietario(rs.getInt("idPropietario"));

            String nombres = rs.getString("nombres");
            String apellidos = rs.getString("apellidos");

            m.setNombrePropietario(
                nombres != null ? nombres + " " + apellidos : "Sin propietario"
            );
                lista.add(m);
            }
        }

        return lista;
    }

 /**
 * Método para obtener una mascota por su ID
 * @param idMascota identificador de la mascota
 * @return objeto Mascota con los datos encontrados o null si no existe
 * @throws SQLException
 */
    public Mascota obtenerMascotaPorId(int idMascota) throws SQLException {

    Mascota mascota = null;

    String sql = "SELECT m.*, t.nombre AS tipoNombre " +
                 "FROM mascota m " +
                 "LEFT JOIN TipoMascota t ON m.idTipoMascota = t.idTipoMascota " +
                 "WHERE m.idMascota = ?";

    try (Connection con = ConexionBD.getConexion();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, idMascota);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            mascota = new Mascota();

            mascota.setIdMascota(rs.getInt("idMascota"));
            mascota.setNombre(rs.getString("nombre"));
            mascota.setRaza(rs.getString("raza"));
            mascota.setEdad(rs.getInt("edad"));
            mascota.setTipo(rs.getString("tipoNombre"));
            mascota.setGenero(rs.getString("genero"));
            mascota.setFoto(rs.getString("foto"));
            mascota.setIdPropietario(rs.getInt("idPropietario"));
            }
        }

        return mascota;
    }

 /**
 * Método para modificar los datos de una mascota
 * @param idMascota identificador de la mascota
 * @param nombre nuevo nombre
 * @param raza nueva raza
 * @param edad nueva edad
 * @param tipo nuevo tipo
 * @param genero nuevo género
 * @param foto nueva foto (puede ser la misma o una nueva)
 * @return true si se modificó correctamente, false en caso contrario
 * @throws SQLException
 */
    public boolean modificarMascota(int idMascota, String nombre, String raza, 
        int edad, int idTipoMascota, String genero, String foto, int idPropietario) throws SQLException {

    String sql = "UPDATE mascota SET nombre=?, raza=?, edad=?, genero=?, foto=?, idTipoMascota=?, idPropietario=? WHERE idMascota=?";

    try (Connection con = ConexionBD.getConexion();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, nombre);
        ps.setString(2, raza);
        ps.setInt(3, edad);
        ps.setString(4, genero);
        ps.setString(5, foto);
        ps.setInt(6, idTipoMascota);
        ps.setInt(7, idPropietario);
        ps.setInt(8, idMascota);

        return ps.executeUpdate() > 0;
    }
}
 /**
 * Método para eliminar una mascota por su ID
 * @param idMascota identificador de la mascota
 * @return true si se eliminó correctamente, false si no
 * @throws SQLException
 */
    public boolean eliminarMascota(int idMascota) throws SQLException {
        boolean eliminado = false;
        String sql = "DELETE FROM mascota WHERE idMascota = ?";
        
        try (Connection con = ConexionBD.getConexion();
            PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setInt(1, idMascota);
                int filas = ps.executeUpdate();
                eliminado = (filas > 0);
            } catch (SQLException e) {
            e.printStackTrace();
            }
        return eliminado;
    }
}
