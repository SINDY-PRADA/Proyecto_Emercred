
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpServletResponse" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.Locale" %>
<%@ page import="java.time.YearMonth" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ page import="model.dashboardAdminVo" %>

<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String nivel = (String) session.getAttribute("nivel");

    if (!"1".equals(nivel)) {
        response.sendError(HttpServletResponse.SC_FORBIDDEN,
                "No tienes permisos para acceder a este módulo.");
        return;
    }

    String usuario = session.getAttribute("username").toString();

    dashboardAdminVo indicadores =
            (dashboardAdminVo) request.getAttribute("indicadores");

    Map<String, Integer> solicitudesMes =
            (Map<String, Integer>) request.getAttribute("solicitudesMes");

    int pendientes = indicadores != null ? indicadores.getPendientes() : 0;
    int enRevision = indicadores != null ? indicadores.getEnRevision() : 0;
    int aprobadas = indicadores != null ? indicadores.getAprobadas() : 0;
    int rechazadas = indicadores != null ? indicadores.getRechazadas() : 0;
    int total = indicadores != null ? indicadores.getTotalSolicitudes() : 0;

    double porcentajePendientes = total > 0 ? pendientes * 100.0 / total : 0;
    double porcentajeRevision = total > 0 ? enRevision * 100.0 / total : 0;
    double porcentajeAprobadas = total > 0 ? aprobadas * 100.0 / total : 0;
    double porcentajeRechazadas = total > 0 ? rechazadas * 100.0 / total : 0;

    double acumuladoRevision = porcentajePendientes + porcentajeRevision;
    double acumuladoAprobadas = acumuladoRevision + porcentajeAprobadas;

    int maxSolicitudes = 0;

    if (solicitudesMes != null) {
        for (Integer cantidad : solicitudesMes.values()) {
            if (cantidad != null && cantidad > maxSolicitudes) {
                maxSolicitudes = cantidad;
            }
        }
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Dashboard | EMERCRED</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/emercred.admin.css">

    <!-- ESTILOS DEL DASHBOARD -->
    <style>

        /* TARJETAS DE INDICADORES */

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 20px;
        }

        .stat-card {
            position: relative;
            padding: 24px;
            min-height: 185px;
            background: #ffffff;
            border: 1px solid #e8edf4;
            border-radius: 16px;
            box-shadow: 0 4px 14px rgba(30, 64, 120, 0.06);
            transition: transform .2s ease, box-shadow .2s ease;
        }

        .stat-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 9px 22px rgba(30, 64, 120, 0.11);
        }

        .stat-top {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 19px;
        }

        .stat-icon {
            width: 58px;
            height: 58px;
            min-width: 58px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 15px;
        }

        .stat-icon svg {
            width: 31px;
            height: 31px;
            fill: none;
            stroke: currentColor;
            stroke-width: 1.8;
            stroke-linecap: round;
            stroke-linejoin: round;
        }

        .icon-orange {
            background: #fff1dc !important;
            color: #d88b18 !important;
        }

        .icon-purple {
            background: #f0eaff !important;
            color: #7955c9 !important;
        }

        .icon-green {
            background: #e2f5eb !important;
            color: #21875b !important;
        }

        .icon-red {
            background: #fde5e7 !important;
            color: #d32f3f !important;
        }

        .stat-tag {
            font-size: 10px;
            font-weight: 800;
            letter-spacing: .7px;
            color: #64748b;
        }

        .stat-title {
            margin: 0 0 7px;
            font-size: 14px;
            font-weight: 600;
            color: #64748b;
        }

        .stat-value {
            font-size: 34px;
            line-height: 1.2;
            font-weight: 800;
            color: #172b4d;
            margin-bottom: 9px;
        }

        .stat-foot {
            font-size: 12px;
            color: #8793a5;
        }

        @media (max-width: 1100px) {
            .stats-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media (max-width: 550px) {
            .stats-grid {
                grid-template-columns: 1fr;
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

            <a href="${pageContext.request.contextPath}/administrador?accion=dashboardAdmin"
               class="nav-link active">

                <svg viewBox="0 0 24 24">
                    <rect x="3" y="3" width="7" height="7" rx="1"/>
                    <rect x="14" y="3" width="7" height="7" rx="1"/>
                    <rect x="14" y="14" width="7" height="7" rx="1"/>
                    <rect x="3" y="14" width="7" height="7" rx="1"/>
                </svg>

                <span>Dashboard</span>
            </a>

            <a href="${pageContext.request.contextPath}/usuario?accion=consultarUsuario"
               class="nav-link">

                <svg viewBox="0 0 24 24">
                    <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                    <circle cx="9" cy="7" r="4"/>
                    <path d="M20 8v6m3-3h-6"/>
                </svg>

                <span>Usuarios</span>
            </a>

            <a href="${pageContext.request.contextPath}/cliente?accion=consultarCliente"
               class="nav-link">

                <svg viewBox="0 0 24 24">
                    <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                    <circle cx="9" cy="7" r="4"/>
                    <path d="M19 8v6m-3-3h6"/>
                </svg>

                <span>Clientes</span>
            </a>

            <a href="${pageContext.request.contextPath}/solicitud?accion=consultarSolicitud"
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
               class="nav-link">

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
                        <span>Administrador</span>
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
                        PANEL GENERAL
                    </span>

                    <h1>¡Bienvenido, <%= usuario %>!</h1>

                    <p>
                        Administra y supervisa las operaciones
                        de crédito desde un solo lugar.
                    </p>

                </div>

            </div>

            <!-- INDICADORES -->
            <div class="section-heading">

                <div>
                    <h3>Resumen general</h3>
                    <p>Estado actual de las solicitudes de crédito</p>
                </div>

            </div>

            <div class="stats-grid">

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

                    <p class="stat-title">Solicitudes pendientes</p>

                    <div class="stat-value"><%= pendientes %></div>

                    <div class="stat-foot">
                        Pendientes de revisión
                    </div>

                </article>

                <!-- EN REVISION -->
                <article class="stat-card">

                    <div class="stat-top">

                        <div class="stat-icon icon-purple">
                            <svg viewBox="0 0 24 24">
                                <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                                <path d="M14 2v6h6"/>
                                <circle cx="11" cy="15" r="3"/>
                                <path d="m13 17 2 2"/>
                            </svg>
                        </div>

                        <span class="stat-tag">EN GESTIÓN</span>

                    </div>

                    <p class="stat-title">En revisión</p>

                    <div class="stat-value"><%= enRevision %></div>

                    <div class="stat-foot">
                        En evaluación por analistas
                    </div>

                </article>

                <!-- APROBADAS -->
                <article class="stat-card">

                    <div class="stat-top">

                        <div class="stat-icon icon-green">
                            <svg viewBox="0 0 24 24">
                                <path d="M12 2 20 5v6c0 5-3.5 9-8 11-4.5-2-8-6-8-11V5z"/>
                                <path d="m8 12 3 3 5-6"/>
                            </svg>
                        </div>

                        <span class="stat-tag">APROBADAS</span>

                    </div>

                    <p class="stat-title">Solicitudes aprobadas</p>

                    <div class="stat-value"><%= aprobadas %></div>

                    <div class="stat-foot">
                        Créditos aprobados
                    </div>

                </article>

                <!-- RECHAZADAS -->
                <article class="stat-card">

                    <div class="stat-top">

                        <div class="stat-icon icon-red">
                            <svg viewBox="0 0 24 24">
                                <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                                <path d="M14 2v6h6"/>
                                <path d="m9 13 5 5m0-5-5 5"/>
                            </svg>
                        </div>

                        <span class="stat-tag">RECHAZADAS</span>

                    </div>

                    <p class="stat-title">Solicitudes rechazadas</p>

                    <div class="stat-value"><%= rechazadas %></div>

                    <div class="stat-foot">
                        Créditos no aprobados
                    </div>

                </article>

            </div>

            <!-- GRÁFICOS -->
            <div class="section-heading" style="margin-top:30px;">

                <div>
                    <h3>Estadísticas de solicitudes</h3>
                    <p>Comportamiento y distribución de los créditos</p>
                </div>

            </div>

            <div style="display:grid; grid-template-columns:repeat(auto-fit,minmax(280px,1fr)); gap:20px;">

                <!-- GRÁFICO MENSUAL -->
                <section class="content-card" style="padding:24px;">

                    <div class="card-heading">

                        <div>
                            <h3>Solicitudes por mes</h3>
                            <p>Registros de los últimos seis meses</p>
                        </div>

                    </div>

                    <div style="display:flex; align-items:flex-end; justify-content:space-around; gap:12px; min-height:220px; padding-top:25px;">

                        <%
                            if (solicitudesMes != null && !solicitudesMes.isEmpty()) {

                                for (Map.Entry<String, Integer> entrada
                                        : solicitudesMes.entrySet()) {

                                    String periodo = entrada.getKey();
                                    int cantidad = entrada.getValue();

                                    int altura = maxSolicitudes > 0
                                            ? (int) Math.round(cantidad * 150.0 / maxSolicitudes)
                                            : 0;

                                    if (cantidad > 0 && altura < 8) {
                                        altura = 8;
                                    }

                                    String mes = periodo;

                                    try {
                                        mes = YearMonth.parse(periodo).format(
                                                DateTimeFormatter.ofPattern(
                                                        "MMM/yy",
                                                        new Locale("es", "CO")));
                                    } catch (Exception e) {
                                        // Mantener el periodo original.
                                    }
                        %>

                            <div style="flex:1; display:flex; flex-direction:column; align-items:center; justify-content:flex-end; gap:8px; min-width:0;">

                                <strong style="font-size:13px; color:#334155;">
                                    <%= cantidad %>
                                </strong>

                                <div style="width:100%; max-width:42px; height:<%= altura %>px; min-height:4px; background:#3478d4; border-radius:7px 7px 0 0;">
                                </div>

                                <span style="font-size:11px; color:#64748b; text-align:center;">
                                    <%= mes %>
                                </span>

                            </div>

                        <%
                                }

                            } else {
                        %>

                            <p style="color:#64748b; text-align:center; width:100%;">
                                Todavía no hay solicitudes registradas en este periodo.
                            </p>

                        <%
                            }
                        %>

                    </div>

                </section>

                <!-- GRÁFICO DE DISTRIBUCIÓN -->
                <section class="content-card" style="padding:24px;">

                    <div class="card-heading">

                        <div>
                            <h3>Distribución por estado</h3>
                            <p>Proporción de solicitudes registradas</p>
                        </div>

                    </div>

                    <div style="display:flex; flex-wrap:wrap; align-items:center; justify-content:center; gap:28px; padding:20px 0;">

                        <div style="
                            width:175px;
                            height:175px;
                            flex-shrink:0;
                            border-radius:50%;
                            display:flex;
                            align-items:center;
                            justify-content:center;
                            background:<%= total > 0
                                ? "conic-gradient(#e6a23c 0% " + porcentajePendientes + "%, #7c69d9 " + porcentajePendientes + "% " + acumuladoRevision + "%, #269568 " + acumuladoRevision + "% " + acumuladoAprobadas + "%, #d34f59 " + acumuladoAprobadas + "% 100%)"
                                : "#e2e8f0" %>;
                        ">

                            <div style="width:115px; height:115px; border-radius:50%; background:white; display:flex; flex-direction:column; align-items:center; justify-content:center;">

                                <strong style="font-size:28px; color:#1e293b;">
                                    <%= total %>
                                </strong>

                                <span style="font-size:11px; color:#64748b;">
                                    Solicitudes
                                </span>

                            </div>

                        </div>

                        <div style="display:flex; flex-direction:column; gap:14px;">

                            <div style="display:flex; align-items:center; gap:9px;">
                                <span style="width:11px;height:11px;flex-shrink:0;border-radius:3px;background:#e6a23c;"></span>
                                <span style="font-size:13px;color:#475569;">
                                    Pendientes: <strong><%= pendientes %></strong>
                                    (<%= String.format(Locale.US, "%.1f", porcentajePendientes) %>%)
                                </span>
                            </div>

                            <div style="display:flex; align-items:center; gap:9px;">
                                <span style="width:11px;height:11px;flex-shrink:0;border-radius:3px;background:#7c69d9;"></span>
                                <span style="font-size:13px;color:#475569;">
                                    En revisión: <strong><%= enRevision %></strong>
                                    (<%= String.format(Locale.US, "%.1f", porcentajeRevision) %>%)
                                </span>
                            </div>

                            <div style="display:flex; align-items:center; gap:9px;">
                                <span style="width:11px;height:11px;flex-shrink:0;border-radius:3px;background:#269568;"></span>
                                <span style="font-size:13px;color:#475569;">
                                    Aprobadas: <strong><%= aprobadas %></strong>
                                    (<%= String.format(Locale.US, "%.1f", porcentajeAprobadas) %>%)
                                </span>
                            </div>

                            <div style="display:flex; align-items:center; gap:9px;">
                                <span style="width:11px;height:11px;flex-shrink:0;border-radius:3px;background:#d34f59;"></span>
                                <span style="font-size:13px;color:#475569;">
                                    Rechazadas: <strong><%= rechazadas %></strong>
                                    (<%= String.format(Locale.US, "%.1f", porcentajeRechazadas) %>%)
                                </span>
                            </div>

                        </div>

                    </div>

                </section>

            </div>


            <!-- PIE DE PÁGINA -->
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
