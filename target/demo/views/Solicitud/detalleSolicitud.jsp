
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
%>

<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Detalle de solicitud | EMERCRED</title>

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

        .detail-page-header {
            margin-bottom: 25px;
        }

        .detail-breadcrumb {
            color: #718096;
            font-size: 12px;
            margin-bottom: 12px;
        }

        .detail-breadcrumb span {
            color: #1769aa;
            font-weight: 600;
        }

        .detail-header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
        }

        .detail-header-content h1 {
            color: #142d4e;
            font-size: 25px;
            font-weight: 700;
            margin: 0 0 8px;
        }

        .detail-header-content p {
            color: #718096;
            font-size: 13px;
            margin: 0;
        }

        .detail-header-actions {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .btn-detail {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            min-height: 40px;
            padding: 0 16px;
            border-radius: 8px;
            font-family: inherit;
            font-size: 12px;
            font-weight: 700;
            text-decoration: none;
            transition: .2s;
            border: none;
            cursor: pointer;
        }

        .btn-back {
            background: #eaf3fc;
            color: #1769aa;
        }

        .btn-back:hover {
            background: #dceafa;
        }

        .btn-assign {
            background: #e5f7ed;
            color: #16834b;
        }

        .btn-assign:hover {
            background: #d3f0df;
        }

        .detail-card {
            background: #fff;
            border: 1px solid #e6ebf2;
            border-radius: 14px;
            padding: 25px;
            margin-bottom: 20px;
            box-shadow: 0 5px 20px rgba(20, 45, 78, .05);
        }

        .detail-card-header {
            display: flex;
            align-items: center;
            gap: 13px;
            margin-bottom: 23px;
            padding-bottom: 16px;
            border-bottom: 1px solid #e6ebf2;
        }

        .detail-card-icon {
            width: 42px;
            height: 42px;
            border-radius: 11px;
            background: #eaf3fc;
            color: #1769aa;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            font-size: 19px;
        }

        .detail-card-header h3 {
            color: #183b63;
            font-size: 16px;
            margin: 0 0 5px;
        }

        .detail-card-header p {
            color: #8290a3;
            font-size: 12px;
            margin: 0;
        }

        .detail-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 23px;
        }

        .detail-item {
            min-width: 0;
        }

        .detail-item label {
            display: block;
            color: #8290a3;
            font-size: 11px;
            font-weight: 600;
            margin-bottom: 7px;
        }

        .detail-item p {
            color: #29384b;
            font-size: 13px;
            font-weight: 600;
            overflow-wrap: anywhere;
            line-height: 1.5;
        }

        .detail-code {
            color: #1769aa !important;
            font-size: 16px !important;
            font-weight: 800 !important;
        }

        .detail-amount {
            color: #1769aa !important;
            font-size: 18px !important;
            font-weight: 800 !important;
        }

        .detail-status {
            display: inline-block;
            padding: 6px 11px;
            border-radius: 20px;
            background: #eaf3fc;
            color: #1769aa;
            font-size: 10px;
            font-weight: 700;
        }

        .detail-status-pendiente {
            background: #fff5df;
            color: #a66b00;
        }

        .detail-status-revision {
            background: #eaf3fc;
            color: #1769aa;
        }

        .detail-status-aprobado {
            background: #e5f7ed;
            color: #16834b;
        }

        .detail-status-rechazado {
            background: #fff0f0;
            color: #b83232;
        }

        .detail-muted {
            color: #8290a3 !important;
            font-weight: 400 !important;
            font-style: italic;
        }

        .detail-observation {
            background: #f4f7fb;
            border-left: 4px solid #1769aa;
            border-radius: 7px;
            padding: 16px;
            color: #46566b;
            font-size: 13px;
            line-height: 1.7;
            overflow-wrap: anywhere;
        }

        .detail-timeline {
            padding-left: 12px;
        }

        .detail-movement {
            position: relative;
            padding: 0 0 25px 25px;
            border-left: 2px solid #dce6f1;
        }

        .detail-movement:last-child {
            border-left-color: transparent;
            padding-bottom: 0;
        }

        .detail-movement::before {
            content: "";
            position: absolute;
            left: -7px;
            top: 2px;
            width: 12px;
            height: 12px;
            background: #1769aa;
            border-radius: 50%;
            border: 2px solid #fff;
        }

        .detail-movement h4 {
            color: #183b63;
            font-size: 14px;
            margin-bottom: 7px;
        }

        .detail-movement p {
            color: #59687a;
            font-size: 12px;
            line-height: 1.6;
            margin-bottom: 5px;
            overflow-wrap: anywhere;
        }

        .detail-movement .movement-date {
            color: #8290a3;
            font-size: 11px;
            margin-bottom: 9px;
        }

        .detail-form {
            display: flex;
            flex-direction: column;
            gap: 17px;
        }

        .detail-field label {
            display: block;
            color: #40516a;
            font-size: 12px;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .detail-field select,
        .detail-field textarea {
            width: 100%;
            box-sizing: border-box;
            padding: 12px 14px;
            border: 1px solid #dce3ec;
            border-radius: 8px;
            background: #fff;
            color: #29384b;
            font-family: inherit;
            font-size: 12px;
            outline: none;
        }

        .detail-field select:focus,
        .detail-field textarea:focus {
            border-color: #1769aa;
            box-shadow: 0 0 0 3px rgba(23, 105, 170, .10);
        }

        .detail-field textarea {
            min-height: 115px;
            resize: vertical;
        }

        .btn-update {
            align-self: flex-start;
            min-height: 42px;
            padding: 0 19px;
            border: none;
            border-radius: 8px;
            background: #1769aa;
            color: #fff;
            font-family: inherit;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
            transition: .2s;
        }

        .btn-update:hover {
            background: #12568e;
        }

        .detail-note {
            color: #8290a3;
            font-size: 11px;
            line-height: 1.6;
        }

        .detail-alert {
            padding: 13px 16px;
            border-radius: 8px;
            margin-bottom: 18px;
            font-size: 12px;
        }

        .detail-alert-success {
            background: #eaf7ef;
            color: #247343;
            border: 1px solid #c9e8d4;
        }

        .detail-alert-error {
            background: #fff0f0;
            color: #a12d2d;
            border: 1px solid #f2cccc;
        }

        .detail-empty {
            color: #8290a3;
            font-size: 12px;
            font-style: italic;
        }

        .detail-final-message {
            padding: 16px;
            border-radius: 8px;
            background: #f4f7fb;
            color: #52647b;
            font-size: 12px;
            line-height: 1.6;
        }

        .admin-footer {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 10px;
        }

        @media(max-width: 900px) {
            .detail-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media(max-width: 650px) {
            .detail-card {
                padding: 18px;
            }

            .detail-grid {
                grid-template-columns: 1fr;
            }

            .detail-header-content h1 {
                font-size: 22px;
            }

            .detail-header-actions {
                width: 100%;
            }

            .detail-header-actions .btn-detail {
                flex: 1;
            }

            .btn-update {
                width: 100%;
            }
        }

    </style>

</head>

<body>

<div class="admin-layout">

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

            <c:choose>

                <%-- ADMINISTRADOR --%>
                <c:when test="${sessionScope.nivel eq '1'}">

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
                    class="nav-link">
                        <svg viewBox="0 0 24 24">
                            <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                            <circle cx="9" cy="7" r="4"/>
                            <path d="M19 8v6m-3-3h6"/>
                        </svg>
                        <span>Usuarios</span>
                    </a>

                    <a href="${pageContext.request.contextPath}/cliente?accion=consultarCliente"
                    class="nav-link">
                        <svg viewBox="0 0 24 24">
                            <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                            <circle cx="9" cy="7" r="4"/>
                            <path d="M22 21v-2a4 4 0 0 0-3-3.87"/>
                            <path d="M16 3.13a4 4 0 0 1 0 7.75"/>
                        </svg>
                        <span>Clientes</span>
                    </a>

                    <a href="${pageContext.request.contextPath}/solicitud?accion=listar"
                    class="nav-link active">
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
                            <path d="M3 10h18M5 10v9m4-9v9m6-9v9m4-9v9M3 21h18M12 3 2 8h20L12 3z"/>
                        </svg>
                        <span>Entidades financieras</span>
                    </a>

                    <a href="${pageContext.request.contextPath}/productoFinanciero?accion=listar"
                    class="nav-link">
                        <svg viewBox="0 0 24 24">
                            <rect x="3" y="4" width="18" height="16" rx="2"/>
                            <path d="M3 10h18M8 15h3"/>
                        </svg>
                        <span>Productos financieros</span>
                    </a>

                </c:when>

                <%-- ASESOR COMERCIAL --%>
                <c:when test="${sessionScope.nivel eq '2'}">

                    <a href="${pageContext.request.contextPath}/asesor?accion=dashboardAsesor"
                    class="nav-link">
                        <svg viewBox="0 0 24 24">
                            <rect x="3" y="3" width="7" height="7" rx="1"/>
                            <rect x="14" y="3" width="7" height="7" rx="1"/>
                            <rect x="14" y="14" width="7" height="7" rx="1"/>
                            <rect x="3" y="14" width="7" height="7" rx="1"/>
                        </svg>
                        <span>Dashboard</span>
                    </a>

                    <a href="${pageContext.request.contextPath}/cliente?accion=consultarCliente"
                    class="nav-link">
                        <svg viewBox="0 0 24 24">
                            <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                            <circle cx="9" cy="7" r="4"/>
                            <path d="M22 21v-2a4 4 0 0 0-3-3.87"/>
                            <path d="M16 3.13a4 4 0 0 1 0 7.75"/>
                        </svg>
                        <span>Clientes</span>
                    </a>

                    <a href="${pageContext.request.contextPath}/solicitud?accion=listar"
                    class="nav-link active">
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
                            <path d="M3 10h18M5 10v9m4-9v9m6-9v9m4-9v9M3 21h18M12 3 2 8h20L12 3z"/>
                        </svg>
                        <span>Entidades financieras</span>
                    </a>

                    <a href="${pageContext.request.contextPath}/productoFinanciero?accion=listar"
                    class="nav-link">
                        <svg viewBox="0 0 24 24">
                            <rect x="3" y="4" width="18" height="16" rx="2"/>
                            <path d="M3 10h18M8 15h3"/>
                        </svg>
                        <span>Productos financieros</span>
                    </a>

                </c:when>

                <%-- ANALISTA DE CRÉDITO --%>
                <c:when test="${sessionScope.nivel eq '3'}">

                    <a href="${pageContext.request.contextPath}/analista?accion=dashboardAnalista"
                    class="nav-link">
                        <svg viewBox="0 0 24 24">
                            <rect x="3" y="3" width="7" height="7" rx="1"/>
                            <rect x="14" y="3" width="7" height="7" rx="1"/>
                            <rect x="14" y="14" width="7" height="7" rx="1"/>
                            <rect x="3" y="14" width="7" height="7" rx="1"/>
                        </svg>
                        <span>Dashboard</span>
                    </a>

                    <a href="${pageContext.request.contextPath}/solicitud?accion=listar"
                    class="nav-link active">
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
                            <path d="M19 8v6m-3-3h6"/>
                        </svg>
                        <span>Consultar clientes</span>
                    </a>

                </c:when>

            </c:choose>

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

                    <h2>
                        <%= "1".equals(nivel) ? "Panel de administración"
                            : "2".equals(nivel) ? "Panel de Asesor comercial"
                            : "Panel del analista de crédito" %>
                    </h2>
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

            <div class="detail-page-header">

                <div class="detail-breadcrumb">
                    <%= rol %> / Solicitudes /
                    <span>Detalle de solicitud</span>
                </div>

                <div class="detail-header-content">

                    <div>
                        <h1>Detalle de solicitud</h1>

                        <p>
                            Información general y seguimiento de la solicitud de crédito.
                        </p>
                    </div>

                    <div class="detail-header-actions">

                        <a class="btn-detail btn-back"
                           href="${pageContext.request.contextPath}/solicitud?accion=listar">
                            Volver a solicitudes
                        </a>

                        <c:if test="${sessionScope.nivel eq '1'
                            and detalleSolicitud.estadoCodigo eq 'PENDIENTE'
                            and empty detalleSolicitud.analista}">

                            <a class="btn-detail btn-assign"
                               href="${pageContext.request.contextPath}/solicitud?accion=asignar&id=${detalleSolicitud.idSolicitud}">
                                Asignar analista
                            </a>

                        </c:if>

                    </div>

                </div>

            </div>

            <c:if test="${param.actualizado eq 'exitoso'}">
                <div class="detail-alert detail-alert-success">
                    El estado de la solicitud se actualizó correctamente.
                </div>
            </c:if>

            <c:if test="${param.error eq 'comentario'}">
                <div class="detail-alert detail-alert-error">
                    Debes ingresar un comentario de máximo 1000 caracteres.
                </div>
            </c:if>

            <c:if test="${param.error eq 'actualizacion'}">
                <div class="detail-alert detail-alert-error">
                    No fue posible actualizar la solicitud. Verifica los datos e inténtalo nuevamente.
                </div>
            </c:if>

            <section class="detail-card">

                <div class="detail-card-header">
                    <div class="detail-card-icon">▤</div>

                    <div>
                        <h3>Información general</h3>
                        <p>Datos principales de la solicitud.</p>
                    </div>
                </div>

                <div class="detail-grid">

                    <div class="detail-item">
                        <label>Código de solicitud</label>
                        <p class="detail-code">
                            <c:out value="${detalleSolicitud.codigoSolicitud}"/>
                        </p>
                    </div>

                    <div class="detail-item">
                        <label>Fecha de registro</label>
                        <p>
                            <fmt:formatDate
                                value="${detalleSolicitud.fechaSolicitud}"
                                pattern="dd/MM/yyyy HH:mm"/>
                        </p>
                    </div>

                    <div class="detail-item">
                        <label>Estado actual</label>
                        <p>
                            <c:choose>

                                <c:when test="${detalleSolicitud.estadoCodigo eq 'PENDIENTE'}">
                                    <span class="detail-status detail-status-pendiente">
                                        Pendiente
                                    </span>
                                </c:when>

                                <c:when test="${detalleSolicitud.estadoCodigo eq 'EN_REVISION'}">
                                    <span class="detail-status detail-status-revision">
                                        En revisión
                                    </span>
                                </c:when>

                                <c:when test="${detalleSolicitud.estadoCodigo eq 'APROBADO'}">
                                    <span class="detail-status detail-status-aprobado">
                                        Aprobada
                                    </span>
                                </c:when>

                                <c:when test="${detalleSolicitud.estadoCodigo eq 'RECHAZADO'}">
                                    <span class="detail-status detail-status-rechazado">
                                        Rechazada
                                    </span>
                                </c:when>

                                <c:otherwise>
                                    <span class="detail-status">
                                        <c:out value="${detalleSolicitud.estadoNombre}"/>
                                    </span>
                                </c:otherwise>

                            </c:choose>
                        </p>
                    </div>

                </div>

            </section>

            <section class="detail-card">

                <div class="detail-card-header">
                    <div class="detail-card-icon">♙</div>

                    <div>
                        <h3>Información del cliente</h3>
                        <p>Datos personales y de contacto del solicitante.</p>
                    </div>
                </div>

                <div class="detail-grid">

                    <div class="detail-item">
                        <label>Nombres</label>
                        <p>
                            <c:out value="${detalleSolicitud.nombresCliente}"/>
                        </p>
                    </div>

                    <div class="detail-item">
                        <label>Apellidos</label>
                        <p>
                            <c:out value="${detalleSolicitud.apellidosCliente}"/>
                        </p>
                    </div>

                    <div class="detail-item">
                        <label>Tipo de documento</label>
                        <p>
                            <c:out value="${detalleSolicitud.tipoDocumento}"/>
                        </p>
                    </div>

                    <div class="detail-item">
                        <label>Número de documento</label>
                        <p>
                            <c:out value="${detalleSolicitud.numeroDocumento}"/>
                        </p>
                    </div>

                    <div class="detail-item">
                        <label>Correo electrónico</label>
                        <p>
                            <c:out value="${detalleSolicitud.correoCliente}"/>
                        </p>
                    </div>

                    <div class="detail-item">
                        <label>Teléfono</label>
                        <p>
                            <c:out value="${detalleSolicitud.telefonoCliente}"/>
                        </p>
                    </div>

                </div>

            </section>

            <section class="detail-card">

                <div class="detail-card-header">
                    <div class="detail-card-icon">$</div>

                    <div>
                        <h3>Información del crédito</h3>
                        <p>Características del producto financiero solicitado.</p>
                    </div>
                </div>

                <div class="detail-grid">

                    <div class="detail-item">
                        <label>Entidad financiera</label>
                        <p>
                            <c:out value="${detalleSolicitud.entidadFinanciera}"/>
                        </p>
                    </div>

                    <div class="detail-item">
                        <label>Producto financiero</label>
                        <p>
                            <c:out value="${detalleSolicitud.producto}"/>
                        </p>
                    </div>

                    <div class="detail-item">
                        <label>Monto solicitado</label>
                        <p class="detail-amount">
                            <fmt:formatNumber
                                value="${detalleSolicitud.montoSolicitado}"
                                type="currency"
                                currencySymbol="$"
                                maxFractionDigits="0"/>
                        </p>
                    </div>

                    <div class="detail-item">
                        <label>Plazo solicitado</label>
                        <p>
                            <c:out value="${detalleSolicitud.plazoMeses}"/> meses
                        </p>
                    </div>

                </div>

            </section>

            <section class="detail-card">

                <div class="detail-card-header">
                    <div class="detail-card-icon">♧</div>

                    <div>
                        <h3>Responsables de la solicitud</h3>
                        <p>Personal encargado del proceso de crédito.</p>
                    </div>
                </div>

                <div class="detail-grid">

                    <div class="detail-item">
                        <label>Asesor comercial</label>
                        <p>
                            <c:out value="${detalleSolicitud.asesor}"/>
                        </p>
                    </div>

                    <div class="detail-item">
                        <label>Analista de crédito asignado</label>

                        <c:choose>

                            <c:when test="${not empty detalleSolicitud.analista}">
                                <p>
                                    <c:out value="${detalleSolicitud.analista}"/>
                                </p>
                            </c:when>

                            <c:otherwise>
                                <p class="detail-muted">
                                    Pendiente de asignación
                                </p>
                            </c:otherwise>

                        </c:choose>

                    </div>

                </div>

            </section>

            <section class="detail-card">

                <div class="detail-card-header">
                    <div class="detail-card-icon">☰</div>

                    <div>
                        <h3>Observación del asesor</h3>
                        <p>Información adicional registrada al crear la solicitud.</p>
                    </div>
                </div>

                <c:choose>

                    <c:when test="${not empty detalleSolicitud.observacionAsesor}">
                        <div class="detail-observation">
                            <c:out value="${detalleSolicitud.observacionAsesor}"/>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <p class="detail-empty">
                            No se registraron observaciones del asesor.
                        </p>
                    </c:otherwise>

                </c:choose>

            </section>

            <section class="detail-card">

                <div class="detail-card-header">
                    <div class="detail-card-icon">◷</div>

                    <div>
                        <h3>Historial de seguimiento</h3>
                        <p>Registro cronológico de los movimientos de la solicitud.</p>
                    </div>
                </div>

                <c:choose>

                    <c:when test="${not empty historialSolicitud}">

                        <div class="detail-timeline">

                            <c:forEach var="movimiento"
                                       items="${historialSolicitud}">

                                <div class="detail-movement">

                                    <h4>
                                        <c:out value="${movimiento.estadoNuevo}"/>
                                    </h4>

                                    <p class="movement-date">
                                        <fmt:formatDate
                                            value="${movimiento.fechaCambio}"
                                            pattern="dd/MM/yyyy HH:mm"/>
                                    </p>

                                    <p>
                                        <strong>Estado anterior:</strong>
                                        <c:out value="${movimiento.estadoAnterior}"/>
                                    </p>

                                    <p>
                                        <strong>Usuario:</strong>
                                        <c:out value="${movimiento.usuario}"/>
                                    </p>

                                    <p>
                                        <strong>Comentario:</strong>

                                        <c:choose>
                                            <c:when test="${not empty movimiento.comentario}">
                                                <c:out value="${movimiento.comentario}"/>
                                            </c:when>
                                            <c:otherwise>
                                                Sin comentario registrado.
                                            </c:otherwise>
                                        </c:choose>
                                    </p>

                                </div>

                            </c:forEach>

                        </div>

                    </c:when>

                    <c:otherwise>

                        <p class="detail-empty">
                            No hay movimientos registrados para esta solicitud.
                        </p>

                    </c:otherwise>

                </c:choose>

            </section>

            <c:if test="${sessionScope.nivel eq '3'
                and detalleSolicitud.estadoCodigo ne 'APROBADO'
                and detalleSolicitud.estadoCodigo ne 'RECHAZADO'}">

                <section class="detail-card">

                    <div class="detail-card-header">
                        <div class="detail-card-icon">✎</div>

                        <div>
                            <h3>Actualizar solicitud</h3>
                            <p>Registrar el resultado de la revisión del crédito.</p>
                        </div>
                    </div>

                    <form class="detail-form"
                          method="post"
                          action="${pageContext.request.contextPath}/solicitud">

                        <input type="hidden"
                               name="accion"
                               value="actualizarEstado">

                        <input type="hidden"
                               name="idSolicitud"
                               value="${detalleSolicitud.idSolicitud}">

                        <div class="detail-field">

                            <label for="idEstado">
                                Nuevo estado
                            </label>

                            <select id="idEstado"
                                    name="idEstado"
                                    required>

                                <option value="">
                                    Selecciona un estado
                                </option>

                                <c:forEach var="estado"
                                           items="${listaEstados}">

                                    <c:if test="${estado.codigo eq 'EN_REVISION'
                                        or estado.codigo eq 'APROBADO'
                                        or estado.codigo eq 'RECHAZADO'}">

                                        <option value="${estado.idEstado}">
                                            <c:out value="${estado.nombre}"/>
                                        </option>

                                    </c:if>

                                </c:forEach>

                            </select>

                        </div>

                        <div class="detail-field">

                            <label for="comentario">
                                Comentario u observación
                            </label>

                            <textarea id="comentario"
                                      name="comentario"
                                      maxlength="1000"
                                      placeholder="Describe las actividades realizadas o el motivo de la decisión..."
                                      required></textarea>

                        </div>

                        <button type="submit" class="btn-update">
                            Actualizar solicitud
                        </button>

                        <p class="detail-note">
                            Los cambios realizados quedarán registrados
                            automáticamente en el historial de seguimiento.
                        </p>

                    </form>

                </section>

            </c:if>

            <c:if test="${sessionScope.nivel eq '3'
                and (detalleSolicitud.estadoCodigo eq 'APROBADO'
                or detalleSolicitud.estadoCodigo eq 'RECHAZADO')}">

                <section class="detail-card">

                    <div class="detail-card-header">
                        <div class="detail-card-icon">✓</div>

                        <div>
                            <h3>Seguimiento finalizado</h3>
                            <p>La revisión de esta solicitud ha concluido.</p>
                        </div>
                    </div>

                    <div class="detail-final-message">
                        Esta solicitud ya tiene un estado final.
                        No es posible realizar nuevas actualizaciones.
                    </div>

                </section>

            </c:if>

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
