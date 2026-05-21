<%-- 
    Document   : login
    Created on : 9/05/2026, 11:25:25 a. m.
    Author     : Asus
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login Clínica</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <style>

        body{
            margin:0;
            height:100vh;

            display:flex;
            justify-content:center;
            align-items:center;

            font-family:'Segoe UI', sans-serif;

            background: linear-gradient(135deg, #a8dadc 0%, #f1faee 100%);
        }

        .login-container{
            width:100%;
            max-width:420px;
            padding:20px;
        }

        .login-card{
            background:white;
            padding:40px;
            border-radius:25px;

            box-shadow:0 10px 30px rgba(0,0,0,0.12);

            animation:fadeIn 0.5s ease;
        }

        .logo{
            width:90px;
            height:90px;

            margin:0 auto 20px;

            border-radius:50%;

            background: linear-gradient(135deg, #457b9d, #1d3557);

            display:flex;
            justify-content:center;
            align-items:center;

            color:white;
            font-size:35px;

            box-shadow:0 5px 15px rgba(69,123,157,0.3);
        }

        h2{
            text-align:center;
            color:#1d3557;
            margin-bottom:8px;
            font-weight:bold;
        }

        .subtitle{
            text-align:center;
            color:#6c757d;
            margin-bottom:30px;
            font-size:15px;
        }

        .form-label{
            font-weight:600;
            color:#1d3557;
        }

        .form-control{
            border-radius:12px;
            padding:12px;
            border:1px solid #dce3e7;

            transition:0.3s;
        }

        .form-control:focus{
            border-color:#457b9d;
            box-shadow:0 0 0 0.2rem rgba(69,123,157,0.2);
        }

        .input-group-text{
            border-radius:12px 0 0 12px;
            background:#f1faee;
            color:#457b9d;
            border:1px solid #dce3e7;
        }

        .btn-login{
            width:100%;
            padding:12px;

            border:none;
            border-radius:12px;

            background: linear-gradient(135deg, #457b9d, #1d3557);

            color:white;
            font-weight:bold;
            font-size:16px;

            transition:0.3s;
        }

        .btn-login:hover{
            transform:translateY(-2px);
            box-shadow:0 8px 20px rgba(29,53,87,0.25);
        }

        .error{
            margin-top:20px;

            background:#ffe5e8;
            color:#e63946;

            padding:12px;
            border-radius:10px;

            text-align:center;
            font-weight:600;
        }

        @keyframes fadeIn{
            from{
                opacity:0;
                transform:translateY(20px);
            }
            to{
                opacity:1;
                transform:translateY(0);
            }
        }

    </style>
</head>

<body>

    <div class="login-container">

        <div class="login-card">

            <div class="logo">
                <i class="fas fa-paw"></i>
            </div>

            <h2>ClíniMas</h2>

            <p class="subtitle">
                Sistema de gestión veterinaria
            </p>

            <form action="svLogin" method="POST">

                <div class="mb-3">
                    <label class="form-label">
                        Usuario
                    </label>

                    <div class="input-group">

                        <span class="input-group-text">
                            <i class="fas fa-user"></i>
                        </span>

                        <input 
                            type="text" 
                            name="usuario" 
                            class="form-control"
                            placeholder="Ingrese su usuario"
                            required>

                    </div>
                </div>

                <div class="mb-4">
                    <label class="form-label">
                        Contraseña
                    </label>

                    <div class="input-group">

                        <span class="input-group-text">
                            <i class="fas fa-lock"></i>
                        </span>

                        <input 
                            type="password" 
                            name="clave" 
                            class="form-control"
                            placeholder="Ingrese su contraseña"
                            required>

                    </div>
                </div>

                <button type="submit" class="btn-login">
                    <i class="fas fa-sign-in-alt"></i>
                    Ingresar
                </button>

            </form>

            <%
                String error = (String) request.getAttribute("error");

                if(error != null){
            %>

                <div class="error">
                    <i class="fas fa-exclamation-circle"></i>
                    <%= error %>
                </div>

            <%
                }
            %>

        </div>

    </div>

</body>
</html>