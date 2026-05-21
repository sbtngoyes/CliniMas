<%-- 
    Document   : citasProfesional
    Created on : 9/05/2026, 11:34:16?a. m.
    Author     : Asus
--%>

<%@page import="java.sql.*"%>
<%@page import="Model.ConexionBD"%>

<%
    Integer idProfesional =
        (Integer) session.getAttribute("idProfesional");

    if(idProfesional == null){

        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>

    <title>Citas Profesional</title>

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
            max-width:1100px;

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

        /* VACÍO */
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
            <i class="fas fa-calendar-check"></i>
            Mis Citas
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
                <i class="fas fa-stethoscope"></i>
                Citas Agendadas
            </h3>

            <table class="table table-hover align-middle">

                <thead>
                    <tr>
                        <th>Mascota</th>
                        <th>Tratamiento</th>
                        <th>Fecha</th>
                    </tr>
                </thead>

                <tbody>

                <%

                    boolean hayDatos = false;

                    try{

                        Connection con = ConexionBD.getConexion();

                        String sql =
                        "SELECT m.nombre, tx.nombreTx, mt.fechaTx " +
                        "FROM MascotaTratamientos mt " +
                        "INNER JOIN mascota m " +
                        "ON mt.idMascota = m.idMascota " +
                        "INNER JOIN tratamientos tx " +
                        "ON mt.idTx = tx.idTx " +
                        "WHERE tx.idProfesional = ?";

                        PreparedStatement ps = con.prepareStatement(sql);

                        ps.setInt(1, idProfesional);

                        ResultSet rs = ps.executeQuery();

                        while(rs.next()){

                            hayDatos = true;
                %>

                    <tr>

                        <td>
                            <strong>
                                <%=rs.getString(1)%>
                            </strong>
                        </td>

                        <td>
                            <%=rs.getString(2)%>
                        </td>

                        <td>
                            <%=rs.getString(3)%>
                        </td>

                    </tr>

                <%
                        }

                    }catch(Exception e){

                        e.printStackTrace();

                    }

                    if(!hayDatos){
                %>

                    <tr>

                        <td colspan="3">

                            <div class="empty-box">

                                <i class="fas fa-calendar-times fa-2x mb-3"></i>

                                <br>

                                No hay ninguna cita agendada.

                            </div>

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
