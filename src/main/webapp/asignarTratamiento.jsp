<%-- 
    Document   : asignarTratamiento
    Created on : 4/05/2026, 10:41:29 a. m.
    Author     : INTERNET
--%>

<%@page import="Model.ConexionBD"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Asignar Tratamiento</title>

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
    padding:30px;
    border-radius:18px;
    box-shadow:0 4px 15px rgba(0,0,0,0.08);
}

/* FORM */
.form-label{
    font-weight:600;
    color:#1d3557;
}

.form-control,
.form-select{
    border-radius:10px;
    padding:12px;
    border:1px solid #ced4da;
}

.form-control:focus,
.form-select:focus{
    border-color:#457b9d;
    box-shadow:0 0 0 0.2rem rgba(69,123,157,0.25);
}

/* BOTONES */
.btn{
    border-radius:10px;
    padding:10px 18px;
    font-weight:600;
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
            <i class="fas fa-calendar-plus"></i>
            Asignar Tratamiento
        </h3>
    </div>

    <div class="card-box">

        <%
            if(request.getAttribute("resultado") != null){
        %>

        <div class="alert alert-info">
            <%= request.getAttribute("resultado") %>
        </div>

        <%
            }
        %>

        <form action="svAsignarTratamiento" method="post">

            <%
                Connection con = new ConexionBD().getConexion();
                Statement st = con.createStatement();
            %>

            <!-- MASCOTA -->
            <div class="mb-3">

                <label class="form-label">
                    Mascota
                </label>

                <select name="idMascota" class="form-select" required>

                    <%
                        ResultSet rs = st.executeQuery("SELECT * FROM mascota");

                        while (rs.next()) {
                    %>

                    <option value="<%=rs.getInt("idMascota")%>">
                        <%=rs.getString("nombre")%>
                    </option>

                    <%
                        }
                    %>

                </select>

            </div>

            <!-- TRATAMIENTO -->
            <div class="mb-3">

                <label class="form-label">
                    Tratamiento
                </label>

                <select name="idTx" class="form-select" required>

                    <%
                        rs = st.executeQuery("SELECT * FROM tratamientos");

                        while (rs.next()) {
                    %>

                    <option value="<%=rs.getInt("idTx")%>">
                        <%=rs.getString("nombreTx")%>
                    </option>

                    <%
                        }
                    %>

                </select>

            </div>

            <!-- FECHA -->
            <div class="mb-4">

                <label class="form-label">
                    Fecha
                </label>

                <input type="datetime-local"
                       name="fechaTx"
                       class="form-control"
                       required>

            </div>

            <!-- BOTONES -->
            <button type="submit" class="btn btn-primary">
                <i class="fas fa-save"></i> Asignar
            </button>

            <a href="index.jsp" class="btn btn-secondary ms-2">
                <i class="fas fa-arrow-left"></i> Volver
            </a>

        </form>

    </div>

</div>

</body>
</html>
