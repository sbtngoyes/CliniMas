/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Controllers;

import Model.ConexionBD;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 *
 * @author Asus
 */
public class GestionarUsuarios {
    
    public Usuario login(String usuario, String clave) {

        Usuario u = null;
        try (
            Connection con = ConexionBD.getConexion();
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM usuarios WHERE usuario=? AND clave=?"
            );
        ) {

            ps.setString(1, usuario);
            ps.setString(2, clave);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                u = new Usuario();
                u.setIdUsuario(rs.getInt("idUsuario"));
                u.setUsuario(rs.getString("usuario"));
                u.setClave(rs.getString("clave"));
                u.setRol(rs.getString("rol"));

                u.setIdProfesional(rs.getInt("idProfesional"));
                u.setIdPropietario(rs.getInt("idPropietario"));
            }
        } catch(Exception e) {
            e.printStackTrace();
        }
        return u;
    }
}
