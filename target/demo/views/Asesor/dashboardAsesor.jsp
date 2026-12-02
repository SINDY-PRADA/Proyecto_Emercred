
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

    if (!"2".equals(nivel)) {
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

    <title>Dashboard Asesor | EMERCRED</title>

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

        /* DISTRIBUCION DEL DASHBOARD */

        .dashboard-details {
            display: grid;
            grid-template-columns: minmax(0, 1fr) minmax(0, 1.35fr);
            gap: 22px;
            margin-top: 32px;
            margin-bottom: 24px;
            align-items: stretch;
        }

        .dashboard-panel {
            background: #fff;
            border: 1px solid #e8edf5;
            border-radius: 16px;
            padding: 24px;
            min-width: 0;
            box-shadow: 0 4px 15px rgba(25, 45, 85, 0.04);
        }

        .dashboard-panel-heading {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            gap: 12px;
            margin-bottom: 24px;
        }

        .dashboard-panel-heading h3 {
            margin: 0 0 6px;
            color: #172b4d;
            font-size: 17px;
            font-weight: 700;
        }

        .dashboard-panel-heading p {
            margin: 0;
            color: #8290a5;
            font-size: 12px;
            line-height: 1.5;
        }

        .panel-label {
            display: inline-flex;
            align-items: center;
            padding: 6px 10px;
            border-radius: 20px;
            background: #eef4ff;
            color: #2861b5;
            font-size: 10px;
            font-weight: 700;
            letter-spacing: .4px;
            white-space: nowrap;
        }

        /* GRAFICO DE ESTADOS */

        .status-chart {
            display: flex;
            flex-direction: column;
            gap: 21px;
        }

        .status-chart-item {
            display: flex;
            flex-direction: column;
            gap: 9px;
        }

        .status-chart-info {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
        }

        .status-chart-name {
            display: flex;
            align-items: center;
            gap: 9px;
            color: #53627a;
            font-size: 13px;
            font-weight: 600;
        }

        .status-dot {
            width: 9px;
            height: 9px;
            border-radius: 50%;
            flex-shrink: 0;
        }

        .dot-pending {
            background: #f0a43c;
        }

        .dot-review {
            background: #4986df;
        }

        .dot-approved {
            background: #2ca879;
        }

        .dot-rejected {
            background: #df6262;
        }

        .status-chart-number {
            color: #243650;
            font-size: 13px;
            font-weight: 700;
        }

        .status-progress {
            width: 100%;
            height: 9px;
            background: #edf1f6;
            border-radius: 20px;
            overflow: hidden;
        }

        .status-progress-fill {
            height: 100%;
            min-width: 0;
            border-radius: 20px;
            transition: width .4s ease;
        }

        .fill-pending {
            background: #f0a43c;
        }

        .fill-review {
            background: #4986df;
        }

        .fill-approved {
            background: #2ca879;
        }

        .fill-rejected {
            background: #df6262;
        }

        .chart-total {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            padding-top: 17px;
            margin-top: 5px;
            border-top: 1px solid #edf0f5;
        }

        .chart-total span {
            color: #718096;
            font-size: 13px;
            font-weight: 600;
        }

        .chart-total strong {
            color: #172b4d;
            font-size: 20px;
            font-weight: 800;
        }

        /* ACTIVIDAD RECIENTE */

        .activity-list {
            display: flex;
            flex-direction: column;
        }

        .activity-item {
            display: grid;
            grid-template-columns: 34px minmax(0, 1fr);
            gap: 12px;
            padding: 14px 0;
            border-bottom: 1px solid #edf0f5;
        }

        .activity-item:first-child {
            padding-top: 0;
        }

        .activity-item:last-child {
            border-bottom: none;
            padding-bottom: 0;
        }

        .activity-icon {
            width: 34px;
            height: 34px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 10px;
            background: #edf4ff;
            color: #3474c8;
            font-size: 15px;
            font-weight: 800;
        }

        .activity-content {
            min-width: 0;
        }

        .activity-top {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            flex-wrap: wrap;
            gap: 5px 12px;
            margin-bottom: 5px;
        }

        .activity-code {
            color: #244d82;
            font-size: 12px;
            font-weight: 800;
        }

        .activity-date {
            color: #98a3b3;
            font-size: 11px;
        }

        .activity-description {
            color: #58677e;
            font-size: 12px;
            line-height: 1.6;
            overflow-wrap: anywhere;
        }

        .activity-description strong {
            color: #263b59;
            font-weight: 700;
        }

        .activity-comment {
            margin-top: 5px;
            color: #8491a4;
            font-size: 11px;
            line-height: 1.5;
            overflow-wrap: anywhere;
        }

        .activity-empty {
            padding: 30px 15px;
            text-align: center;
            color: #8290a5;
        }

        .activity-empty-icon {
            display: block;
            margin-bottom: 10px;
            font-size: 28px;
        }

        .activity-empty strong {
            display: block;
            margin-bottom: 5px;
            color: #42536d;
            font-size: 13px;
        }

        .activity-empty p {
            margin: 0;
            font-size: 12px;
        }

        /* RESPONSIVE */

        @media (max-width: 1050px) {
            .dashboard-details {
                grid-template-columns: 1fr;
                margin-top: 28px;
            }
        }

        @media (max-width: 600px) {
            .dashboard-details {
                margin-top: 24px;
                gap: 18px;
            }

            .dashboard-panel {
                padding: 18px;
            }

            .dashboard-panel-heading {
                flex-direction: column;
                margin-bottom: 20px;
            }

            .activity-top {
                flex-direction: column;
            }

            .activity-date {
                font-size: 10px;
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
            <a href="${pageContext.request.contextPath}/asesor?accion=dashboardAsesor"
               class="nav-link active">

                <svg viewBox="0 0 24 24">
                    <rect x="3" y="3" width="7" height="7" rx="1"/>
                    <rect x="14" y="3" width="7" height="7" rx="1"/>
                    <rect x="14" y="14" width="7" height="7" rx="1"/>
                    <rect x="3" y="14" width="7" height="7" rx="1"/>
                </svg>

                <span>Dashboard</span>

            </a>

            <!-- CLIENTES -->
            <a href="${pageContext.request.contextPath}/cliente?accion=consultarCliente"
               class="nav-link">

                <svg viewBox="0 0 24 24">
                    <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                    <circle cx="9" cy="7" r="4"/>
                    <path d="M19 8v6m-3-3h6"/>
                </svg>

                <span>Clientes</span>

            </a>

            <!-- SOLICITUDES -->
            <a href="${pageContext.request.contextPath}/solicitud?accion=listar"
               class="nav-link">

                <svg viewBox="0 0 24 24">
                    <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                    <path d="M14 2v6h6"/>
                    <path d="M8 13h8M8 17h8"/>
                </svg>

                <span>Solicitudes de crédito</span>

            </a>

            <!-- ENTIDADES FINANCIERAS -->
            <a href="${pageContext.request.contextPath}/entidadFinanciera?accion=listar"
               class="nav-link">

                <svg viewBox="0 0 24 24">
                    <path d="M3 10h18M5 10v9m5-9v9m4-9v9m5-9v9M3 21h18"/>
                    <path d="m12 3 9 5H3z"/>
                </svg>

                <span>Entidades financieras</span>

            </a>

            <!-- PRODUCTOS FINANCIEROS -->
            <a href="${pageContext.request.contextPath}/productoFinanciero?accion=listar"
               class="nav-link">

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
                        EMERCRED / ASESOR COMERCIAL
                    </span>

                    <h2>Panel de Asesor comercial</h2>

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
                        <span>Asesor comercial</span>
                    </div>

                </div>

            </div>

        </header>

        <!-- ÁREA DE TRABAJO -->
        <section class="admin-content">

            <!-- BIENVENIDA -->
            <div class="welcome-banner">

                <div class="welcome-copy">

                    <span class="welcome-label">
                        PANEL COMERCIAL
                    </span>

                    <h1>¡Bienvenido, <%= usuario %>!</h1>

                    <p>
                        Gestiona tus clientes y solicitudes de crédito
                        desde un solo lugar.
                    </p>

                </div>

            </div>

            <!-- INDICADORES -->
            <div class="section-heading">

                <div>
                    <h3>Gestión comercial</h3>
                    <p>Resumen de tu actividad comercial</p>
                </div>

            </div>

            <div class="stats-grid">

                <!-- CLIENTES -->
                <article class="stat-card">

                    <div class="stat-top">

                        <div class="stat-icon icon-purple">

                            <svg viewBox="0 0 24 24">
                                <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                                <circle cx="9" cy="7" r="4"/>
                            </svg>

                        </div>

                        <span class="stat-tag">CLIENTES</span>

                    </div>

                    <p class="stat-title">Clientes registrados</p>

                    <div class="stat-value">
                        <c:out value="${indicadores.clientesRegistrados}"/>
                    </div>

                    <div class="stat-foot">
                        Clientes registrados por ti
                    </div>

                </article>

                <!-- SOLICITUDES REGISTRADAS -->
                <article class="stat-card">

                    <div class="stat-top">

                        <div class="stat-icon icon-orange">

                            <svg viewBox="0 0 24 24">
                                <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                                <path d="M14 2v6h6"/>
                                <path d="M8 13h8M8 17h8"/>
                            </svg>

                        </div>

                        <span class="stat-tag">CRÉDITOS</span>

                    </div>

                    <p class="stat-title">Solicitudes registradas</p>

                    <div class="stat-value">
                        <c:out value="${indicadores.solicitudesRegistradas}"/>
                    </div>

                    <div class="stat-foot">
                        Total de solicitudes creadas
                    </div>

                </article>

                <!-- EN PROCESO -->
                <article class="stat-card">

                    <div class="stat-top">

                        <div class="stat-icon icon-purple">

                            <svg viewBox="0 0 24 24">
                                <circle cx="12" cy="12" r="9"/>
                                <path d="M12 7v5l3 2"/>
                            </svg>

                        </div>

                        <span class="stat-tag">SEGUIMIENTO</span>

                    </div>

                    <p class="stat-title">Solicitudes en proceso</p>

                    <div class="stat-value">
                        <c:out value="${indicadores.solicitudesEnProceso}"/>
                    </div>

                    <div class="stat-foot">
                        Pendientes y en revisión
                    </div>

                </article>

                <!-- APROBADAS -->
                <article class="stat-card">

                    <div class="stat-top">

                        <div class="stat-icon icon-green">

                            <svg viewBox="0 0 24 24">
                                <path d="M12 22s8-4 8-11V5l-8-3-8 3v6c0 7 8 11 8 11z"/>
                                <path d="m9 12 2 2 4-4"/>
                            </svg>

                        </div>

                        <span class="stat-tag">RESULTADOS</span>

                    </div>

                    <p class="stat-title">Solicitudes aprobadas</p>

                    <div class="stat-value">
                        <c:out value="${indicadores.solicitudesAprobadas}"/>
                    </div>

                    <div class="stat-foot">
                        Créditos aprobados
                    </div>

                </article>

            </div>

            <!-- GRAFICO Y ACTIVIDAD RECIENTE -->
            <div class="dashboard-details">

                <!-- DISTRIBUCION DE SOLICITUDES -->
                <section class="dashboard-panel">

                    <div class="dashboard-panel-heading">

                        <div>
                            <h3>Solicitudes por estado</h3>
                            <p>Distribución actual de tus solicitudes de crédito</p>
                        </div>

                        <span class="panel-label">ESTADOS</span>

                    </div>

                    <div class="status-chart">

                        <!-- PENDIENTES -->
                        <div class="status-chart-item">

                            <div class="status-chart-info">

                                <span class="status-chart-name">
                                    <span class="status-dot dot-pending"></span>
                                    Pendientes
                                </span>

                                <strong class="status-chart-number">
                                    <c:out value="${indicadores.solicitudesPendientes}"/>
                                </strong>

                            </div>

                            <div class="status-progress">

                                <div class="status-progress-fill fill-pending"
                                     style="width: ${indicadores.solicitudesRegistradas > 0 ? indicadores.solicitudesPendientes * 100 / indicadores.solicitudesRegistradas : 0}%;">

                                </div>

                            </div>

                        </div>

                        <!-- EN REVISION -->
                        <div class="status-chart-item">

                            <div class="status-chart-info">

                                <span class="status-chart-name">
                                    <span class="status-dot dot-review"></span>
                                    En revisión
                                </span>

                                <strong class="status-chart-number">
                                    <c:out value="${indicadores.solicitudesEnRevision}"/>
                                </strong>

                            </div>

                            <div class="status-progress">

                                <div class="status-progress-fill fill-review"
                                     style="width: ${indicadores.solicitudesRegistradas > 0 ? indicadores.solicitudesEnRevision * 100 / indicadores.solicitudesRegistradas : 0}%;">

                                </div>

                            </div>

                        </div>

                        <!-- APROBADAS -->
                        <div class="status-chart-item">

                            <div class="status-chart-info">

                                <span class="status-chart-name">
                                    <span class="status-dot dot-approved"></span>
                                    Aprobadas
                                </span>

                                <strong class="status-chart-number">
                                    <c:out value="${indicadores.solicitudesAprobadas}"/>
                                </strong>

                            </div>

                            <div class="status-progress">

                                <div class="status-progress-fill fill-approved"
                                     style="width: ${indicadores.solicitudesRegistradas > 0 ? indicadores.solicitudesAprobadas * 100 / indicadores.solicitudesRegistradas : 0}%;">

                                </div>

                            </div>

                        </div>

                        <!-- RECHAZADAS -->
                        <div class="status-chart-item">

                            <div class="status-chart-info">

                                <span class="status-chart-name">
                                    <span class="status-dot dot-rejected"></span>
                                    Rechazadas
                                </span>

                                <strong class="status-chart-number">
                                    <c:out value="${indicadores.solicitudesRechazadas}"/>
                                </strong>

                            </div>

                            <div class="status-progress">

                                <div class="status-progress-fill fill-rejected"
                                     style="width: ${indicadores.solicitudesRegistradas > 0 ? indicadores.solicitudesRechazadas * 100 / indicadores.solicitudesRegistradas : 0}%;">

                                </div>

                            </div>

                        </div>

                    </div>

                    <div class="chart-total">

                        <span>Total de solicitudes</span>

                        <strong>
                            <c:out value="${indicadores.solicitudesRegistradas}"/>
                        </strong>

                    </div>

                </section>

                <!-- ACTIVIDAD RECIENTE -->
                <section class="dashboard-panel">

                    <div class="dashboard-panel-heading">

                        <div>
                            <h3>Actividad reciente</h3>
                            <p>Últimos movimientos de tus solicitudes</p>
                        </div>

                        <span class="panel-label">ÚLTIMOS 8</span>

                    </div>

                    <div class="activity-list">

                        <c:choose>

                            <c:when test="${not empty indicadores.actividadReciente}">

                                <c:forEach items="${indicadores.actividadReciente}"
                                           var="actividad">

                                    <article class="activity-item">

                                        <div class="activity-icon">
                                            ↗
                                        </div>

                                        <div class="activity-content">

                                            <div class="activity-top">

                                                <span class="activity-code">
                                                    Solicitud:
                                                    <c:out value="${actividad.codigoSolicitud}"/>
                                                </span>

                                                <span class="activity-date">

                                                    <fmt:formatDate
                                                        value="${actividad.fechaCambio}"
                                                        pattern="dd/MM/yyyy HH:mm"/>

                                                </span>

                                            </div>

                                            <div class="activity-description">

                                                <strong>
                                                    <c:out value="${actividad.usuario}"/>
                                                </strong>

                                                realizó un cambio de estado:

                                                <strong>
                                                    <c:out value="${actividad.estadoAnterior}"/>
                                                </strong>

                                                a

                                                <strong>
                                                    <c:out value="${actividad.estadoNuevo}"/>
                                                </strong>.

                                            </div>

                                            <c:if test="${not empty actividad.comentario}">

                                                <div class="activity-comment">

                                                    <c:out value="${actividad.comentario}"/>

                                                </div>

                                            </c:if>

                                        </div>

                                    </article>

                                </c:forEach>

                            </c:when>

                            <c:otherwise>

                                <div class="activity-empty">

                                    <span class="activity-empty-icon">◷</span>

                                    <strong>No hay actividad reciente</strong>

                                    <p>
                                        Los movimientos de tus solicitudes
                                        aparecerán aquí.
                                    </p>

                                </div>

                            </c:otherwise>

                        </c:choose>

                    </div>

                </section>

            </div>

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