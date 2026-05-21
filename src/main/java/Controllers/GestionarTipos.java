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
public class GestionarTipos {
    
    public List<tipoMascota> listarTipos() throws SQLException {
        List<tipoMascota> lista = new ArrayList<>();
        String sql = "SELECT * FROM tipoMascota";

        try(Connection con = ConexionBD.getConexion();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()) {

            while(rs.next()){
                tipoMascota t = new tipoMascota();
                t.setIdTipoMascota(rs.getInt("idTipoMascota"));
                t.setNombre(rs.getString("nombre"));
                lista.add(t);
            }
        }
        return lista;
    }
    
    public boolean agregarTipo(String nombre) throws SQLException {
    boolean agregado = false;
    String sql = "INSERT INTO tipoMascota(nombre) VALUES(?)";

    try(Connection con = ConexionBD.getConexion();
        PreparedStatement ps = con.prepareStatement(sql)){

        ps.setString(1, nombre);
        int filas = ps.executeUpdate();
        agregado = (filas > 0);
    }

    return agregado;
    }
    
    public boolean eliminarTipo(int id) throws SQLException {

    String sql = "DELETE FROM tipoMascota WHERE idTipoMascota=?";

    try(Connection con = ConexionBD.getConexion();
        PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, id);

        return ps.executeUpdate() > 0;
        }
    }

    public tipoMascota obtenerTipoPorId(int id) throws SQLException {

        tipoMascota t = null;
        String sql = "SELECT * FROM tipoMascota WHERE idTipoMascota=?";
    
        try(Connection con = ConexionBD.getConexion();
            PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                t = new tipoMascota();

                t.setIdTipoMascota(rs.getInt("idTipoMascota"));
                t.setNombre(rs.getString("nombre"));
            }
        }
        return t;
    }   

    public boolean actualizarTipo(int id, String nombre) throws SQLException {

        String sql = "UPDATE tipoMascota SET nombre=? WHERE idTipoMascota=?";

        try(Connection con = ConexionBD.getConexion();
            PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, nombre);
            ps.setInt(2, id);

            return ps.executeUpdate() > 0;
        }
    }
}
