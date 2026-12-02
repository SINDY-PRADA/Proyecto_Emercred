
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpServletResponse" %>

<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String nivel = String.valueOf(session.getAttribute("nivel"));

    if (!"3".equals(nivel)) {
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

    <title>Dashboard Analista | EMERCRED</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/emercred.admin.css">

    <style>
        /* =====================================
           MEJORAS DEL DASHBOARD DEL ANALISTA
        ===================================== */

        .admin-content .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(205px, 1fr));
            gap: 20px;
            margin-bottom: 28px;
        }

        .admin-content .stat-card {
            position: relative;
            background: #ffffff;
            border: 1px solid #e8edf5;
            border-radius: 16px;
            padding: 22px;
            min-height: 190px;
            box-shadow: 0 4px 14px rgba(25, 50, 90, 0.04);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            overflow: hidden;
        }

        .admin-content .stat-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 24px rgba(25, 50, 90, 0.09);
        }

        .admin-content .stat-top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .admin-content .stat-icon {
            width: 46px;
            height: 46px;
            border-radius: 13px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .admin-content .stat-icon svg {
            width: 23px;
            height: 23px;
            fill: none !important;
            stroke: currentColor !important;
            stroke-width: 1.8;
            stroke-linecap: round;
            stroke-linejoin: round;
        }

        /* =====================================
           COLORES DE LOS ICONOS
        ===================================== */

        .admin-content .stat-icon.icon-blue {
            background-color: #e8f1ff !important;
            color: #3478d4 !important;
        }

        .admin-content .stat-icon.icon-orange {
            background-color: #fff3dc !important;
            color: #d99520 !important;
        }

        .admin-content .stat-icon.icon-purple {
            background-color: #e8f1ff !important;
            color: #477fce !important;
        }

        .admin-content .stat-icon.icon-green {
            background-color: #e3f5ec !important;
            color: #269568 !important;
        }

        .admin-content .stat-icon.icon-red {
            background-color: #fce9ea !important;
            color: #d34f59 !important;
        }

        .admin-content .stat-tag {
            font-size: 10px;
            font-weight: 800;
            letter-spacing: 0.7px;
            color: #718096;
            background: #f3f6fa;
            padding: 6px 9px;
            border-radius: 20px;
        }

        .admin-content .stat-title {
            color: #637187;
            font-size: 13px;
            font-weight: 600;
            margin: 0 0 7px;
        }

        .admin-content .stat-value {
            color: #173b70;
            font-size: 34px;
            font-weight: 800;
            line-height: 1.2;
            margin-bottom: 10px;
        }

        .admin-content .stat-foot {
            color: #8793a5;
            font-size: 11px;
            line-height: 1.5;
        }

        /* =====================================
           GRÁFICO CIRCULAR
        ===================================== */

        .chart-card {
            background: #ffffff;
            border: 1px solid #e8edf5;
            border-radius: 16px;
            padding: 25px;
            margin-bottom: 28px;
            box-shadow: 0 4px 14px rgba(25, 50, 90, 0.04);
        }

        .chart-heading {
            margin-bottom: 25px;
        }

        .chart-heading h3 {
            color: #173b70;
            font-size: 17px;
            font-weight: 700;
            margin: 0 0 6px;
        }

        .chart-heading p {
            color: #8793a5;
            font-size: 12px;
            margin: 0;
        }

        .chart-content {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 65px;
            flex-wrap: wrap;
            padding: 10px 0;
        }

        .donut-container {
            position: relative;
            width: 235px;
            height: 235px;
            flex-shrink: 0;
        }

        .donut-chart {
            width: 100%;
            height: 100%;
            border-radius: 50%;
            background: conic-gradient(
                #e8edf5 0% 100%
            );
            display: flex;
            align-items: center;
            justify-content: center;
            transform: rotate(-90deg);
        }

        .donut-hole {
            width: 155px;
            height: 155px;
            border-radius: 50%;
            background: #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-direction: column;
            transform: rotate(90deg);
            box-shadow: 0 0 0 1px #f0f3f8;
        }

        .donut-total {
            color: #173b70;
            font-size: 36px;
            font-weight: 800;
            line-height: 1.2;
        }

        .donut-label {
            color: #8793a5;
            font-size: 11px;
            margin-top: 5px;
        }

        .chart-legend {
            width: 100%;
            max-width: 330px;
            display: flex;
            flex-direction: column;
            gap: 17px;
        }

        .legend-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
        }

        .legend-left {
            display: flex;
            align-items: center;
            gap: 11px;
        }

        .legend-color {
            width: 12px;
            height: 12px;
            border-radius: 4px;
            flex-shrink: 0;
        }

        .legend-name {
            color: #526176;
            font-size: 13px;
            font-weight: 600;
        }

        .legend-value {
            color: #173b70;
            font-size: 14px;
            font-weight: 800;
        }

        .legend-pending {
            background: #e8a23b;
        }

        .legend-review {
            background: #477fce;
        }

        .legend-approved {
            background: #35a47c;
        }

        .legend-rejected {
            background: #d9656c;
        }

        .chart-empty {
            color: #8793a5;
            text-align: center;
            font-size: 13px;
            margin-top: 15px;
        }

        @media (max-width: 650px) {
            .chart-content {
                gap: 30px;
            }

            .donut-container {
                width: 205px;
                height: 205px;
            }

            .donut-hole {
                width: 135px;
                height: 135px;
            }

            .chart-legend {
                max-width: 100%;
            }

            .chart-card {
                padding: 18px;
            }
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

            <a href="${pageContext.request.contextPath}/analista?accion=dashboardAnalista"
               class="nav-link active">

                <svg viewBox="0 0 24 24">
                    <rect x="3" y="3" width="7" height="7" rx="1"/>
                    <rect x="14" y="3" width="7" height="7" rx="1"/>
                    <rect x="14" y="14" width="7" height="7" rx="1"/>
                    <rect x="3" y="14" width="7" height="7" rx="1"/>
                </svg>

                <span>Dashboard</span>
            </a>

            <a href="${pageContext.request.contextPath}/solicitud?accion=listar"
               class="nav-link">

                <svg viewBox="0 0 24 24">
                    <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                    <path d="M14 2v6h6"/>
                    <path d="M8 13h8M8 17h8"/>
                </svg>

                <span>Solicitudes asignadas</span>
            </a>

            <a href="${pageContext.request.contextPath}/cliente?accion=consultarCliente"
               class="nav-link">

                <svg viewBox="0 0 24 24">
                    <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                    <circle cx="9" cy="7" r="4"/>
                </svg>

                <span>Consultar clientes</span>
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
                        EMERCRED / ANALISTA DE CRÉDITO
                    </span>

                    <h2>Panel del analista</h2>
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
                            <p>
                                Cuando tengas nuevas notificaciones,
                                aparecerán aquí.
                            </p>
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
                        <span>Analista de crédito</span>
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
                        PANEL DE ANÁLISIS
                    </span>

                    <h1>¡Bienvenido, <%= usuario %>!</h1>

                    <p>
                        Gestiona y realiza el seguimiento de las solicitudes
                        de crédito que tienes asignadas desde un solo lugar.
                    </p>

                </div>

            </div>

            <!-- INDICADORES -->
            <div class="section-heading">

                <div>
                    <h3>Gestión de créditos</h3>
                    <p>Resumen de tus solicitudes asignadas</p>
                </div>

            </div>

            <div class="stats-grid">

                <!-- TOTAL -->
                <article class="stat-card">

                    <div class="stat-top">
                        <div class="stat-icon icon-blue">
                            <svg viewBox="0 0 24 24">
                                <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                                <path d="M14 2v6h6"/>
                                <path d="M8 13h8M8 17h8"/>
                            </svg>
                        </div>
                        <span class="stat-tag">TOTAL</span>
                    </div>

                    <p class="stat-title">Solicitudes asignadas</p>
                    <div class="stat-value">${totalSolicitudes}</div>

                    <div class="stat-foot">
                        Total de solicitudes bajo tu responsabilidad
                    </div>

                </article>

                <!-- PENDIENTES -->
                <article class="stat-card">

                    <div class="stat-top">
                        <div class="stat-icon icon-orange">
                            <svg viewBox="0 0 24 24">
                                <circle cx="12" cy="12" r="9"/>
                                <path d="M12 7v5l3 2"/>
                            </svg>
                        </div>
                        <span class="stat-tag">PENDIENTES</span>
                    </div>

                    <p class="stat-title">Pendientes de análisis</p>
                    <div class="stat-value">${pendientes}</div>

                    <div class="stat-foot">
                        Solicitudes que requieren revisión
                    </div>

                </article>

                <!-- EN REVISIÓN -->
                <article class="stat-card">

                    <div class="stat-top">
                        <div class="stat-icon icon-purple">
                            <svg viewBox="0 0 24 24">
                                <circle cx="11" cy="11" r="7"/>
                                <path d="m16 16 4 4M11 8v3l2 2"/>
                            </svg>
                        </div>
                        <span class="stat-tag">EN PROCESO</span>
                    </div>

                    <p class="stat-title">En revisión</p>
                    <div class="stat-value">${enRevision}</div>

                    <div class="stat-foot">
                        Solicitudes actualmente en revisión
                    </div>

                </article>

                <!-- APROBADAS -->
                <article class="stat-card">

                    <div class="stat-top">
                        <div class="stat-icon icon-green">
                            <svg viewBox="0 0 24 24">
                                <circle cx="12" cy="12" r="9"/>
                                <path d="m8 12 3 3 5-6"/>
                            </svg>
                        </div>
                        <span class="stat-tag">APROBADAS</span>
                    </div>

                    <p class="stat-title">Solicitudes aprobadas</p>
                    <div class="stat-value">${aprobadas}</div>

                    <div class="stat-foot">
                        Solicitudes con resultado favorable
                    </div>

                </article>

                <!-- RECHAZADAS -->
                <article class="stat-card">

                    <div class="stat-top">
                        <div class="stat-icon icon-red">
                            <svg viewBox="0 0 24 24">
                                <circle cx="12" cy="12" r="9"/>
                                <path d="m9 9 6 6m0-6-6 6"/>
                            </svg>
                        </div>
                        <span class="stat-tag">RECHAZADAS</span>
                    </div>

                    <p class="stat-title">Solicitudes rechazadas</p>
                    <div class="stat-value">${rechazadas}</div>

                    <div class="stat-foot">
                        Solicitudes con resultado desfavorable
                    </div>

                </article>

            </div>

            <!-- GRÁFICO CIRCULAR -->
            <section class="chart-card">

                <div class="chart-heading">
                    <h3>Distribución de solicitudes</h3>
                    <p>
                        Visualiza el estado actual de tus solicitudes asignadas
                    </p>
                </div>

                <div class="chart-content">

                    <div class="donut-container">

                        <div class="donut-chart"
                             style="
                                background: conic-gradient(
                                    #e8a23b 0%
                                    ${totalSolicitudes > 0 ? (pendientes * 100.0 / totalSolicitudes) : 0}%,

                                    #477fce
                                    ${totalSolicitudes > 0 ? (pendientes * 100.0 / totalSolicitudes) : 0}%
                                    ${totalSolicitudes > 0 ? ((pendientes + enRevision) * 100.0 / totalSolicitudes) : 0}%,

                                    #35a47c
                                    ${totalSolicitudes > 0 ? ((pendientes + enRevision) * 100.0 / totalSolicitudes) : 0}%
                                    ${totalSolicitudes > 0 ? ((pendientes + enRevision + aprobadas) * 100.0 / totalSolicitudes) : 0}%,

                                    #d9656c
                                    ${totalSolicitudes > 0 ? ((pendientes + enRevision + aprobadas) * 100.0 / totalSolicitudes) : 0}%
                                    100%
                                );
                             ">

                            <div class="donut-hole">
                                <span class="donut-total">
                                    ${totalSolicitudes}
                                </span>
                                <span class="donut-label">
                                    Solicitudes
                                </span>
                            </div>

                        </div>

                    </div>

                    <div class="chart-legend">

                        <div class="legend-item">
                            <div class="legend-left">
                                <span class="legend-color legend-pending"></span>
                                <span class="legend-name">Pendientes</span>
                            </div>
                            <span class="legend-value">${pendientes}</span>
                        </div>

                        <div class="legend-item">
                            <div class="legend-left">
                                <span class="legend-color legend-review"></span>
                                <span class="legend-name">En revisión</span>
                            </div>
                            <span class="legend-value">${enRevision}</span>
                        </div>

                        <div class="legend-item">
                            <div class="legend-left">
                                <span class="legend-color legend-approved"></span>
                                <span class="legend-name">Aprobadas</span>
                            </div>
                            <span class="legend-value">${aprobadas}</span>
                        </div>

                        <div class="legend-item">
                            <div class="legend-left">
                                <span class="legend-color legend-rejected"></span>
                                <span class="legend-name">Rechazadas</span>
                            </div>
                            <span class="legend-value">${rechazadas}</span>
                        </div>

                    </div>

                </div>

                <div class="chart-empty"
                     style="${totalSolicitudes > 0 ? 'display:none;' : ''}">
                    Aún no tienes solicitudes asignadas para mostrar en el gráfico.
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
