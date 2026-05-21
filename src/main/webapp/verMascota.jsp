<%-- 
    Document   : verMascota
    Created on : 26/04/2026, 11:02:37 a. m.
    Author     : Asus
--%>

<%@page import="Controllers.Mascota"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Ver Mascota</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

<style>
body{
    margin:0;
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #a8dadc 0%, #f1faee 100%);
}

/* CONTENEDOR GENERAL */
.content{
    padding:40px;
}

/* CARD PRINCIPAL */
.pet-card{
    max-width:900px;
    margin:auto;
    background:white;
    border-radius:20px;
    box-shadow:0 6px 20px rgba(0,0,0,0.12);
    overflow:hidden;
}

/* IMAGEN */
.pet-img{
    width:100%;
    height:100%;
    object-fit:cover;
    background:#f1faee;
}

/* HEADER */
.pet-header{
    background:#457b9d;
    color:white;
    padding:20px;
}

.pet-header h3{
    margin:0;
}

/* INFO */
.pet-info{
    padding:25px;
}

.pet-info p{
    margin-bottom:10px;
    font-size:16px;
}

/* BOTÓN */
.btn-back{
    background:#457b9d;
    color:white;
    border:none;
    padding:10px 15px;
    border-radius:10px;
    text-decoration:none;
    display:inline-block;
    margin-top:15px;
    transition:0.3s;
}

.btn-back:hover{
    background:#1d3557;
}

/* ALERTA */
.alert-box{
    max-width:700px;
    margin:auto;
    margin-top:50px;
}
</style>
</head>

<body>

<div class="content">

<%
    Mascota mascota = (Mascota) request.getAttribute("mascota");

    if (mascota != null) {
%>

<div class="pet-card">

    <div class="row g-0">

        <!-- IMAGEN -->
        <div class="col-md-4">
            <img src="<%= mascota.getFoto() %>" class="pet-img">
        </div>

        <!-- INFO -->
        <div class="col-md-8">

            <div class="pet-header">
                <h3><i class="fas fa-paw"></i> <%= mascota.getNombre() %></h3>
            </div>

            <div class="pet-info">

                <p><strong>ID:</strong> <%= mascota.getIdMascota() %></p>
                <p><strong>Raza:</strong> <%= mascota.getRaza() %></p>
                <p><strong>Edad:</strong> <%= mascota.getEdad() %> años</p>
                <p><strong>Tipo:</strong> <%= mascota.getTipo() %></p>
                <p><strong>Género:</strong> <%= mascota.getGenero() %></p>

                <a href="index.jsp" class="btn-back">
                    <i class="fas fa-arrow-left"></i> Volver
                </a>

            </div>

        </div>

    </div>

</div>

<%
    } else {
%>

<div class="alert alert-danger alert-box">
    No se encontró la mascota
</div>

<%
    }
%>

</div>

</body>
</html>