<%-- 
    Document   : verCitasMascota
    Created on : 9/05/2026, 11:35:33?a. m.
    Author     : Asus
--%>

<%@page import="java.sql.*"%>
<%@page import="Model.ConexionBD"%>

<%
    int idMascota =
        Integer.parseInt(request.getParameter("idMascota"));
%>

<!DOCTYPE html>
<html>
<head>

    <title>Citas Mascota</title>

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

        /* TOPBAR */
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

        .topbar-actions{
            display:flex;
            gap:12px;
        }

        .btn-custom{
            padding:10px 18px;

            border-radius:12px;
            text-decoration:none;
            font-weight:bold;

            transition:0.3s;
        }

        .btn-back{
            background:#457b9d;
            color:white;
        }

        .btn-back:hover{
            background:#1d3557;
            color:white;
            transform:translateY(-2px);
        }

        .btn-logout{
            background:#e63946;
            color:white;
        }

        .btn-logout:hover{
            background:#c92a3a;
            color:white;
            transform:translateY(-2px);
        }

        /* CONTENIDO */
        .container-custom{
            width:95%;
            max-width:1200px;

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
        }

        .table td{
            padding:15px !important;
            vertical-align:middle;
        }

        /* MENSAJE */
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
            <i class="fas fa-calendar-alt"></i>
            Citas de la Mascota
        </h2>

        <div class="topbar-actions">

            <a href="misMascotas.jsp" class="btn-custom btn-back">
                <i class="fas fa-arrow-left"></i>
                Volver
            </a>

            <a href="svCerrarSesion" class="btn-custom btn-logout">
                <i class="fas fa-sign-out-alt"></i>
                Cerrar Sesión
            </a>

        </div>

    </div>

    <!-- CONTENIDO -->
    <div class="container-custom">

        <div class="card-box">

            <h3 class="section-title">
                <i class="fas fa-notes-medical"></i>
                Historial de Tratamientos
            </h3>

            <table class="table table-hover align-middle">

                <thead>
                    <tr>
                        <th>Tratamiento</th>
                        <th>Fecha</th>
                        <th>Profesional</th>
                    </tr>
                </thead>

                <tbody>

                <%

                    try{

                        Connection con = ConexionBD.getConexion();

                        String sql =
                        "SELECT " +
                        "tx.nombreTx, " +
                        "mt.fechaTx, " +
                        "p.nombreProfesional, " +
                        "p.apellidoProfesional " +
                        "FROM MascotaTratamientos mt " +
                        "INNER JOIN tratamientos tx " +
                        "ON mt.idTx = tx.idTx " +
                        "INNER JOIN profesionales p " +
                        "ON tx.idProfesional = p.idProfesional " +
                        "WHERE mt.idMascota=?";

                        PreparedStatement ps = con.prepareStatement(sql);

                        ps.setInt(1, idMascota);

                        ResultSet rs = ps.executeQuery();

                        boolean hayDatos = false;

                        while(rs.next()){

                            hayDatos = true;
                %>

                    <tr>

                        <td>
                            <strong>
                                <%=rs.getString("nombreTx")%>
                            </strong>
                        </td>

                        <td>
                            <%=rs.getString("fechaTx")%>
                        </td>

                        <td>
                            <%=rs.getString("nombreProfesional")%>
                            <%=rs.getString("apellidoProfesional")%>
                        </td>

                    </tr>

                <%
                        }

                        if(!hayDatos){
                %>

                    <tr>
                        <td colspan="3">

                            <div class="empty-box">

                                <i class="fas fa-calendar-times fa-2x mb-3"></i>

                                <br>

                                No hay citas registradas para esta mascota.

                            </div>

                        </td>
                    </tr>

                <%
                        }

                        rs.close();
                        ps.close();
                        con.close();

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