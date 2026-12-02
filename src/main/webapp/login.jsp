
<%@page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Iniciar sesión | Emercred</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/emercred.login.css">

    <style>
        /* LOGO */
        .brand-logo {
            display: flex;
            justify-content: center;
            align-items: center;
            margin-bottom: 10px !important;
        }

        .brand-logo img {
            width: 300px;
            height: 135px;
            object-fit: contain;
            display: block;
        }

        /* ENCABEZADO */
        .form-heading {
            margin-top: 0 !important;
        }
    </style>
</head>

<body>

    <main class="login-page">

        <section class="login-card">

            <!-- Logo de la empresa -->
            <div class="brand-logo">
                <img
                    src="${pageContext.request.contextPath}/assets/img/Logo.png"
                    alt="Logo de EMERCRED">
            </div>

            <!-- Encabezado -->
            <div class="form-heading">
                <h1>Bienvenido</h1>
                <p>
                    Ingresa tus credenciales para acceder a la plataforma.
                </p>
            </div>

            <!-- Mensajes de error -->
            <%
                String error = request.getParameter("error");

                if ("campos".equals(error)) {
            %>
                <div class="error-message" role="alert">
                    Por favor, ingresa tu usuario y contraseña.
                </div>
            <%
                } else if ("credenciales".equals(error)) {
            %>
                <div class="error-message" role="alert">
                    Usuario o contraseña incorrectos, o cuenta inactiva.
                </div>
            <%
                }
            %>

            <!-- Formulario -->
            <form action="${pageContext.request.contextPath}/login"
                  method="POST">

                <div class="form-group">
                    <label for="txtUsuario">Usuario</label>

                    <div class="input-wrapper">

                        <svg viewBox="0 0 24 24" aria-hidden="true">
                            <circle cx="12" cy="8" r="4"></circle>
                            <path d="M4 21c0-4.2 3.6-7 8-7s8 2.8 8 7"></path>
                        </svg>

                        <input
                            type="text"
                            id="txtUsuario"
                            name="txtUsuario"
                            placeholder="Ingresa tu nombre de usuario"
                            autocomplete="username"
                            maxlength="60"
                            required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="txtContra">Contraseña</label>

                    <div class="input-wrapper password-wrapper">

                        <svg viewBox="0 0 24 24" aria-hidden="true">
                            <rect x="4" y="10" width="16" height="11" rx="2"></rect>
                            <path d="M8 10V7a4 4 0 0 1 8 0v3"></path>
                        </svg>

                        <input
                            type="password"
                            id="txtContra"
                            name="txtContra"
                            placeholder="Ingresa tu contraseña"
                            autocomplete="current-password"
                            required>

                        <button
                            type="button"
                            class="toggle-password"
                            id="togglePassword"
                            aria-label="Mostrar contraseña">
                            Mostrar
                        </button>

                    </div>

                    <div class="forgot-password">
                        <a href="${pageContext.request.contextPath}/recuperarPassword.jsp">
                            ¿Olvidaste tu contraseña?
                        </a>
                    </div>
                </div>

                <button type="submit" class="login-button">
                    Iniciar sesión
                    <span>→</span>
                </button>

            </form>

            <!-- Seguridad -->
            <div class="copyright">
                © 2026 Emercred. Todos los derechos reservados.
            </div>

        </section>

    </main>

    <!-- Mostrar y ocultar contraseña -->
    <script>
        const togglePassword = document.getElementById("togglePassword");
        const passwordInput = document.getElementById("txtContra");

        togglePassword.addEventListener("click", function () {

            const mostrar = passwordInput.type === "password";

            passwordInput.type = mostrar ? "text" : "password";

            togglePassword.textContent = mostrar ? "Ocultar" : "Mostrar";

            togglePassword.setAttribute(
                "aria-label",
                mostrar ? "Ocultar contraseña" : "Mostrar contraseña"
            );
        });
    </script>

</body>
</html>
