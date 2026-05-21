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
public class GestionarProfesionales {
        
    public boolean agregarProfesional(String nombre, String apellido, String telefono,
        String correo, String cedula, String tipo) throws SQLException {

    String sql = "INSERT INTO profesionales(nombreProfesional, apellidoProfesional, telefonoProfesional, correoProfesional, cedulaProfesional, tipoProfesional) VALUES(?,?,?,?,?,?)";

    try(Connection con = ConexionBD.getConexion();
        PreparedStatement ps = con.prepareStatement(sql)){

        ps.setString(1, nombre);
        ps.setString(2, apellido);
        ps.setString(3, telefono);
        ps.setString(4, correo);
        ps.setString(5, cedula);
        ps.setString(6, tipo);

            return ps.executeUpdate() > 0;
        }
    }
    
    public List<Profesional> listarProfesionales() throws SQLException {

    List<Profesional> lista = new ArrayList<>();
    String sql = "SELECT * FROM profesionales";

    try(Connection con = ConexionBD.getConexion();
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery()){

        while(rs.next()){
            Profesional p = new Profesional();

            p.setIdProfesional(rs.getInt("idProfesional"));
            p.setNombreProfesional(rs.getString("nombreProfesional"));
            p.setApellidoProfesional(rs.getString("apellidoProfesional"));
            p.setTelefonoProfesional(rs.getString("telefonoProfesional"));
            p.setCorreoProfesional(rs.getString("correoProfesional"));
            p.setCedulaProfesional(rs.getString("cedulaProfesional"));
            p.setTipoProfesional(rs.getString("tipoProfesional"));

                lista.add(p);
            }
        }

        return lista;
    }
    
    public Profesional obtenerProfesionalPorId(int id) throws SQLException {

    Profesional p = null;
    String sql = "SELECT * FROM profesionales WHERE idProfesional=?";

    try(Connection con = ConexionBD.getConexion();
        PreparedStatement ps = con.prepareStatement(sql)){

        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            p = new Profesional();
            p.setIdProfesional(rs.getInt("idProfesional"));
            p.setNombreProfesional(rs.getString("nombreProfesional"));
            p.setApellidoProfesional(rs.getString("apellidoProfesional"));
            p.setTelefonoProfesional(rs.getString("telefonoProfesional"));
            p.setCorreoProfesional(rs.getString("correoProfesional"));
            p.setCedulaProfesional(rs.getString("cedulaProfesional"));
            p.setTipoProfesional(rs.getString("tipoProfesional"));
            }
        }

        return p;
    }
    
    public boolean eliminarProfesional(int id) throws SQLException {

    String sql = "DELETE FROM profesionales WHERE idProfesional=?";

    try(Connection con = ConexionBD.getConexion();
        PreparedStatement ps = con.prepareStatement(sql)){

            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }
    
    public boolean modificarProfesional(int id, String nombre, String apellido,
        String telefono, String correo, String cedula, String tipo) throws SQLException {

    String sql = "UPDATE profesionales SET nombreProfesional=?, apellidoProfesional=?, telefonoProfesional=?, correoProfesional=?, cedulaProfesional=?, tipoProfesional=? WHERE idProfesional=?";

    try(Connection con = ConexionBD.getConexion();
        PreparedStatement ps = con.prepareStatement(sql)){

        ps.setString(1, nombre);
        ps.setString(2, apellido);
        ps.setString(3, telefono);
        ps.setString(4, correo);
        ps.setString(5, cedula);
        ps.setString(6, tipo);
        ps.setInt(7, id);

            return ps.executeUpdate() > 0;
        }
    }
}
