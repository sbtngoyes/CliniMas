/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Controllers;

/**
 *
 * @author Asus
 */
public class tipoMascota {
    
    private int idTipoMascota;
    private String nombre;

    public tipoMascota() {
    }

    public tipoMascota(int idTipoMascota, String nombre) {
        this.idTipoMascota = idTipoMascota;
        this.nombre = nombre;
    }

    public int getIdTipoMascota() {
        return idTipoMascota;
    }

    public void setIdTipoMascota(int idTipoMascota) {
        this.idTipoMascota = idTipoMascota;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }
    
}
