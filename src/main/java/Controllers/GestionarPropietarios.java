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
public class GestionarPropietarios {
    
        
    public boolean agregarPropietario(int cedula, String nombres, String apellidos,
        String telefono, String direccion) throws SQLException {

            String sql = "INSERT INTO propietario(cedula,nombres,apellidos,telefono,direccion) VALUES(?,?,?,?,?)";

            try(Connection con = ConexionBD.getConexion();
                PreparedStatement ps = con.prepareStatement(sql)){

                    ps.setInt(1, cedula);
                    ps.setString(2, nombres);
                    ps.setString(3, apellidos);
                    ps.setString(4, telefono);
                    ps.setString(5, direccion);

                    return ps.executeUpdate() > 0;
                }       
    }


    public List<Propietario> listarPropietarios() throws SQLException {
        List<Propietario> lista = new ArrayList<>();
        String sql = "SELECT * FROM propietario";

        try(Connection con = ConexionBD.getConexion();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()) {

                while(rs.next()){
                    Propietario p = new Propietario();
                    p.setIdPropietario(rs.getInt("idPropietario"));
                    p.setCedula(rs.getInt("cedula"));
                    p.setNombres(rs.getString("nombres"));
                    p.setApellidos(rs.getString("apellidos"));
                    p.setTelefono(rs.getString("telefono"));
                    p.setDireccion(rs.getString("direccion"));
                    lista.add(p);
                }
            }
        return lista;
    }

    public boolean modificarPropietario(int id, int cedula, String nombres,
        String apellidos, String telefono, String direccion) throws SQLException {

            String sql = "UPDATE propietario SET cedula=?, nombres=?, apellidos=?, telefono=?, direccion=? WHERE idPropietario=?";

            try(Connection con = ConexionBD.getConexion();
                PreparedStatement ps = con.prepareStatement(sql)){
                ps.setInt(1, cedula);
                ps.setString(2, nombres);
                ps.setString(3, apellidos);
                ps.setString(4, telefono);
                ps.setString(5, direccion);
                ps.setInt(6, id);

                return ps.executeUpdate() > 0;
            }
    }

    public boolean eliminarPropietario(int id) throws SQLException {

        String sql = "DELETE FROM propietario WHERE idPropietario=?";

        try(Connection con = ConexionBD.getConexion();
            PreparedStatement ps = con.prepareStatement(sql)){

            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }   
    }
    
    public Propietario obtenerPropietarioPorId(int id) throws SQLException {
    Propietario p = null;

    String sql = "SELECT * FROM propietario WHERE idPropietario = ?";

    try (Connection con = ConexionBD.getConexion();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            p = new Propietario();
            p.setIdPropietario(rs.getInt("idPropietario"));
            p.setCedula(rs.getInt("cedula"));
            p.setNombres(rs.getString("nombres"));
            p.setApellidos(rs.getString("apellidos"));
            p.setTelefono(rs.getString("telefono"));
            p.setDireccion(rs.getString("direccion"));
        }
    }
        return p;
    }
    
    public boolean editarPropietario(int id, int cedula, String nombres,
        String apellidos, String telefono, String direccion) throws SQLException {

    String sql = "UPDATE propietario SET cedula=?, nombres=?, apellidos=?, telefono=?, direccion=? WHERE idPropietario=?";

    try (Connection con = ConexionBD.getConexion();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, cedula);
        ps.setString(2, nombres);
        ps.setString(3, apellidos);
        ps.setString(4, telefono);
        ps.setString(5, direccion);
        ps.setInt(6, id);

            return ps.executeUpdate() > 0;
        }
    }
}
