<%-- 
    Document   : listarCitas
    Created on : 4/05/2026, 10:43:04 a. m.
    Author     : INTERNET
--%>

<%@page import="Model.ConexionBD"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Tratamientos Agendados</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

<style>
body{
    margin:0;
    font-family:'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #a8dadc 0%, #f1faee 100%);
}

/* SIDEBAR */
.sidebar{
    width:260px;
    height:100vh;
    position:fixed;
    top:0;
    left:0;

    background: linear-gradient(180deg, #457b9d 0%, #a8dadc 100%);
    padding:20px;

    color:white;

    box-shadow:4px 0 15px rgba(0,0,0,0.15);

    display:flex;
    flex-direction:column;
    overflow-y:auto;
}

.sidebar h2{
    font-size:20px;
    margin-bottom:25px;
    color:#f1faee;
    text-align:center;
    font-weight:bold;
}

.menu{
    flex:1;
}

.sidebar a{
    display:flex;
    align-items:center;
    gap:10px;

    padding:12px 15px;
    margin-bottom:10px;

    color:white;
    text-decoration:none;

    border-radius:12px;

    transition:0.25s ease;

    background:rgba(241,250,238,0.12);
}

.sidebar a:hover{
    background:#f1faee;
    color:#1d3557;
    transform:translateX(6px);
}

/* LOGOUT */
.sidebar a.logout{
    margin-top:auto;
    background:#e63946;
    color:white;
    text-align:center;
    font-weight:bold;
}

.sidebar a.logout:hover{
    background:#c92a3a;
}

/* CONTENIDO */
.content{
    margin-left:270px;
    padding:30px;
}

/* TOPBAR */
.topbar{
    background:white;
    padding:15px 20px;
    border-radius:15px;
    box-shadow:0 4px 12px rgba(0,0,0,0.08);

    margin-bottom:20px;
}

.topbar h3{
    margin:0;
    color:#1d3557;
}

/* CARD */
.card-box{
    background:white;
    padding:20px;
    border-radius:18px;
    box-shadow:0 4px 15px rgba(0,0,0,0.08);
}

/* TABLA */
table{
    background:white;
    border-radius:10px;
    overflow:hidden;
}

thead{
    background:#1d3557 !important;
    color:white;
}

/* BOTONES */
.btn{
    border-radius:10px;
    font-weight:600;
}

.btn-danger{
    background:#e63946;
    border:none;
}

.btn-danger:hover{
    background:#c92a3a;
}

.btn-primary{
    background:#457b9d;
    border:none;
}

.btn-primary:hover{
    background:#1d3557;
}

.btn-secondary{
    border:none;
}
.sidebar::-webkit-scrollbar{
    width:8px;
}

.sidebar::-webkit-scrollbar-track{
    background: rgba(241, 250, 238, 0.1);
    border-radius:10px;
}

.sidebar::-webkit-scrollbar-thumb{
    background: #1d3557;
    border-radius:10px;
    transition:0.3s;
}
</style>

</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">

    <h2>Panel de administracion</h2>

    <div class="menu">
        <a href="index.jsp"><i class="fas fa-home"></i> Inicio</a>
        <a href="agregarMascota.jsp"><i class="fas fa-plus"></i> Mascotas</a>
        <a href="agregarTipo.jsp"><i class="fas fa-tags"></i> Tipos</a>
        <a href="listarTipos.jsp"><i class="fas fa-list"></i> Ver Tipos</a>
        <a href="agregarPropietario.jsp"><i class="fas fa-user"></i> Propietarios</a>
        <a href="listarPropietarios.jsp"><i class="fas fa-users"></i> Ver Propietarios</a>
        <a href="agregarProfesional.jsp"><i class="fas fa-user-md"></i> Profesionales</a>
        <a href="listarProfesionales.jsp"><i class="fas fa-stethoscope"></i> Ver Profesionales</a>
        <a href="agregarTratamiento.jsp"><i class="fas fa-syringe"></i> Tratamientos</a>
        <a href="listarTratamientos.jsp"><i class="fas fa-notes-medical"></i> Ver Tratamientos</a>
        <a href="asignarTratamiento.jsp"><i class="fas fa-notes-medical"></i> Asignar Tratamientos</a>
        <a href="listarCitas.jsp"><i class="fas fa-calendar"></i> Citas</a>
    </div>

    <a href="svCerrarSesion" class="logout">
        <i class="fas fa-sign-out-alt"></i> Cerrar sesión
    </a>

</div>

<!-- CONTENIDO -->
<div class="content">

    <div class="topbar">
        <h3>
            <i class="fas fa-calendar-check"></i>
            Tratamientos Agendados
        </h3>
    </div>

    <div class="card-box">

        <!-- BOTONES -->
        <div class="mb-3 d-flex justify-content-between">

            <a href="index.jsp" class="btn btn-secondary">
                <i class="fas fa-arrow-left"></i> Volver
            </a>

        </div>

        <!-- TABLA -->
        <table class="table table-hover table-striped">

            <thead>
                <tr>
                    <th>Mascota</th>
                    <th>Propietario</th>
                    <th>Tratamiento</th>
                    <th>Fecha</th>
                    <th>Profesional</th>
                    <th>Acciones</th>
                </tr>
            </thead>

            <tbody>

            <%
                Connection con = new ConexionBD().getConexion();
                Statement st = con.createStatement();

                String sql = "SELECT " +
                             "m.idMascota, " +
                             "t.idTx, " +
                             "m.nombre AS mascota, " +
                             "p.nombres, " +
                             "p.apellidos, " +
                             "t.nombreTx, " +
                             "mt.fechaTx, " +
                             "pr.nombreProfesional, " +
                             "pr.apellidoProfesional " +
                             "FROM MascotaTratamientos mt " +
                             "JOIN mascota m ON mt.idMascota = m.idMascota " +
                             "JOIN propietario p ON m.idPropietario = p.idPropietario " +
                             "JOIN tratamientos t ON mt.idTx = t.idTx " +
                             "JOIN profesionales pr ON t.idProfesional = pr.idProfesional";

                ResultSet rs = st.executeQuery(sql);

                while (rs.next()) {
            %>

                <tr>

                    <td><%= rs.getString("mascota") %></td>

                    <td>
                        <%= rs.getString("nombres") %>
                        <%= rs.getString("apellidos") %>
                    </td>

                    <td><%= rs.getString("nombreTx") %></td>

                    <td><%= rs.getString("fechaTx") %></td>

                    <td>
                        <%= rs.getString("nombreProfesional") %>
                        <%= rs.getString("apellidoProfesional") %>
                    </td>

                    <td>

                        <a href="svBorrarCita?idMascota=<%=rs.getInt("idMascota")%>&idTx=<%=rs.getInt("idTx")%>"
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('¿Eliminar cita?')">

                            <i class="fas fa-trash"></i>

                        </a>

                    </td>

                </tr>

            <%
                }
            %>

            </tbody>

        </table>

    </div>

</div>

</body>
</html>
