/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controllers;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author Asus
 */
@WebServlet(name = "svAgregarMascota", urlPatterns = {"/svAgregarMascota"})
public class svAgregarMascota extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet svAgregarMascota</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet svAgregarMascota at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

            GestionarMascotas gestionar = new GestionarMascotas();

            try {
                String nombre = request.getParameter("nombre");
                String raza = request.getParameter("raza");
                int edad = Integer.parseInt(request.getParameter("edad"));
                int idTipoMascota = Integer.parseInt(request.getParameter("tipo")); 
                String genero = request.getParameter("genero");
                String foto = request.getParameter("foto");
                int idPropietario = Integer.parseInt(request.getParameter("idPropietario"));

                boolean agregado = gestionar.agregarMascota(
                        nombre, raza, edad, idTipoMascota, genero, foto, idPropietario
                );

                if (agregado) {
                    request.setAttribute("resultado", "Mascota agregada correctamente");
                } else {
                    request.setAttribute("resultado", "No se pudo agregar la mascota");
                }

            } catch (NumberFormatException e) {
                request.setAttribute("resultado", "Error: datos numéricos inválidos");
            } catch (SQLException e) {
                e.printStackTrace();
                request.setAttribute("resultado", "Error BD: " + e.getMessage());
            }
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
