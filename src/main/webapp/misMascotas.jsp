<%-- 
    Document   : misMascotas
    Created on : 9/05/2026, 11:35:04?a. m.
    Author     : Asus
--%>

<%@page import="java.sql.*"%>
<%@page import="Model.ConexionBD"%>

<%
    Integer idPropietario =
        (Integer) session.getAttribute("idPropietario");

    if(idPropietario == null){

        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>

    <title>Mis Mascotas</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <style>

        body{
            margin:0;
            font-family:'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #a8dadc 0%, #f1faee 100%);
        }

        /* NAVBAR */
        .topbar{
            display:flex;
            justify-content:space-between;
            align-items:center;

            margin:25px;

            background:white;
            padding:18px 25px;

            border-radius:18px;

            box-shadow:0 4px 15px rgba(0,0,0,0.08);
        }

        .topbar h2{
            margin:0;
            color:#1d3557;
            font-weight:bold;
        }

        .logout{
            background:#e63946;
            color:white;

            padding:10px 18px;

            border-radius:12px;
            text-decoration:none;
            font-weight:bold;

            transition:0.3s;
        }

        .logout:hover{
            background:#c92a3a;
            transform:translateY(-2px);
            color:white;
        }

        /* CONTENIDO */
        .container-custom{
            width:95%;
            max-width:1250px;

            margin:auto;
            margin-bottom:40px;
        }

        .card-box{
            background:white;

            padding:30px;

            border-radius:22px;

            box-shadow:0 4px 18px rgba(0,0,0,0.08);
        }

        .section-title{
            color:#1d3557;
            font-weight:bold;
            margin-bottom:25px;
        }

        /* TABLA */
        .table{
            overflow:hidden;
            border-radius:15px;
        }

        .table thead{
            background:#1d3557;
            color:white;
        }

        .table th{
            padding:16px !important;
            vertical-align:middle;
        }

        .table td{
            vertical-align:middle;
            padding:15px !important;
        }

        .pet-img{
            width:120px;
            height:120px;

            object-fit:cover;

            border-radius:15px;

            border:4px solid #a8dadc;
        }

        .btn-citas{
            background:#457b9d;
            color:white;

            border:none;
            border-radius:10px;

            padding:10px 16px;

            font-weight:600;

            transition:0.3s;
        }

        .btn-citas:hover{
            background:#1d3557;
            transform:translateY(-2px);
            color:white;
        }

        .empty-box{
            background:#f1faee;
            padding:30px;
            border-radius:15px;
            text-align:center;
            color:#1d3557;
            font-weight:600;
        }

    </style>

</head>

<body>

    <!-- TOPBAR -->
    <div class="topbar">

        <h2>
            <i class="fas fa-paw"></i>
            Mis Mascotas
        </h2>

        <a href="svCerrarSesion" class="logout">
            <i class="fas fa-sign-out-alt"></i>
            Cerrar Sesión
        </a>

    </div>

    <!-- CONTENIDO -->
    <div class="container-custom">

        <div class="card-box">

            <h3 class="section-title">
                <i class="fas fa-dog"></i>
                Mascotas Registradas
            </h3>

            <table class="table table-hover align-middle">

                <thead>
                    <tr>
                        <th>Nombre</th>
                        <th>Raza</th>
                        <th>Edad</th>
                        <th>Género</th>
                        <th>Foto</th>
                        <th>Citas</th>
                    </tr>
                </thead>

                <tbody>

                <%

                    boolean hayMascotas = false;

                    try{

                        Connection con = ConexionBD.getConexion();

                        String sql =
                        "SELECT * FROM mascota WHERE idPropietario=?";

                        PreparedStatement ps = con.prepareStatement(sql);

                        ps.setInt(1, idPropietario);

                        ResultSet rs = ps.executeQuery();

                        while(rs.next()){

                            hayMascotas = true;
                %>

                    <tr>

                        <td>
                            <strong>
                                <%=rs.getString("nombre")%>
                            </strong>
                        </td>

                        <td><%=rs.getString("raza")%></td>

                        <td>
                            <%=rs.getInt("edad")%> años
                        </td>

                        <td><%=rs.getString("genero")%></td>

                        <td>

                            <img
                                src="<%=rs.getString("foto")%>"
                                class="pet-img"
                            >

                        </td>

                        <td>

                            <a 
                                href="verCitasMascota.jsp?idMascota=<%=rs.getInt("idMascota")%>"
                                class="btn btn-citas"
                            >

                                <i class="fas fa-calendar-alt"></i>
                                Ver citas

                            </a>

                        </td>

                    </tr>

                <%
                        }

                        if(!hayMascotas){
                %>

                    <tr>
                        <td colspan="6">

                            <div class="empty-box">

                                <i class="fas fa-paw fa-2x mb-3"></i>

                                <br>

                                No tienes mascotas registradas.

                            </div>

                        </td>
                    </tr>

                <%
                        }

                    }catch(Exception e){

                        e.printStackTrace();

                    }
                %>

                </tbody>

            </table>

        </div>

    </div>

</body>
</html>
