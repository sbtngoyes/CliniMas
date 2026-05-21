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
 * @author INTERNET
 */
public class GestionarTratamientos {
    
        
    public boolean agregarTratamiento(String nombre, 
            double precio, String descripcion, int idProfesional) 
            throws SQLException {

        Connection con = ConexionBD.getConexion();

        String sql = "INSERT INTO tratamientos(nombreTx, precio, "
                + "descripcionTx, idProfesional) VALUES (?, ?, ?, ?)";
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, nombre);
        ps.setDouble(2, precio);
        ps.setString(3, descripcion);
        ps.setInt(4, idProfesional);

        int filas = ps.executeUpdate();

        return filas > 0;
    }
    
    public List<Tratamiento> listarTratamientos() throws SQLException {

    List<Tratamiento> lista = new ArrayList<>();
    Connection con = ConexionBD.getConexion();

    String sql = "SELECT t.*, p.nombreProfesional, p.apellidoProfesional " +
                 "FROM tratamientos t " +
                 "INNER JOIN profesionales p ON t.idProfesional = p.idProfesional";

    PreparedStatement ps = con.prepareStatement(sql);
    ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            Tratamiento t = new Tratamiento();

            t.setIdTx(rs.getInt("idTx"));
            t.setNombreTx(rs.getString("nombreTx"));
            t.setPrecio(rs.getDouble("precio"));
            t.setDescripcionTx(rs.getString("descripcionTx"));
            t.setIdProfesional(rs.getInt("idProfesional"));

            t.setNombreProfesional(rs.getString("nombreProfesional"));
            t.setApellidoProfesional(rs.getString("apellidoProfesional"));

            lista.add(t);
        }

        con.close();
        return lista;
    }
    
    public boolean asignarTratamiento(int idMascota, int idTx, String fechaTx) {

        String sql = "INSERT INTO MascotaTratamientos (idMascota, idTx, "
                + "fechaTx) VALUES (?, ?, ?)";

        try (Connection con = new ConexionBD().getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idMascota);
            ps.setInt(2, idTx);
            ps.setString(3, fechaTx);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean eliminarTratamiento(int id) throws SQLException {

        Connection con = ConexionBD.getConexion();

        String sql = "DELETE FROM tratamientos WHERE idTx=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, id);

        return ps.executeUpdate() > 0;
    }

    public Tratamiento obtenerTratamientoPorId(int id) throws SQLException {

        Tratamiento t = null;

        Connection con = ConexionBD.getConexion();

        String sql = "SELECT * FROM tratamientos WHERE idTx=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();

        if(rs.next()) {
            t = new Tratamiento();

            t.setIdTx(rs.getInt("idTx"));
            t.setNombreTx(rs.getString("nombreTx"));
            t.setPrecio(rs.getDouble("precio"));
            t.setDescripcionTx(rs.getString("descripcionTx"));
            t.setIdProfesional(rs.getInt("idProfesional"));
        }
        return t;
    }

    public boolean actualizarTratamiento(int id, String nombre, double precio,
        String descripcion, int idProfesional) throws SQLException {

        Connection con = ConexionBD.getConexion();

        String sql = "UPDATE tratamientos "
                + "SET nombreTx=?, precio=?, descripcionTx=?, "
                + "idProfesional=? WHERE idTx=?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, nombre);
        ps.setDouble(2, precio);
        ps.setString(3, descripcion);
        ps.setInt(4, idProfesional);
        ps.setInt(5, id);

        return ps.executeUpdate() > 0;
    }
}
