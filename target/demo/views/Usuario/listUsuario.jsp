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

    <title>Consultar usuarios | EMERCRED</title>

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

        /* CONTENIDO DEL LISTADO */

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

        .users-card {
            background: #fff;
            border: 1px solid #e6ebf2;
            border-radius: 14px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(20, 45, 78, .05);
        }

        .users-card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
            margin-bottom: 25px;
        }

        .users-card-heading {
            display: flex;
            align-items: center;
            gap: 13px;
        }

        .users-card-icon {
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

        .users-card-icon svg {
            width: 23px;
            height: 23px;
            fill: none;
            stroke: currentColor;
            stroke-width: 1.8;
            stroke-linecap: round;
            stroke-linejoin: round;
        }

        .users-card-heading h3 {
            color: #183b63;
            font-size: 17px;
            margin: 0 0 5px;
        }

        .users-card-heading p {
            color: #8290a3;
            font-size: 12px;
            margin: 0;
        }

        .btn-add-user {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            min-height: 42px;
            padding: 0 17px;
            border-radius: 8px;
            background: #1769aa;
            color: #fff;
            font-family: inherit;
            font-size: 12px;
            font-weight: 700;
            text-decoration: none;
            transition: .2s;
        }

        .btn-add-user:hover {
            background: #12568e;
            color: #fff;
        }

        .btn-add-user svg {
            width: 17px;
            height: 17px;
            fill: none;
            stroke: currentColor;
            stroke-width: 2;
            stroke-linecap: round;
        }

        .table-responsive {
            width: 100%;
            overflow-x: auto;
        }

        .users-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 900px;
        }

        .users-table thead {
            background: #f4f7fb;
        }

        .users-table th {
            color: #52647b;
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: .4px;
            padding: 15px 12px;
            text-align: left;
            white-space: nowrap;
            border-bottom: 1px solid #e6ebf2;
        }

        .users-table td {
            color: #46566b;
            font-size: 12px;
            padding: 15px 12px;
            border-bottom: 1px solid #edf0f5;
            vertical-align: middle;
        }

        .users-table tbody tr:hover {
            background: #f9fbfe;
        }

        .user-id {
            color: #8290a3;
            font-weight: 600;
        }

        .user-name {
            color: #183b63;
            font-weight: 700;
        }

        .user-email {
            color: #718096;
        }

        .role-badge {
            display: inline-block;
            padding: 6px 10px;
            border-radius: 20px;
            background: #eaf3fc;
            color: #1769aa;
            font-size: 10px;
            font-weight: 700;
            white-space: nowrap;
        }

        .status-badge {
            display: inline-block;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 10px;
            font-weight: 700;
            white-space: nowrap;
        }

        .status-activo {
            background: #e5f7ed;
            color: #16834b;
        }

        .status-inactivo {
            background: #edf0f5;
            color: #687589;
        }

        .status-bloqueado {
            background: #fff0f0;
            color: #c03939;
        }

        /* ACCIONES */

        .actions-cell {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .btn-action {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border: none;
            border-radius: 6px;
            padding: 8px 11px;
            font-family: inherit;
            font-size: 11px;
            font-weight: 700;
            cursor: pointer;
            text-decoration: none;
            transition: .2s;
            white-space: nowrap;
        }

        .btn-edit {
            background: #eaf3fc;
            color: #1769aa;
        }

        .btn-edit:hover {
            background: #dceafa;
        }

        .empty-state {
            text-align: center;
            padding: 45px 15px;
            color: #8290a3;
        }

        .empty-state-icon {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: #eaf3fc;
            color: #1769aa;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
            font-size: 23px;
        }

        .empty-state strong {
            display: block;
            color: #183b63;
            font-size: 14px;
            margin-bottom: 7px;
        }

        .empty-state p {
            font-size: 12px;
            margin: 0;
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

        .admin-footer {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 10px;
        }

        @media(max-width: 650px) {
            .users-card {
                padding: 18px;
            }

            .users-card-header {
                align-items: flex-start;
            }

            .btn-add-user {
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

            <!-- DASHBOARD -->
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

            <!-- USUARIOS -->
            <a href="${pageContext.request.contextPath}/usuario?accion=consultarUsuario"
               class="nav-link active">

                <svg viewBox="0 0 24 24">
                    <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                    <circle cx="9" cy="7" r="4"/>
                    <path d="M20 8v6m3-3h-6"/>
                </svg>

                <span>Usuarios</span>
            </a>

            <!-- CLIENTES -->
            <a href="${pageContext.request.contextPath}/cliente?accion=consultarCliente" class="nav-link">

                <svg viewBox="0 0 24 24">
                    <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                    <circle cx="9" cy="7" r="4"/>
                    <path d="M19 8v6m-3-3h6"/>
                </svg>

                <span>Clientes</span>
            </a>

            <!-- SOLICITUDES -->
            <a href="${pageContext.request.contextPath}/solicitud?accion=consultarSolicitud" class="nav-link">

                <svg viewBox="0 0 24 24">
                    <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                    <path d="M14 2v6h6"/>
                    <path d="M8 13h8M8 17h8"/>
                </svg>

                <span>Solicitudes de crédito</span>
            </a>

            <!-- ENTIDADES FINANCIERAS -->
            <a href="${pageContext.request.contextPath}/entidadFinanciera?accion=listar" class="nav-link">

                <svg viewBox="0 0 24 24">
                    <path d="M3 10h18M5 10v9m5-9v9m4-9v9m5-9v9M3 21h18"/>
                    <path d="m12 3 9 5H3z"/>
                </svg>

                <span>Entidades financieras</span>
            </a>

            <!-- PRODUCTOS FINANCIEROS -->
            <a href="${pageContext.request.contextPath}/productoFinanciero?accion=listar" class="nav-link">

                <svg viewBox="0 0 24 24">
                    <rect x="2" y="5" width="20" height="14" rx="2"/>
                    <path d="M2 10h20"/>
                    <path d="M6 15h4"/>
                </svg>

                <span>Productos financieros</span>
            </a>

        </nav>

        <!-- CUENTA -->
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

                <!-- NOTIFICACIONES -->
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

                            <p>
                                Cuando tengas nuevas notificaciones,
                                aparecerán aquí.
                            </p>

                        </div>

                    </div>

                </div>

                <!-- PERFIL -->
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
                    Administración / Usuarios / <span>Consultar usuarios</span>
                </div>

                <h1>Gestión de usuarios</h1>

                <p>
                    Consulta, administra y actualiza los usuarios registrados
                    en la plataforma EMERCRED.
                </p>

            </div>

            <c:if test="${not empty error}">
                <div class="form-alert">
                    <c:out value="${error}"/>
                </div>
            </c:if>

            <!-- TARJETA DEL LISTADO -->
            <section class="users-card">

                <div class="users-card-header">

                    <div class="users-card-heading">

                        <div class="users-card-icon">
                            <svg viewBox="0 0 24 24">
                                <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                                <circle cx="9" cy="7" r="4"/>
                                <path d="M20 8v6m-3-3h6"/>
                            </svg>
                        </div>

                        <div>
                            <h3>Usuarios registrados</h3>
                            <p>Listado general de cuentas y permisos del sistema.</p>
                        </div>

                    </div>

                    <a class="btn-add-user"
                       href="${pageContext.request.contextPath}/usuario?accion=añadirUsuario">

                        <svg viewBox="0 0 24 24">
                            <path d="M12 5v14M5 12h14"/>
                        </svg>

                        Nuevo usuario

                    </a>

                </div>

                <!-- TABLA -->
                <div class="table-responsive">

                    <table class="users-table">

                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Usuario</th>
                                <th>Nombre completo</th>
                                <th>Correo electrónico</th>
                                <th>Rol</th>
                                <th>Estado</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>

                        <tbody>

                            <c:choose>

                                <c:when test="${not empty listar}">

                                    <c:forEach var="usuarioList" items="${listar}">

                                        <tr>

                                            <td class="user-id">
                                                <c:out value="${usuarioList.idUsuario}"/>
                                            </td>

                                            <td>
                                                <div class="user-name">
                                                    <c:out value="${usuarioList.nombreUsuario}"/>
                                                </div>
                                            </td>

                                            <td>
                                                <c:out value="${usuarioList.nombres}"/>
                                                <c:out value="${usuarioList.apellidos}"/>
                                            </td>

                                            <td class="user-email">
                                                <c:out value="${usuarioList.correo}"/>
                                            </td>

                                            <td>
                                                <span class="role-badge">
                                                    <c:out value="${usuarioList.nombreRol}"/>
                                                </span>
                                            </td>

                                            <!-- ESTADO -->
                                            <td>

                                                <c:choose>

                                                    <c:when test="${usuarioList.estado eq 'ACTIVO'}">
                                                        <span class="status-badge status-activo">
                                                            ACTIVO
                                                        </span>
                                                    </c:when>

                                                    <c:when test="${usuarioList.estado eq 'INACTIVO'}">
                                                        <span class="status-badge status-inactivo">
                                                            INACTIVO
                                                        </span>
                                                    </c:when>

                                                    <c:otherwise>
                                                        <span class="status-badge status-bloqueado">
                                                            BLOQUEADO
                                                        </span>
                                                    </c:otherwise>

                                                </c:choose>

                                            </td>

                                            <!-- ACCIONES -->
                                            <td>
                                                <div class="actions-cell">

                                                    <a class="btn-action btn-edit"
                                                       href="${pageContext.request.contextPath}/usuario?accion=editarUsuario&idUsuario=${usuarioList.idUsuario}">
                                                        Editar
                                                    </a>

                                                </div>
                                            </td>

                                        </tr>

                                    </c:forEach>

                                </c:when>

                                <c:otherwise>

                                    <tr>
                                        <td colspan="7">

                                            <div class="empty-state">

                                                <div class="empty-state-icon">
                                                    +
                                                </div>

                                                <strong>No hay usuarios registrados</strong>

                                                <p>
                                                    Cuando registres usuarios,
                                                    aparecerán en este listado.
                                                </p>

                                            </div>

                                        </td>
                                    </tr>

                                </c:otherwise>

                            </c:choose>

                        </tbody>

                    </table>

                </div>

            </section>

            <!-- PIE -->
            <footer class="admin-footer">

                <span>
                    © <%= java.time.Year.now().getValue() %> EMERCRED
                </span>

                <span>
                    Plataforma de gestión de créditos
                </span>

            </footer>

        </section>

    </main>

</div>

<div class="sidebar-overlay" id="sidebarOverlay"></div>

<!-- JAVASCRIPT -->
<script>

    // MENÚ RESPONSIVE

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

    // NOTIFICACIONES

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

    // FECHA ACTUAL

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