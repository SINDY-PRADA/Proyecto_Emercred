
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpServletResponse" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String nivel = String.valueOf(session.getAttribute("nivel"));

    if (!"1".equals(nivel) && !"2".equals(nivel) && !"3".equals(nivel)) {
        response.sendError(HttpServletResponse.SC_FORBIDDEN);
        return;
    }

    String usuario = session.getAttribute("username").toString();

    String rol = "1".equals(nivel) ? "Administrador"
               : "2".equals(nivel) ? "Asesor comercial"
               : "Analista de crédito";

    boolean esAdministrador = "1".equals(nivel);

    String dashboardUrl = "1".equals(nivel)
            ? "/administrador?accion=dashboardAdmin"
            : "2".equals(nivel)
                ? "/asesor?accion=dashboardAsesor"
                : "/analista?accion=dashboardAnalista";
%>

<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Productos financieros | EMERCRED</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/emercred.admin.css">

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
        }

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

        .users-card {
            background: #fff;
            border: 1px solid #e6ebf2;
            border-radius: 14px;
            padding: 0;
            box-shadow: 0 5px 20px rgba(20, 45, 78, .05);
            overflow: hidden;
        }

        .users-card-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
            flex-wrap: wrap;
            padding: 22px 24px;
            border-bottom: 1px solid #edf0f5;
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

        .btn-form {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            min-height: 42px;
            padding: 0 18px;
            border-radius: 8px;
            font-family: inherit;
            font-size: 12px;
            font-weight: 700;
            text-decoration: none;
            cursor: pointer;
            transition: .2s;
        }

        .btn-save {
            border: 1px solid #1769aa;
            background: #1769aa;
            color: #fff;
        }

        .btn-save:hover {
            background: #12568e;
            color: #fff;
        }

        .table-container {
            width: 100%;
            overflow-x: auto;
        }

        .entities-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 1050px;
        }

        .entities-table thead {
            background: #f7f9fc;
        }

        .entities-table th {
            padding: 14px 15px;
            color: #718096;
            font-size: 10px;
            font-weight: 800;
            text-align: left;
            text-transform: uppercase;
            letter-spacing: .5px;
            border-bottom: 1px solid #e9edf3;
            white-space: nowrap;
        }

        .entities-table td {
            padding: 16px 15px;
            color: #4a5568;
            font-size: 12px;
            border-bottom: 1px solid #edf0f5;
            vertical-align: middle;
        }

        .entities-table tbody tr:hover {
            background: #fafcff;
        }

        .entity-name {
            color: #183b63;
            font-weight: 700;
        }

        .entity-secondary {
            display: block;
            color: #8793a3;
            font-size: 11px;
            margin-top: 4px;
        }

        .status-badge {
            display: inline-block;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 10px;
            font-weight: 700;
        }

        .status-active {
            color: #16804a;
            background: #e8f7ef;
        }

        .status-inactive {
            color: #a34d4d;
            background: #fceeee;
        }

        .actions-cell {
            display: flex;
            align-items: center;
            gap: 7px;
        }

        .actions-cell form {
            margin: 0;
        }

        .btn-action {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 7px 10px;
            border-radius: 6px;
            font-family: inherit;
            font-size: 10px;
            font-weight: 700;
            text-decoration: none;
            border: none;
            cursor: pointer;
            white-space: nowrap;
        }

        .btn-edit {
            background: #eaf3fb;
            color: #1769aa;
        }

        .btn-edit:hover {
            background: #d9eafa;
        }

        .btn-activate {
            background: #e8f7ef;
            color: #16804a;
        }

        .btn-deactivate {
            background: #fceeee;
            color: #a34d4d;
        }

        .empty-state {
            text-align: center;
            padding: 55px 20px;
            color: #8793a3;
        }

        .empty-state svg {
            color: #aab8c8;
            margin-bottom: 12px;
        }

        .empty-state h4 {
            color: #183b63;
            font-size: 14px;
            margin: 0 0 7px;
        }

        .empty-state p {
            font-size: 12px;
            margin: 0;
        }

        .form-alert {
            padding: 13px 16px;
            border-radius: 8px;
            margin: 18px 24px 0;
            font-size: 12px;
        }

        .form-alert-error {
            color: #a33b3b;
            background: #fff0f0;
            border: 1px solid #f5d1d1;
        }

        .form-alert-success {
            color: #167347;
            background: #eaf8f0;
            border: 1px solid #c9ebd7;
        }

        .admin-footer {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 10px;
        }

        @media(max-width: 700px) {

            .users-card-header {
                align-items: flex-start;
            }

            .users-card-header .btn-form {
                width: 100%;
            }

            .user-page-header h1 {
                font-size: 21px;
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

            <a href="${pageContext.request.contextPath}<%= dashboardUrl %>"
               class="nav-link">

                <svg viewBox="0 0 24 24">
                    <rect x="3" y="3" width="7" height="7" rx="1"/>
                    <rect x="14" y="3" width="7" height="7" rx="1"/>
                    <rect x="14" y="14" width="7" height="7" rx="1"/>
                    <rect x="3" y="14" width="7" height="7" rx="1"/>
                </svg>

                <span>Dashboard</span>

            </a>

            <% if (esAdministrador) { %>

                <a href="${pageContext.request.contextPath}/usuario?accion=consultarUsuario"
                   class="nav-link">

                    <svg viewBox="0 0 24 24">
                        <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                        <circle cx="9" cy="7" r="4"/>
                        <path d="M20 8v6m3-3h-6"/>
                    </svg>

                    <span>Usuarios</span>

                </a>

            <% } %>

            <a href="${pageContext.request.contextPath}/cliente?accion=consultarCliente"
               class="nav-link">

                <svg viewBox="0 0 24 24">
                    <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                    <circle cx="9" cy="7" r="4"/>
                    <path d="M19 8v6m-3-3h6"/>
                </svg>

                <span>Clientes</span>

            </a>

            <a href="${pageContext.request.contextPath}/solicitud?accion=listar"
               class="nav-link">

                <svg viewBox="0 0 24 24">
                    <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                    <path d="M14 2v6h6"/>
                    <path d="M8 13h8M8 17h8"/>
                </svg>

                <span>Solicitudes de crédito</span>

            </a>

            <a href="${pageContext.request.contextPath}/entidadFinanciera?accion=listar"
               class="nav-link">

                <svg viewBox="0 0 24 24">
                    <path d="M3 10h18M5 10v9m5-9v9m4-9v9m5-9v9M3 21h18"/>
                    <path d="m12 3 9 5H3z"/>
                </svg>

                <span>Entidades financieras</span>

            </a>

            <a href="${pageContext.request.contextPath}/productoFinanciero?accion=listar"
               class="nav-link active">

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
                        EMERCRED / <%= rol.toUpperCase() %>
                    </span>

                    <h2>Panel de <%= rol %></h2>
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
                        <span><%= rol %></span>
                    </div>

                </div>

            </div>

        </header>

        <section class="admin-content">

            <div class="user-page-header">

                <div class="user-breadcrumb">
                    <%= rol %> / Gestión del sistema /
                    <span>Productos financieros</span>
                </div>

                <h1>Productos financieros</h1>

                <p>
                    Consulta y administra los productos financieros vinculados a EMERCRED.
                </p>

            </div>

            <!-- LISTADO -->
            <section class="users-card">

                <div class="users-card-header">

                    <div class="users-card-heading">

                        <div class="users-card-icon">

                            <svg viewBox="0 0 24 24">
                                <rect x="2" y="5" width="20" height="14" rx="2"/>
                                <path d="M2 10h20"/>
                                <path d="M6 15h4"/>
                            </svg>

                        </div>

                        <div>
                            <h3>Listado de productos</h3>
                            <p>Productos financieros registrados en el sistema</p>
                        </div>

                    </div>

                    <% if (esAdministrador) { %>

                        <a href="${pageContext.request.contextPath}/productoFinanciero?accion=nuevo"
                           class="btn-form btn-save">
                            + Nuevo producto
                        </a>

                    <% } %>

                </div>

                <!-- MENSAJES -->
                <c:if test="${param.mensaje == 'registrado'}">
                    <div class="form-alert form-alert-success">
                        El producto financiero se registró correctamente.
                    </div>
                </c:if>

                <c:if test="${param.mensaje == 'actualizado'}">
                    <div class="form-alert form-alert-success">
                        La información del producto se actualizó correctamente.
                    </div>
                </c:if>

                <c:if test="${param.mensaje == 'estado'}">
                    <div class="form-alert form-alert-success">
                        El estado del producto se actualizó correctamente.
                    </div>
                </c:if>

                <c:if test="${param.error == 'general'}">
                    <div class="form-alert form-alert-error">
                        Ocurrió un error al procesar la solicitud. Inténtalo nuevamente.
                    </div>
                </c:if>

                <div class="table-container">

                    <c:choose>

                        <c:when test="${not empty listaProductos}">

                            <table class="entities-table">

                                <thead>

                                    <tr>
                                        <th>Producto financiero</th>
                                        <th>Entidad financiera</th>
                                        <th>Monto mínimo</th>
                                        <th>Monto máximo</th>
                                        <th>Plazo mínimo</th>
                                        <th>Plazo máximo</th>
                                        <th>Estado</th>

                                        <% if (esAdministrador) { %>
                                            <th>Acciones</th>
                                        <% } %>
                                    </tr>

                                </thead>

                                <tbody>

                                    <c:forEach var="producto" items="${listaProductos}">

                                        <tr>

                                            <td>
                                                <span class="entity-name">
                                                    <c:out value="${producto.nombre}"/>
                                                </span>

                                                <c:if test="${not empty producto.descripcion}">
                                                    <span class="entity-secondary">
                                                        <c:out value="${producto.descripcion}"/>
                                                    </span>
                                                </c:if>
                                            </td>

                                            <td>
                                                <c:forEach var="entidad" items="${listaEntidades}">
                                                    <c:if test="${producto.idEntidad == entidad.idEntidad}">
                                                        <span class="entity-name">
                                                            <c:out value="${entidad.nombre}"/>
                                                        </span>
                                                    </c:if>
                                                </c:forEach>
                                            </td>

                                            <td>
                                                <c:choose>
                                                    <c:when test="${not empty producto.montoMinimo}">
                                                        <fmt:formatNumber
                                                            value="${producto.montoMinimo}"
                                                            type="number"
                                                            minFractionDigits="2"
                                                            maxFractionDigits="2"/>
                                                    </c:when>
                                                    <c:otherwise>—</c:otherwise>
                                                </c:choose>
                                            </td>

                                            <td>
                                                <c:choose>
                                                    <c:when test="${not empty producto.montoMaximo}">
                                                        <fmt:formatNumber
                                                            value="${producto.montoMaximo}"
                                                            type="number"
                                                            minFractionDigits="2"
                                                            maxFractionDigits="2"/>
                                                    </c:when>
                                                    <c:otherwise>—</c:otherwise>
                                                </c:choose>
                                            </td>

                                            <td>
                                                <c:choose>
                                                    <c:when test="${producto.plazoMinimoMeses > 0}">
                                                        <c:out value="${producto.plazoMinimoMeses}"/> meses
                                                    </c:when>
                                                    <c:otherwise>—</c:otherwise>
                                                </c:choose>
                                            </td>

                                            <td>
                                                <c:choose>
                                                    <c:when test="${producto.plazoMaximoMeses > 0}">
                                                        <c:out value="${producto.plazoMaximoMeses}"/> meses
                                                    </c:when>
                                                    <c:otherwise>—</c:otherwise>
                                                </c:choose>
                                            </td>

                                            <td>
                                                <c:choose>

                                                    <c:when test="${producto.estado == 'ACTIVO'}">
                                                        <span class="status-badge status-active">
                                                            Activo
                                                        </span>
                                                    </c:when>

                                                    <c:otherwise>
                                                        <span class="status-badge status-inactive">
                                                            Inactivo
                                                        </span>
                                                    </c:otherwise>

                                                </c:choose>
                                            </td>

                                            <% if (esAdministrador) { %>

                                                <td>

                                                    <div class="actions-cell">

                                                        <a class="btn-action btn-edit"
                                                           href="${pageContext.request.contextPath}/productoFinanciero?accion=editar&idProducto=${producto.idProducto}">
                                                            Editar
                                                        </a>

                                                        <form method="post"
                                                              action="${pageContext.request.contextPath}/productoFinanciero"
                                                              onsubmit="return confirm('¿Estás seguro de cambiar el estado de este producto?');">

                                                            <input type="hidden"
                                                                   name="accion"
                                                                   value="cambiarEstado">

                                                            <input type="hidden"
                                                                   name="idProducto"
                                                                   value="${producto.idProducto}">

                                                            <c:choose>

                                                                <c:when test="${producto.estado == 'ACTIVO'}">

                                                                    <input type="hidden"
                                                                           name="estado"
                                                                           value="INACTIVO">

                                                                    <button type="submit"
                                                                            class="btn-action btn-deactivate">
                                                                        Desactivar
                                                                    </button>

                                                                </c:when>

                                                                <c:otherwise>

                                                                    <input type="hidden"
                                                                           name="estado"
                                                                           value="ACTIVO">

                                                                    <button type="submit"
                                                                            class="btn-action btn-activate">
                                                                        Activar
                                                                    </button>

                                                                </c:otherwise>

                                                            </c:choose>

                                                        </form>

                                                    </div>

                                                </td>

                                            <% } %>

                                        </tr>

                                    </c:forEach>

                                </tbody>

                            </table>

                        </c:when>

                        <c:otherwise>

                            <div class="empty-state">

                                <svg width="42" height="42"
                                     viewBox="0 0 24 24"
                                     fill="none"
                                     stroke="currentColor"
                                     stroke-width="1.5"
                                     stroke-linecap="round"
                                     stroke-linejoin="round">

                                    <rect x="2" y="5" width="20" height="14" rx="2"/>
                                    <path d="M2 10h20"/>
                                    <path d="M6 15h4"/>

                                </svg>

                                <h4>No hay productos financieros registrados</h4>

                                <p>
                                    Cuando se registren productos financieros, aparecerán en este listado.
                                </p>

                            </div>

                        </c:otherwise>

                    </c:choose>

                </div>

            </section>

            <footer class="admin-footer">
                <span>© <%= java.time.Year.now().getValue() %> EMERCRED</span>
                <span>Plataforma de gestión de créditos</span>
            </footer>

        </section>

    </main>

</div>

<div class="sidebar-overlay" id="sidebarOverlay"></div>

<script>

    // MENU LATERAL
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

    // FECHA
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
