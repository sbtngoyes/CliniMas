<%-- index.jsp --%>
<%@page import="java.util.List"%>
<%@page import="Controllers.Mascota"%>
<%@page import="Controllers.GestionarMascotas"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Clínica Veterinaria</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

<style>
body{
    margin:0;
    font-family: 'Segoe UI', sans-serif;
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
    box-shadow: 4px 0 15px rgba(0,0,0,0.15);

    display:flex;
    flex-direction:column;
    overflow-y:auto;
}
/* SCROLL BAR SIDEBAR */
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


/* TITULO */
.sidebar h2{
    font-size:20px;
    margin-bottom:25px;
    color:#f1faee;
    text-align:center;
    font-weight:bold;
}

/* MENÚ */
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
    background: rgba(241, 250, 238, 0.12);
}

.sidebar a:hover{
    background:#f1faee;
    color:#1d3557;
    transform:translateX(6px);
}

/* LOGOUT ABAJO */
.sidebar a.logout{
    margin-top:auto !important;

    background:#e63946 !important;
    color:white !important;

    padding:12px 15px;
    border-radius:12px;

    text-decoration:none;
    font-weight:bold;
    text-align:center;

    display:block;

    transition:0.25s ease;
    box-shadow:0 4px 10px rgba(230,57,70,0.25);
}

.sidebar a.logout:hover{
    background:#c92a3a !important;
    transform:translateY(-2px);
    box-shadow:0 6px 14px rgba(230,57,70,0.35);
}

/* CONTENIDO */
.content{
    margin-left:270px;
    padding:30px;
}

/* TOPBAR */
.topbar{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:20px;

    background:white;
    padding:15px 20px;
    border-radius:15px;
    box-shadow:0 4px 12px rgba(0,0,0,0.08);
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

.btn-custom{
    border-radius:10px;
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
        <h3><i class="fas fa-paw"></i> ClíniMas</h3>
    </div>

    <%
        String msg = request.getParameter("msg");
        if("tipo_ok".equals(msg)){
    %>
        <div class="alert alert-success">Tipo agregado correctamente</div>
    <% } %>

    <%
        String resultado = (String) request.getAttribute("resultado");
        if (resultado != null) {
    %>
        <div class="alert alert-info"><%= resultado %></div>
    <% } %>

    <!-- BOTÓN -->
    <div class="mb-3">
        <a href="agregarMascota.jsp" class="btn btn-primary btn-custom">
            <i class="fas fa-plus-circle"></i> Agregar Mascota
        </a>
    </div>

    <!-- TABLA -->
    <div class="card-box">

        <h4 class="mb-3">Lista de Mascotas</h4>

        <table class="table table-hover table-striped">

            <thead>
                <tr>
                    <th>Id</th>
                    <th>Nombre</th>
                    <th>Raza</th>
                    <th>Edad</th>
                    <th>Tipo</th>
                    <th>Género</th>
                    <th>Propietario</th>
                    <th>Acciones</th>
                </tr>
            </thead>

            <tbody>
            <%
                GestionarMascotas gestionar = new GestionarMascotas();
                List<Mascota> lista = gestionar.listarMascotas();

                for (Mascota m : lista) {
            %>
                <tr>
                    <td><%= m.getIdMascota() %></td>
                    <td><%= m.getNombre() %></td>
                    <td><%= m.getRaza() %></td>
                    <td><%= m.getEdad() %></td>
                    <td><%= m.getTipo() %></td>
                    <td><%= m.getGenero() %></td>
                    <td><%= m.getNombrePropietario() %></td>

                    <td>
                        <a href="svVerMascota?id=<%= m.getIdMascota() %>" class="btn btn-info btn-sm">
                            <i class="fas fa-eye"></i>
                        </a>

                        <a href="svEditarMascota?id=<%= m.getIdMascota() %>" class="btn btn-warning btn-sm">
                            <i class="fas fa-edit"></i>
                        </a>

                        <a href="svBorrarMascota?id=<%= m.getIdMascota() %>" 
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('¿Estás seguro de borrar esta mascota?')">
                            <i class="fas fa-trash"></i>
                        </a>
                    </td>
                </tr>
            <% } %>
            </tbody>

        </table>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>