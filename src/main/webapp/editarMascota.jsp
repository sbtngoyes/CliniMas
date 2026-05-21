<%-- 
    Document   : editarMascota
    Created on : 25/04/2026, 8:09:44 p. m.
    Author     : Asus
--%>

<%@page import="Controllers.GestionarPropietarios"%>
<%@page import="Controllers.GestionarTipos"%>
<%@page import="Controllers.Propietario"%>
<%@page import="java.util.List"%>
<%@page import="Controllers.tipoMascota"%>
<%@page import="Controllers.Mascota"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Editar Mascota</title>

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
    background: rgba(241, 250, 238, 0.12);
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

/* CARD FORM */
.card-box{
    background:white;
    padding:25px;
    border-radius:18px;
    box-shadow:0 4px 15px rgba(0,0,0,0.08);
}

/* INPUTS */
input, select{
    width:100%;
    padding:10px;
    margin-top:5px;
    margin-bottom:15px;
    border-radius:10px;
    border:1px solid #ccc;
    outline:none;
}

input:focus, select:focus{
    border-color:#457b9d;
    box-shadow:0 0 5px rgba(69,123,157,0.3);
}

/* BOTONES */
.btn-primary{
    background:#457b9d;
    border:none;
    border-radius:10px;
    padding:10px 15px;
}

.btn-primary:hover{
    background:#1d3557;
}

.btn-success{
    border-radius:10px;
}

.btn-secondary{
    border-radius:10px;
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


/* TITULO */
.sidebar h2{
    font-size:20px;
    margin-bottom:25px;
    color:#f1faee;
    text-align:center;
    font-weight:bold;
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
        <h3><i class="fas fa-edit"></i> Editar Mascota</h3>
    </div>

<%
    String resultado = (String) request.getAttribute("resultado");
    if (resultado != null) {
%>
    <div class="alert alert-info"><%= resultado %></div>
<%
    }

    Mascota mascota = (Mascota) request.getAttribute("mascota");

    if (mascota != null) {
%>

    <div class="card-box">

        <form action="svActualizarMascota" method="POST">

            <label>Nombre</label>
            <input type="text" name="nombre" value="<%= mascota.getNombre() %>" required>

            <label>Raza</label>
            <input type="text" name="raza" value="<%= mascota.getRaza() %>" required>

            <label>Edad</label>
            <input type="number" name="edad" value="<%= mascota.getEdad() %>" required>

            <%
                GestionarTipos gti = new GestionarTipos();
                List<tipoMascota> tipos = gti.listarTipos();
            %>

            <label>Tipo</label>
            <select name="tipo" required>
                <option value="">Seleccione</option>
                <% for(tipoMascota t : tipos){ %>
                    <option value="<%= t.getIdTipoMascota() %>"
                        <%= t.getNombre().equals(mascota.getTipo()) ? "selected" : "" %>>
                        <%= t.getNombre() %>
                    </option>
                <% } %>
            </select>

            <label>Género</label>
            <select name="genero" required>
                <option value="">Seleccione</option>
                <option value="Macho" <%= "Macho".equals(mascota.getGenero()) ? "selected" : "" %>>Macho</option>
                <option value="Hembra" <%= "Hembra".equals(mascota.getGenero()) ? "selected" : "" %>>Hembra</option>
            </select>

            <label>Foto URL</label>
            <input type="text" name="foto" value="<%= mascota.getFoto() %>" required>

            <%
                GestionarPropietarios gpr = new GestionarPropietarios();
                List<Propietario> propietarios = gpr.listarPropietarios();
            %>

            <label>Propietario</label>
            <select name="idPropietario" required>
                <option value="">Seleccione</option>
                <% for(Propietario p : propietarios){ %>
                    <option value="<%= p.getIdPropietario() %>"
                        <%= p.getIdPropietario() == mascota.getIdPropietario() ? "selected" : "" %>>
                        <%= p.getNombres() %> <%= p.getApellidos() %>
                    </option>
                <% } %>
            </select>

            <input type="hidden" name="idMascota" value="<%= mascota.getIdMascota() %>">

            <button type="submit" class="btn btn-success">
                <i class="fas fa-check"></i> Guardar    
            </button>

            <a href="index.jsp" class="btn btn-secondary">
                Volver
            </a>

        </form>

    </div>

<%
    } else {
%>

    <div class="alert alert-warning">
        No se encontró la información de la mascota.
    </div>

<%
    }
%>

</div>

</body>
</html>
