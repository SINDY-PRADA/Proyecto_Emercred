<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpServletResponse" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String nivel = String.valueOf(session.getAttribute("nivel"));

    if (!"1".equals(nivel)) {
        response.sendError(HttpServletResponse.SC_FORBIDDEN,
                "No tienes permisos para acceder a este módulo.");
        return;
    }

    String usuario = session.getAttribute("username").toString();
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Editar usuario | EMERCRED</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/emercred.admin.css">

    <style>

        /* LOGO EMERCRED */
        .brand {
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px 10px;
            position: relative;
            background: transparent !important;
            border: none !important;
            box-shadow: none !important;
        }

        .brand-logo {
            width: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: visible;
            background: transparent !important;
            border: none !important;
            box-shadow: none !important;
        }

        .brand-logo::before,
        .brand-logo::after,
        .brand::before,
        .brand::after {
            content: none !important;
            display: none !important;
        }

        .brand-logo img {
            width: 150px;
            height: 110px;
            object-fit: contain;
            display: block;
            background: transparent !important;
            border: none !important;
            box-shadow: none !important;
        }

        .user-page-header {
            margin-bottom: 25px;
        }

        .user-page-header h1 {
            color: #142d4e;
            font-size: 25px;
            font-weight: 700;
            margin: 0 0 8px;
        }

        .user-page-header p {
            color: #718096;
            font-size: 13px;
            margin: 0;
        }

        .user-breadcrumb {
            color: #718096;
            font-size: 12px;
            margin-bottom: 12px;
        }

        .user-breadcrumb span {
            color: #1769aa;
            font-weight: 600;
        }

        .user-form-card {
            background: #fff;
            border: 1px solid #e6ebf2;
            border-radius: 14px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(20, 45, 78, .05);
        }

        .user-form-heading {
            display: flex;
            align-items: center;
            gap: 13px;
            margin-bottom: 28px;
        }

        .user-form-icon {
            width: 46px;
            height: 46px;
            border-radius: 12px;
            background: #eaf3fc;
            color: #1769aa;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .user-form-icon svg {
            width: 23px;
            height: 23px;
            fill: none;
            stroke: currentColor;
            stroke-width: 1.8;
            stroke-linecap: round;
            stroke-linejoin: round;
        }

        .user-form-heading h3 {
            color: #183b63;
            font-size: 17px;
            margin: 0 0 5px;
        }

        .user-form-heading p {
            color: #8290a3;
            font-size: 12px;
            margin: 0;
        }

        .form-section {
            margin-bottom: 27px;
        }

        .form-section-title {
            color: #183b63;
            font-size: 14px;
            font-weight: 700;
            margin: 0 0 18px;
            padding-bottom: 12px;
            border-bottom: 1px solid #edf0f5;
        }

        .user-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 20px;
        }

        .user-field {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .user-field label {
            color: #34445a;
            font-size: 12px;
            font-weight: 600;
        }

        .user-field label span {
            color: #e05252;
        }

        .user-field input,
        .user-field select {
            width: 100%;
            height: 44px;
            padding: 0 13px;
            border: 1px solid #dce3ed;
            border-radius: 8px;
            background: #fff;
            color: #26374d;
            font-family: inherit;
            font-size: 13px;
            outline: none;
            box-sizing: border-box;
            transition: .2s;
        }

        .user-field input:focus,
        .user-field select:focus {
            border-color: #2875c7;
            box-shadow: 0 0 0 3px rgba(40, 117, 199, .10);
        }

        .field-help {
            color: #8491a3;
            font-size: 11px;
        }

        .form-alert {
            padding: 13px 16px;
            margin-bottom: 22px;
            border-radius: 8px;
            color: #9b2c2c;
            background: #fff0f0;
            border: 1px solid #ffd5d5;
            font-size: 13px;
        }

        .form-actions {
            display: flex;
            justify-content: flex-end;
            align-items: center;
            gap: 12px;
            border-top: 1px solid #edf0f5;
            padding-top: 22px;
            margin-top: 10px;
        }

        .btn-save-user,
        .btn-cancel-user {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-height: 43px;
            padding: 0 22px;
            border-radius: 8px;
            font-family: inherit;
            font-size: 12px;
            font-weight: 700;
            text-decoration: none;
            cursor: pointer;
            transition: .2s;
        }

        .btn-save-user {
            background: #1769aa;
            color: #fff;
            border: none;
        }

        .btn-save-user:hover {
            background: #12568e;
        }

        .btn-cancel-user {
            background: #edf1f6;
            color: #46566b;
        }

        .btn-cancel-user:hover {
            background: #e1e7ef;
        }

        @media(max-width: 650px) {
            .user-grid {
                grid-template-columns: 1fr;
            }

            .user-form-card {
                padding: 20px;
            }

            .form-actions {
                flex-direction: column-reverse;
            }

            .btn-save-user,
            .btn-cancel-user {
                width: 100%;
                box-sizing: border-box;
            }
        }
    </style>
</head>

<body>

<div class="admin-layout">

    <!-- BARRA LATERAL -->
    <aside class="admin-sidebar" id="sidebar">

        <div class="brand">

            <div class="brand-logo">
                <img
                    src="${pageContext.request.contextPath}/assets/img/Logo.png"
                    alt="Logo EMERCRED">
            </div>

            <button class="sidebar-close" id="closeSidebar"
                    type="button" aria-label="Cerrar menú">
                &times;
            </button>
        </div>

        <div class="sidebar-section-label">MENÚ PRINCIPAL</div>

        <nav class="sidebar-nav">

            <a href="${pageContext.request.contextPath}/administrador?accion=dashboardAdmin"
               class="nav-link">
                <svg viewBox="0 0 24 24">
                    <rect x="3" y="3" width="7" height="7" rx="1"/>
                    <rect x="14" y="3" width="7" height="7" rx="1"/>
                    <rect x="14" y="14" width="7" height="7" rx="1"/>
                    <rect x="3" y="14" width="7" height="7" rx="1"/>
                </svg>
                <span>Dashboard</span>
            </a>

            <a href="${pageContext.request.contextPath}/usuario?accion=consultarUsuario"
               class="nav-link active">
                <svg viewBox="0 0 24 24">
                    <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                    <circle cx="9" cy="7" r="4"/>
                    <path d="M20 8v6m3-3h-6"/>
                </svg>
                <span>Usuarios</span>
            </a>

            <a href="${pageContext.request.contextPath}/cliente?accion=consultarCliente" class="nav-link">
                <svg viewBox="0 0 24 24">
                    <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                    <circle cx="9" cy="7" r="4"/>
                    <path d="M19 8v6m-3-3h6"/>
                </svg>
                <span>Clientes</span>
            </a>

            <a href="${pageContext.request.contextPath}/solicitud?accion=consultarSolicitud" class="nav-link">
                <svg viewBox="0 0 24 24">
                    <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                    <path d="M14 2v6h6"/>
                    <path d="M8 13h8M8 17h8"/>
                </svg>
                <span>Solicitudes de crédito</span>
            </a>

            <a href="${pageContext.request.contextPath}/entidadFinanciera?accion=listar" class="nav-link">
                <svg viewBox="0 0 24 24">
                    <path d="M3 10h18M5 10v9m5-9v9m4-9v9m5-9v9M3 21h18"/>
                    <path d="m12 3 9 5H3z"/>
                </svg>
                <span>Entidades financieras</span>
            </a>

            <a href="${pageContext.request.contextPath}/productoFinanciero?accion=listar" class="nav-link">
                <svg viewBox="0 0 24 24">
                    <rect x="2" y="5" width="20" height="14" rx="2"/>
                    <path d="M2 10h20"/>
                    <path d="M6 15h4"/>
                </svg>
                <span>Productos financieros</span>
            </a>

        </nav>

        <div class="sidebar-bottom">
            <div class="sidebar-section-label">CUENTA</div>

            <a href="${pageContext.request.contextPath}/sesion"
               class="nav-link logout-link">
                <svg viewBox="0 0 24 24">
                    <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/>
                    <path d="m16 17 5-5-5-5m5 5H9"/>
                </svg>
                <span>Cerrar sesión</span>
            </a>
        </div>

    </aside>


    <!-- CONTENIDO PRINCIPAL -->
    <main class="admin-main">

        <!-- BARRA SUPERIOR -->
        <header class="topbar">

            <div class="topbar-left">

                <button class="menu-toggle" id="menuToggle"
                        type="button" aria-label="Abrir menú">
                    <svg viewBox="0 0 24 24">
                        <path d="M4 6h16M4 12h16M4 18h16"/>
                    </svg>
                </button>

                <div>
                    <span class="topbar-eyebrow">
                        EMERCRED / ADMINISTRACIÓN
                    </span>
                    <h2>Panel de administración</h2>
                </div>

            </div>

            <div class="topbar-right">

                <div class="topbar-date" id="currentDate"></div>

                <div class="notification-container">

                    <button type="button"
                            class="notification-button"
                            id="notificationButton"
                            aria-label="Ver notificaciones"
                            aria-expanded="false"
                            title="Notificaciones">
                        <svg viewBox="0 0 24 24">
                            <path d="M18 8a6 6 0 0 0-12 0c0 7-3 7-3 9h18c0-2-3-2-3-9"/>
                            <path d="M10 21h4"/>
                        </svg>
                    </button>

                    <div class="notification-dropdown"
                         id="notificationDropdown">
                        <div class="notification-heading">
                            <strong>Notificaciones</strong>
                        </div>

                        <div class="notification-empty">
                            <span class="notification-empty-icon">✓</span>
                            <strong>Todo está al día</strong>
                            <p>Cuando tengas nuevas notificaciones, aparecerán aquí.</p>
                        </div>
                    </div>

                </div>

                <div class="user-profile">

                    <div class="user-avatar">
                        <svg viewBox="0 0 24 24">
                            <circle cx="12" cy="8" r="4"/>
                            <path d="M4 21a8 8 0 0 1 16 0"/>
                        </svg>
                    </div>

                    <div class="user-details">
                        <strong><%= usuario %></strong>
                        <span>Administrador</span>
                    </div>

                </div>

            </div>

        </header>


        <!-- ÁREA DE TRABAJO -->
        <section class="admin-content">

            <div class="user-page-header">

                <div class="user-breadcrumb">
                    Administración / Usuarios / <span>Editar usuario</span>
                </div>

                <h1>Gestión de usuarios</h1>

                <p>
                    Actualiza la información personal, los datos de acceso
                    y los permisos del usuario.
                </p>

            </div>


            <c:if test="${not empty error}">
                <div class="form-alert">
                    <c:out value="${error}"/>
                </div>
            </c:if>


            <c:choose>

                <c:when test="${not empty usuarioLists}">

                    <c:forEach var="usuarioEdit" items="${usuarioLists}">

                        <section class="user-form-card">

                            <div class="user-form-heading">

                                <div class="user-form-icon">
                                    <svg viewBox="0 0 24 24">
                                        <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                                        <circle cx="9" cy="7" r="4"/>
                                        <path d="m16 11 2 2 4-4"/>
                                    </svg>
                                </div>

                                <div>
                                    <h3>Editar usuario</h3>
                                    <p>Modifica los datos de la cuenta seleccionada.</p>
                                </div>

                            </div>


                            <form action="${pageContext.request.contextPath}/usuario"
                                  method="POST">

                                <input type="hidden"
                                       name="accion"
                                       value="actualizar">

                                <input type="hidden"
                                       name="idUsuario"
                                       value="${usuarioEdit.idUsuario}">


                                <!-- INFORMACIÓN PERSONAL -->
                                <div class="form-section">

                                    <h4 class="form-section-title">
                                        Información personal
                                    </h4>

                                    <div class="user-grid">

                                        <div class="user-field">
                                            <label for="nombres">Nombres <span>*</span></label>
                                            <input type="text"
                                                   id="nombres"
                                                   name="nombres"
                                                   value="${usuarioEdit.nombres}"
                                                   maxlength="100"
                                                   required>
                                        </div>

                                        <div class="user-field">
                                            <label for="apellidos">Apellidos <span>*</span></label>
                                            <input type="text"
                                                   id="apellidos"
                                                   name="apellidos"
                                                   value="${usuarioEdit.apellidos}"
                                                   maxlength="100"
                                                   required>
                                        </div>

                                        <div class="user-field">
                                            <label for="tipoDocumento">Tipo de documento <span>*</span></label>

                                            <select id="tipoDocumento"
                                                    name="tipoDocumento"
                                                    required>

                                                <option value="">Seleccione</option>

                                                <option value="CC"
                                                    <c:if test="${usuarioEdit.tipoDocumento == 'CC'}">selected</c:if>>
                                                    Cédula de ciudadanía
                                                </option>

                                                <option value="CE"
                                                    <c:if test="${usuarioEdit.tipoDocumento == 'CE'}">selected</c:if>>
                                                    Cédula de extranjería
                                                </option>

                                                <option value="TI"
                                                    <c:if test="${usuarioEdit.tipoDocumento == 'TI'}">selected</c:if>>
                                                    Tarjeta de identidad
                                                </option>

                                                <option value="PASAPORTE"
                                                    <c:if test="${usuarioEdit.tipoDocumento == 'PASAPORTE'}">selected</c:if>>
                                                    Pasaporte
                                                </option>

                                            </select>
                                        </div>

                                        <div class="user-field">
                                            <label for="numeroDocumento">Número de documento <span>*</span></label>
                                            <input type="text"
                                                   id="numeroDocumento"
                                                   name="numeroDocumento"
                                                   value="${usuarioEdit.numeroDocumento}"
                                                   maxlength="30"
                                                   required>
                                        </div>

                                        <div class="user-field">
                                            <label for="correo">Correo electrónico <span>*</span></label>
                                            <input type="email"
                                                   id="correo"
                                                   name="correo"
                                                   value="${usuarioEdit.correo}"
                                                   maxlength="150"
                                                   required>
                                        </div>

                                        <div class="user-field">
                                            <label for="telefono">Teléfono</label>
                                            <input type="tel"
                                                   id="telefono"
                                                   name="telefono"
                                                   value="${usuarioEdit.telefono}"
                                                   maxlength="20">
                                        </div>

                                    </div>

                                </div>


                                <!-- ACCESO Y PERMISOS -->
                                <div class="form-section">

                                    <h4 class="form-section-title">
                                        Información de acceso y permisos
                                    </h4>

                                    <div class="user-grid">

                                        <div class="user-field">
                                            <label for="nombreUsuario">Nombre de usuario <span>*</span></label>
                                            <input type="text"
                                                   id="nombreUsuario"
                                                   name="nombreUsuario"
                                                   value="${usuarioEdit.nombreUsuario}"
                                                   maxlength="50"
                                                   required>
                                        </div>

                                        <div class="user-field">
                                            <label for="password">Nueva contraseña</label>
                                            <input type="password"
                                                   id="password"
                                                   name="password"
                                                   placeholder="Dejar vacío para conservar la actual">

                                            <small class="field-help">
                                                Si no escribes una contraseña nueva, se conservará la actual.
                                            </small>
                                        </div>

                                        <div class="user-field">
                                            <label for="idRol">Cargo o rol <span>*</span></label>

                                            <select id="idRol"
                                                    name="idRol"
                                                    required>

                                                <option value="">Seleccione un cargo</option>

                                                <option value="1"
                                                    <c:if test="${usuarioEdit.idRol == 1}">selected</c:if>>
                                                    Administrador
                                                </option>

                                                <option value="2"
                                                    <c:if test="${usuarioEdit.idRol == 2}">selected</c:if>>
                                                    Asesor comercial
                                                </option>

                                                <option value="3"
                                                    <c:if test="${usuarioEdit.idRol == 3}">selected</c:if>>
                                                    Analista de crédito
                                                </option>

                                            </select>
                                        </div>

                                        <div class="user-field">
                                            <label for="estado">Estado <span>*</span></label>

                                            <select id="estado"
                                                    name="estado"
                                                    required>

                                                <option value="ACTIVO"
                                                    <c:if test="${usuarioEdit.estado == 'ACTIVO'}">selected</c:if>>
                                                    Activo
                                                </option>

                                                <option value="INACTIVO"
                                                    <c:if test="${usuarioEdit.estado == 'INACTIVO'}">selected</c:if>>
                                                    Inactivo
                                                </option>

                                                <option value="BLOQUEADO"
                                                    <c:if test="${usuarioEdit.estado == 'BLOQUEADO'}">selected</c:if>>
                                                    Bloqueado
                                                </option>

                                            </select>
                                        </div>

                                    </div>

                                </div>


                                <div class="form-actions">

                                    <a class="btn-cancel-user"
                                       href="${pageContext.request.contextPath}/usuario?accion=consultarUsuario">
                                        Cancelar
                                    </a>

                                    <button type="submit" class="btn-save-user">
                                        Guardar cambios
                                    </button>

                                </div>

                            </form>

                        </section>

                    </c:forEach>

                </c:when>

                <c:otherwise>

                    <section class="user-form-card">
                        <div class="form-alert">
                            No se encontró la información del usuario seleccionado.
                        </div>

                        <a class="btn-cancel-user"
                           href="${pageContext.request.contextPath}/usuario?accion=consultarUsuario">
                            Volver al listado
                        </a>
                    </section>

                </c:otherwise>

            </c:choose>


            <!-- PIE -->
            <footer class="admin-footer">
                <span>© <%= java.time.Year.now().getValue() %> EMERCRED</span>
                <span>Plataforma de gestión de créditos</span>
            </footer>

        </section>

    </main>

</div>

<div class="sidebar-overlay" id="sidebarOverlay"></div>


<!-- JAVASCRIPT DEL MENÚ Y NOTIFICACIONES -->
<script>

    const menuToggle = document.getElementById("menuToggle");
    const closeSidebar = document.getElementById("closeSidebar");
    const sidebar = document.getElementById("sidebar");
    const overlay = document.getElementById("sidebarOverlay");

    function openMenu() {
        sidebar.classList.add("sidebar-open");
        overlay.classList.add("overlay-visible");
    }

    function closeMenu() {
        sidebar.classList.remove("sidebar-open");
        overlay.classList.remove("overlay-visible");
    }

    menuToggle.addEventListener("click", openMenu);
    closeSidebar.addEventListener("click", closeMenu);
    overlay.addEventListener("click", closeMenu);


    const notificationButton =
        document.getElementById("notificationButton");

    const notificationDropdown =
        document.getElementById("notificationDropdown");

    notificationButton.addEventListener("click", function(event) {

        event.stopPropagation();

        const isOpen =
            notificationDropdown.classList.toggle("show");

        notificationButton.setAttribute(
            "aria-expanded",
            isOpen ? "true" : "false"
        );

    });

    document.addEventListener("click", function(event) {

        if (!event.target.closest(".notification-container")) {

            notificationDropdown.classList.remove("show");

            notificationButton.setAttribute(
                "aria-expanded",
                "false"
            );

        }

    });


    const fecha = new Date();

    document.getElementById("currentDate").textContent =
        fecha.toLocaleDateString("es-CO", {
            weekday: "long",
            day: "numeric",
            month: "long",
            year: "numeric"
        });

</script>

</body>
</html>