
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

    <title>Solicitudes de crédito | EMERCRED</title>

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
            margin-bottom: 22px;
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

        .search-container {
            margin-bottom: 22px;
        }

        .search-input {
            width: 100%;
            max-width: 420px;
            height: 42px;
            box-sizing: border-box;
            border: 1px solid #dce3ec;
            border-radius: 8px;
            padding: 0 14px;
            font-family: inherit;
            font-size: 12px;
            color: #46566b;
            outline: none;
        }

        .search-input:focus {
            border-color: #1769aa;
            box-shadow: 0 0 0 3px rgba(23, 105, 170, .10);
        }

        .status-tabs {
            display: flex;
            flex-wrap: wrap;
            gap: 9px;
            margin-bottom: 22px;
            border-bottom: 1px solid #e6ebf2;
            padding-bottom: 14px;
        }

        .status-tab {
            border: 1px solid #e0e6ef;
            background: #fff;
            color: #64748b;
            padding: 9px 13px;
            border-radius: 7px;
            font-family: inherit;
            font-size: 11px;
            font-weight: 600;
            cursor: pointer;
            transition: .2s;
        }

        .status-tab:hover,
        .status-tab.active {
            background: #eaf3fc;
            color: #1769aa;
            border-color: #c9def3;
        }

        .tab-count {
            margin-left: 5px;
            font-weight: 800;
        }

        .table-responsive {
            width: 100%;
            overflow-x: auto;
        }

        .users-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 1050px;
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

        .user-name {
            color: #183b63;
            font-weight: 700;
        }

        .user-email {
            color: #718096;
        }

        .status-badge {
            display: inline-block;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 10px;
            font-weight: 700;
            white-space: nowrap;
        }

        .status-pendiente {
            background: #fff5df;
            color: #a66b00;
        }

        .status-revision {
            background: #eaf3fc;
            color: #1769aa;
        }

        .status-aprobado {
            background: #e5f7ed;
            color: #16834b;
        }

        .status-rechazado {
            background: #fff0f0;
            color: #b83232;
        }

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

        .btn-assign {
            background: #e5f7ed;
            color: #16834b;
        }

        .btn-assign:hover {
            background: #d3f0df;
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

        .no-results {
            display: none;
            text-align: center;
            padding: 35px 15px;
            color: #8290a3;
            font-size: 12px;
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

            .search-input {
                max-width: 100%;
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

            <c:choose>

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
                            <path d="M20 8v6m-3-3h6"/>
                        </svg>
                        <span>Usuarios</span>
                    </a>

                    <a href="${pageContext.request.contextPath}/cliente?accion=consultarCliente"
                       class="nav-link">
                        <svg viewBox="0 0 24 24">
                            <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                            <circle cx="9" cy="7" r="4"/>
                        </svg>
                        <span>Clientes</span>
                    </a>

                    <a href="${pageContext.request.contextPath}/solicitud?accion=listar"
                       class="nav-link active">
                        <svg viewBox="0 0 24 24">
                            <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                            <path d="M14 2v6h6M8 13h8M8 17h8"/>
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
                            <path d="M2 10h20M6 15h4"/>
                        </svg>
                        <span>Productos financieros</span>
                    </a>

                </c:when>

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
                        </svg>
                        <span>Clientes</span>
                    </a>

                    <a href="${pageContext.request.contextPath}/solicitud?accion=listar"
                       class="nav-link active">
                        <svg viewBox="0 0 24 24">
                            <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                            <path d="M14 2v6h6M8 13h8M8 17h8"/>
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
                            <path d="M2 10h20M6 15h4"/>
                        </svg>
                        <span>Productos financieros</span>
                    </a>

                </c:when>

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
                            <path d="M14 2v6h6M8 13h8M8 17h8"/>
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

                    <c:choose>

                        <c:when test="${sessionScope.nivel eq '1'}">
                            <span class="topbar-eyebrow">
                                EMERCRED / ADMINISTRACIÓN
                            </span>
                            <h2>Panel de administración</h2>
                        </c:when>

                        <c:when test="${sessionScope.nivel eq '2'}">
                            <span class="topbar-eyebrow">
                                EMERCRED / ASESOR COMERCIAL
                            </span>
                            <h2>Panel de Asesor comercial</h2>
                        </c:when>

                        <c:when test="${sessionScope.nivel eq '3'}">
                            <span class="topbar-eyebrow">
                                EMERCRED / ANALISTA DE CRÉDITO
                            </span>
                            <h2>Panel del analista</h2>
                        </c:when>

                    </c:choose>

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

                    <c:choose>
                        <c:when test="${sessionScope.nivel eq '1'}">
                            Administración
                        </c:when>

                        <c:when test="${sessionScope.nivel eq '2'}">
                            Gestión comercial
                        </c:when>

                        <c:when test="${sessionScope.nivel eq '3'}">
                            Análisis de crédito
                        </c:when>
                    </c:choose>

                    / Solicitudes /
                    <span>Consultar solicitudes</span>

                </div>

                <h1>Gestión de solicitudes de crédito</h1>

                <p>
                    Consulta y realiza seguimiento a las solicitudes
                    de crédito registradas en EMERCRED.
                </p>

            </div>

            <section class="users-card">

                <div class="users-card-header">

                    <div class="users-card-heading">

                        <div class="users-card-icon">
                            <svg viewBox="0 0 24 24">
                                <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                                <path d="M14 2v6h6"/>
                                <path d="M8 13h8M8 17h8"/>
                            </svg>
                        </div>

                        <div>
                            <h3>Solicitudes registradas</h3>
                            <p>Listado de solicitudes de crédito de la plataforma.</p>
                        </div>

                    </div>

                    <c:if test="${sessionScope.nivel eq '2'}">
                        <a class="btn-add-user"
                           href="${pageContext.request.contextPath}/solicitud?accion=nuevo">
                            <svg viewBox="0 0 24 24">
                                <path d="M12 5v14M5 12h14"/>
                            </svg>
                            Nueva solicitud
                        </a>
                    </c:if>

                </div>

                <!-- BUSCADOR -->
                <div class="search-container">

                    <input type="text"
                           id="searchSolicitud"
                           class="search-input"
                           placeholder="Buscar por código, cliente o entidad financiera...">

                </div>

                <!-- FILTROS -->
                <div class="status-tabs">

                    <button type="button"
                            class="status-tab active"
                            data-filter="TODOS">
                        Todos
                        <span class="tab-count" id="countTodos">0</span>
                    </button>

                    <button type="button"
                            class="status-tab"
                            data-filter="PENDIENTE">
                        Pendiente
                        <span class="tab-count" id="countPendiente">0</span>
                    </button>

                    <button type="button"
                            class="status-tab"
                            data-filter="EN_REVISION">
                        En revisión
                        <span class="tab-count" id="countRevision">0</span>
                    </button>

                    <button type="button"
                            class="status-tab"
                            data-filter="APROBADO">
                        Aprobada
                        <span class="tab-count" id="countAprobado">0</span>
                    </button>

                    <button type="button"
                            class="status-tab"
                            data-filter="RECHAZADO">
                        Rechazada
                        <span class="tab-count" id="countRechazado">0</span>
                    </button>

                </div>

                <!-- TABLA -->
                <div class="table-responsive">

                    <table class="users-table">

                        <thead>
                            <tr>
                                <th>Código</th>
                                <th>Cliente</th>
                                <th>Documento</th>
                                <th>Entidad financiera</th>
                                <th>Monto solicitado</th>
                                <th>Estado</th>
                                <th>Fecha</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>

                        <tbody id="solicitudesBody">

                            <c:choose>

                                <c:when test="${not empty listaSolicitudes}">

                                    <c:forEach var="solicitud" items="${listaSolicitudes}">

                                        <tr class="solicitud-row"
                                            data-estado="${solicitud.estadoCodigo}">

                                            <td>
                                                <span class="user-name">
                                                    <c:out value="${solicitud.codigoSolicitud}"/>
                                                </span>
                                            </td>

                                            <td>
                                                <span class="user-name">
                                                    <c:out value="${solicitud.nombresCliente}"/>
                                                    <c:out value="${solicitud.apellidosCliente}"/>
                                                </span>
                                            </td>

                                            <td>
                                                <c:out value="${solicitud.tipoDocumento}"/>
                                                <br>
                                                <span class="user-email">
                                                    <c:out value="${solicitud.numeroDocumento}"/>
                                                </span>
                                            </td>

                                            <td>
                                                <c:out value="${solicitud.entidadFinanciera}"/>
                                            </td>

                                            <td>
                                                <strong>
                                                    $ <c:out value="${solicitud.montoSolicitado}"/>
                                                </strong>
                                            </td>

                                            <td>
                                                <c:choose>

                                                    <c:when test="${solicitud.estadoCodigo eq 'PENDIENTE'}">
                                                        <span class="status-badge status-pendiente">
                                                            Pendiente
                                                        </span>
                                                    </c:when>

                                                    <c:when test="${solicitud.estadoCodigo eq 'EN_REVISION'}">
                                                        <span class="status-badge status-revision">
                                                            En revisión
                                                        </span>
                                                    </c:when>

                                                    <c:when test="${solicitud.estadoCodigo eq 'APROBADO'}">
                                                        <span class="status-badge status-aprobado">
                                                            Aprobada
                                                        </span>
                                                    </c:when>

                                                    <c:when test="${solicitud.estadoCodigo eq 'RECHAZADO'}">
                                                        <span class="status-badge status-rechazado">
                                                            Rechazada
                                                        </span>
                                                    </c:when>

                                                    <c:otherwise>
                                                        <span class="status-badge">
                                                            <c:out value="${solicitud.estadoNombre}"/>
                                                        </span>
                                                    </c:otherwise>

                                                </c:choose>
                                            </td>

                                            <td>
                                                <fmt:formatDate value="${solicitud.fechaSolicitud}"
                                                    pattern="dd/MM/yyyy HH:mm"/>
                                            </td>

                                            <td>
                                                <div class="actions-cell">

                                                    <a class="btn-action btn-edit"
                                                       href="${pageContext.request.contextPath}/solicitud?accion=detalle&id=${solicitud.idSolicitud}">
                                                        Ver detalle
                                                    </a>

                                                    <c:if test="${sessionScope.nivel eq '1'
                                                        and solicitud.estadoCodigo eq 'PENDIENTE'
                                                        and not solicitud.tieneAsignacionActiva}">

                                                        <a class="btn-action btn-assign"
                                                           href="${pageContext.request.contextPath}/solicitud?accion=asignar&id=${solicitud.idSolicitud}">
                                                            Asignar analista
                                                        </a>

                                                    </c:if>

                                                </div>
                                            </td>

                                        </tr>

                                    </c:forEach>

                                </c:when>

                                <c:otherwise>

                                    <tr id="emptyRow">
                                        <td colspan="8">

                                            <div class="empty-state">

                                                <div class="empty-state-icon">+</div>

                                                <strong>No hay solicitudes registradas</strong>

                                                <p>
                                                    Cuando se registren solicitudes,
                                                    aparecerán en este listado.
                                                </p>

                                            </div>

                                        </td>
                                    </tr>

                                </c:otherwise>

                            </c:choose>

                        </tbody>

                    </table>

                    <div class="no-results" id="noResults">
                        No se encontraron solicitudes con los criterios seleccionados.
                    </div>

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

    // BUSCADOR Y FILTROS
    const searchInput = document.getElementById("searchSolicitud");
    const tabs = document.querySelectorAll(".status-tab");
    const rows = document.querySelectorAll(".solicitud-row");
    const noResults = document.getElementById("noResults");

    let filtroActual = "TODOS";

    function actualizarListado() {

        const texto = searchInput.value.toLowerCase().trim();

        let visibles = 0;

        rows.forEach(function(row) {

            const estado = row.dataset.estado;
            const contenido = row.textContent.toLowerCase();

            const coincideTexto = contenido.includes(texto);

            const coincideEstado =
                filtroActual === "TODOS" ||
                estado === filtroActual;

            if (coincideTexto && coincideEstado) {

                row.style.display = "";
                visibles++;

            } else {

                row.style.display = "none";

            }

        });

        noResults.style.display =
            rows.length > 0 && visibles === 0 ? "block" : "none";

    }

    searchInput.addEventListener("input", actualizarListado);

    tabs.forEach(function(tab) {

        tab.addEventListener("click", function() {

            tabs.forEach(function(item) {
                item.classList.remove("active");
            });

            tab.classList.add("active");

            filtroActual = tab.dataset.filter;

            actualizarListado();

        });

    });

    // CONTADORES
    let pendientes = 0;
    let revision = 0;
    let aprobadas = 0;
    let rechazadas = 0;

    rows.forEach(function(row) {

        switch (row.dataset.estado) {

            case "PENDIENTE":
                pendientes++;
                break;

            case "EN_REVISION":
                revision++;
                break;

            case "APROBADO":
                aprobadas++;
                break;

            case "RECHAZADO":
                rechazadas++;
                break;

        }

    });

    document.getElementById("countTodos").textContent = rows.length;
    document.getElementById("countPendiente").textContent = pendientes;
    document.getElementById("countRevision").textContent = revision;
    document.getElementById("countAprobado").textContent = aprobadas;
    document.getElementById("countRechazado").textContent = rechazadas;

</script>

</body>
</html>
