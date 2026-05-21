/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Controllers;

/**
 *
 * @author Asus
 */
public class Tratamiento {
    
    private int idTx;
    private String nombreTx;
    private String fechaTx;
    private double precio;
    private String descripcionTx;
    private int idProfesional;
    private String nombreProfesional;
    private String apellidoProfesional;

    public Tratamiento() {
    }

    public Tratamiento(int idTx, String nombreTx, String fechaTx, double precio, String descripcionTx, int idProfesional, String nombreProfesional, String apellidoProfesional) {
        this.idTx = idTx;
        this.nombreTx = nombreTx;
        this.fechaTx = fechaTx;
        this.precio = precio;
        this.descripcionTx = descripcionTx;
        this.idProfesional = idProfesional;
        this.nombreProfesional = nombreProfesional;
        this.apellidoProfesional = apellidoProfesional;
    }

    public int getIdTx() {
        return idTx;
    }

    public void setIdTx(int idTx) {
        this.idTx = idTx;
    }

    public String getNombreTx() {
        return nombreTx;
    }

    public void setNombreTx(String nombreTx) {
        this.nombreTx = nombreTx;
    }

    public String getFechaTx() {
        return fechaTx;
    }

    public void setFechaTx(String fechaTx) {
        this.fechaTx = fechaTx;
    }

    public double getPrecio() {
        return precio;
    }

    public void setPrecio(double precio) {
        this.precio = precio;
    }

    public String getDescripcionTx() {
        return descripcionTx;
    }

    public void setDescripcionTx(String descripcionTx) {
        this.descripcionTx = descripcionTx;
    }

    public int getIdProfesional() {
        return idProfesional;
    }

    public void setIdProfesional(int idProfesional) {
        this.idProfesional = idProfesional;
    }

    public String getNombreProfesional() {
        return nombreProfesional;
    }

    public void setNombreProfesional(String nombreProfesional) {
        this.nombreProfesional = nombreProfesional;
    }
    
    public String getApellidoProfesional() {
        return apellidoProfesional;
    }

    public void setApellidoProfesional(String nombreProfesional) {
        this.apellidoProfesional = nombreProfesional;
    }
    
    
}
