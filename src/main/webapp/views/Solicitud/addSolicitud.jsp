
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

    <title>Nueva solicitud | EMERCRED</title>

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
            align-items: center;
            gap: 13px;
            margin-bottom: 25px;
            padding-bottom: 20px;
            border-bottom: 1px solid #edf0f5;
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

        .form-section {
            margin-bottom: 28px;
        }

        .form-section-title {
            color: #183b63;
            font-size: 14px;
            font-weight: 700;
            margin: 0 0 18px;
            padding-bottom: 10px;
            border-bottom: 1px solid #edf0f5;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 20px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .form-group.full-width {
            grid-column: 1 / -1;
        }

        .form-group label {
            color: #46566b;
            font-size: 12px;
            font-weight: 700;
        }

        .form-group label .required {
            color: #d64545;
        }

        .form-control {
            width: 100%;
            height: 43px;
            box-sizing: border-box;
            border: 1px solid #dce3ec;
            border-radius: 8px;
            padding: 0 13px;
            background: #fff;
            color: #46566b;
            font-family: inherit;
            font-size: 12px;
            outline: none;
            transition: .2s;
        }

        .form-control:focus {
            border-color: #1769aa;
            box-shadow: 0 0 0 3px rgba(23, 105, 170, .10);
        }

        .form-control:disabled,
        .form-control[readonly] {
            background: #f4f7fb;
            color: #718096;
            cursor: not-allowed;
        }

        textarea.form-control {
            height: auto;
            min-height: 105px;
            padding: 12px 13px;
            resize: vertical;
        }

        .form-help {
            color: #8290a3;
            font-size: 11px;
            line-height: 1.5;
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

        .btn-cancel {
            border: 1px solid #dce3ec;
            background: #fff;
            color: #64748b;
        }

        .btn-cancel:hover {
            background: #f4f7fb;
            color: #46566b;
        }

        .btn-save {
            border: 1px solid #1769aa;
            background: #1769aa;
            color: #fff;
        }

        .btn-save:hover {
            background: #12568e;
        }

        .btn-form svg {
            width: 16px;
            height: 16px;
            fill: none;
            stroke: currentColor;
            stroke-width: 2;
            stroke-linecap: round;
            stroke-linejoin: round;
        }

        .form-alert {
            background: #eaf3fc;
            border: 1px solid #c9def3;
            color: #315d86;
            padding: 13px 15px;
            border-radius: 8px;
            font-size: 11px;
            line-height: 1.6;
            margin-bottom: 22px;
        }

        .form-alert strong {
            display: block;
            margin-bottom: 3px;
        }

        /* MENSAJE DE ERROR */
        .form-alert-error {
            background: #fff1f1;
            border: 1px solid #f2caca;
            color: #a83232;
            padding: 13px 15px;
            border-radius: 8px;
            font-size: 12px;
            line-height: 1.6;
            margin-bottom: 22px;
        }

        .form-alert-error strong {
            display: block;
            margin-bottom: 3px;
        }

        .admin-footer {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 10px;
        }

        @media(max-width: 700px) {

            .users-card {
                padding: 18px;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .form-group.full-width {
                grid-column: auto;
            }

            .form-actions {
                flex-direction: column-reverse;
            }

            .btn-form {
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
                    <%= rol %> / Solicitudes /
                    <span>Nueva solicitud</span>
                </div>

                <h1>Registrar solicitud de crédito</h1>

                <p>
                    Registra una nueva solicitud de crédito para un cliente
                    de EMERCRED.
                </p>

            </div>

            <!-- FORMULARIO -->
            <section class="users-card">

                <div class="users-card-header">

                    <div class="users-card-icon">
                        <svg viewBox="0 0 24 24">
                            <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                            <path d="M14 2v6h6"/>
                            <path d="M8 13h8M8 17h5"/>
                        </svg>
                    </div>

                    <div class="users-card-heading">
                        <h3>Información de la solicitud</h3>
                        <p>Completa los datos del cliente y del crédito solicitado.</p>
                    </div>

                </div>

                <div class="form-alert">
                    <strong>Información importante</strong>
                    Verifica que los datos del cliente y las condiciones del
                    crédito sean correctos antes de registrar la solicitud.
                </div>

                <!-- MENSAJE DE ERROR -->
                <c:if test="${not empty errorSolicitud}">
                    <div class="form-alert-error">
                        <strong>No se pudo registrar la solicitud</strong>
                        <c:out value="${errorSolicitud}"/>
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/solicitud"
                      method="post"
                      id="formSolicitud">

                    <input type="hidden" name="accion" value="registrar">

                    <!-- INFORMACIÓN DEL CLIENTE -->
                    <div class="form-section">

                        <h3 class="form-section-title">
                            1. Información del cliente
                        </h3>

                        <div class="form-grid">

                            <div class="form-group full-width">

                                <label for="idCliente">
                                    Seleccionar cliente
                                    <span class="required">*</span>
                                </label>

                                <select name="idCliente"
                                        id="idCliente"
                                        class="form-control"
                                        required>

                                    <option value="">Seleccione un cliente</option>

                                    <c:forEach var="cliente" items="${listaClientes}">
                                        <option value="${cliente.idCliente}"
                                                data-nombres="${cliente.nombres}"
                                                data-apellidos="${cliente.apellidos}"
                                                data-tipo="${cliente.tipoDocumento}"
                                                data-documento="${cliente.numeroDocumento}">

                                            <c:out value="${cliente.nombres}"/>
                                            <c:out value="${cliente.apellidos}"/>
                                            -
                                            <c:out value="${cliente.tipoDocumento}"/>
                                            <c:out value="${cliente.numeroDocumento}"/>

                                        </option>
                                    </c:forEach>

                                </select>

                                <span class="form-help">
                                    Selecciona un cliente previamente registrado en EMERCRED.
                                </span>

                            </div>

                            <div class="form-group">

                                <label for="nombreCliente">Nombre completo</label>

                                <input type="text"
                                       id="nombreCliente"
                                       class="form-control"
                                       placeholder="Nombre del cliente"
                                       readonly>

                            </div>

                            <div class="form-group">

                                <label for="documentoCliente">Documento</label>

                                <input type="text"
                                       id="documentoCliente"
                                       class="form-control"
                                       placeholder="Documento del cliente"
                                       readonly>

                            </div>

                        </div>

                    </div>

                    <!-- INFORMACIÓN DEL CRÉDITO -->
                    <div class="form-section">

                        <h3 class="form-section-title">
                            2. Información del crédito
                        </h3>

                        <div class="form-grid">

                            <div class="form-group">

                                <label for="idEntidad">
                                    Entidad financiera
                                    <span class="required">*</span>
                                </label>

                                <select name="idEntidad"
                                        id="idEntidad"
                                        class="form-control"
                                        required>

                                    <option value="">Seleccione una entidad</option>

                                    <c:forEach var="entidad" items="${listaEntidades}">
                                        <option value="${entidad.idEntidad}">
                                            <c:out value="${entidad.nombre}"/>
                                        </option>
                                    </c:forEach>

                                </select>

                            </div>

                            <div class="form-group">

                                <label for="idProducto">
                                    Producto financiero
                                    <span class="required">*</span>
                                </label>

                                <select name="idProducto"
                                        id="idProducto"
                                        class="form-control"
                                        required
                                        disabled>

                                    <option value="">Primero seleccione una entidad</option>

                                    <c:forEach var="producto" items="${listaProductos}">
                                        <option value="${producto.idProducto}"
                                                data-entidad="${producto.idEntidad}"
                                                data-minimo="${producto.montoMinimo}"
                                                data-maximo="${producto.montoMaximo}"
                                                data-plazo-min="${producto.plazoMinimoMeses}"
                                                data-plazo-max="${producto.plazoMaximoMeses}">

                                            <c:out value="${producto.nombre}"/>

                                        </option>
                                    </c:forEach>

                                </select>

                            </div>

                            <div class="form-group">

                                <label for="montoSolicitado">
                                    Monto solicitado (COP)
                                    <span class="required">*</span>
                                </label>

                                <input type="number"
                                       name="montoSolicitado"
                                       id="montoSolicitado"
                                       class="form-control"
                                       placeholder="Ejemplo: 5000000"
                                       min="1"
                                       step="0.01"
                                       required>

                                <span class="form-help" id="ayudaMonto">
                                    Ingresa el monto que solicita el cliente.
                                </span>

                            </div>

                            <div class="form-group">

                                <label for="plazoMeses">
                                    Plazo deseado (meses)
                                    <span class="required">*</span>
                                </label>

                                <input type="number"
                                       name="plazoMeses"
                                       id="plazoMeses"
                                       class="form-control"
                                       placeholder="Ejemplo: 24"
                                       min="1"
                                       step="1"
                                       required>

                                <span class="form-help" id="ayudaPlazo">
                                    Indica el plazo deseado para el crédito.
                                </span>

                            </div>

                            <div class="form-group full-width">

                                <label for="observacionAsesor">
                                    Observaciones del asesor
                                </label>

                                <textarea name="observacionAsesor"
                                          id="observacionAsesor"
                                          class="form-control"
                                          maxlength="1000"
                                          placeholder="Escribe información adicional sobre la solicitud (opcional)"></textarea>

                                <span class="form-help">
                                    Puedes agregar información relevante para el seguimiento de la solicitud.
                                </span>

                            </div>

                        </div>

                    </div>

                    <!-- BOTONES -->
                    <div class="form-actions">

                        <a href="${pageContext.request.contextPath}/solicitud?accion=listar"
                           class="btn-form btn-cancel">
                            Cancelar
                        </a>

                        <button type="submit" class="btn-form btn-save">

                            <svg viewBox="0 0 24 24">
                                <path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z"/>
                                <path d="M17 21v-8H7v8M7 3v5h8"/>
                            </svg>

                            Registrar solicitud

                        </button>

                    </div>

                </form>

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

    // DATOS DEL CLIENTE
    const selectCliente = document.getElementById("idCliente");

    selectCliente.addEventListener("change", function() {

        const opcion = this.options[this.selectedIndex];

        if (!this.value) {
            document.getElementById("nombreCliente").value = "";
            document.getElementById("documentoCliente").value = "";
            return;
        }

        const nombre =
            opcion.dataset.nombres + " " + opcion.dataset.apellidos;

        const documento =
            opcion.dataset.tipo + " " + opcion.dataset.documento;

        document.getElementById("nombreCliente").value = nombre;
        document.getElementById("documentoCliente").value = documento;

    });

    // FILTRAR PRODUCTOS SEGÚN LA ENTIDAD
    const selectEntidad = document.getElementById("idEntidad");
    const selectProducto = document.getElementById("idProducto");

    const productos = Array.from(
        selectProducto.querySelectorAll("option[data-entidad]")
    );

    function filtrarProductos() {

        const entidadSeleccionada = selectEntidad.value;

        selectProducto.innerHTML = "";

        const opcionInicial = document.createElement("option");

        opcionInicial.value = "";

        opcionInicial.textContent = entidadSeleccionada
            ? "Seleccione un producto"
            : "Primero seleccione una entidad";

        selectProducto.appendChild(opcionInicial);

        let cantidad = 0;

        productos.forEach(function(producto) {

            if (producto.dataset.entidad === entidadSeleccionada) {

                selectProducto.appendChild(producto.cloneNode(true));
                cantidad++;

            }

        });

        selectProducto.disabled =
            !entidadSeleccionada || cantidad === 0;

        if (entidadSeleccionada && cantidad === 0) {
            opcionInicial.textContent = "No hay productos disponibles";
        }

        limpiarRestricciones();

    }

    selectEntidad.addEventListener("change", filtrarProductos);

    // RESTRICCIONES DEL PRODUCTO
    const montoInput = document.getElementById("montoSolicitado");
    const plazoInput = document.getElementById("plazoMeses");

    const ayudaMonto = document.getElementById("ayudaMonto");
    const ayudaPlazo = document.getElementById("ayudaPlazo");

    function limpiarRestricciones() {

        montoInput.removeAttribute("min");
        montoInput.removeAttribute("max");

        plazoInput.removeAttribute("min");
        plazoInput.removeAttribute("max");

        montoInput.value = "";
        plazoInput.value = "";

        ayudaMonto.textContent =
            "Ingresa el monto que solicita el cliente.";

        ayudaPlazo.textContent =
            "Indica el plazo deseado para el crédito.";

    }

    selectProducto.addEventListener("change", function() {

        limpiarRestricciones();

        if (!this.value) {
            return;
        }

        const opcion = this.options[this.selectedIndex];

        const minimo = Number(opcion.dataset.minimo);
        const maximo = Number(opcion.dataset.maximo);

        const plazoMinimo = Number(opcion.dataset.plazoMin);
        const plazoMaximo = Number(opcion.dataset.plazoMax);

        if (minimo > 0) {
            montoInput.min = minimo;
        }

        if (maximo > 0) {
            montoInput.max = maximo;
        }

        if (minimo > 0 && maximo > 0) {
            ayudaMonto.textContent =
                "Monto permitido: $" +
                minimo.toLocaleString("es-CO") +
                " a $" +
                maximo.toLocaleString("es-CO") +
                " COP.";
        } else if (minimo > 0) {
            ayudaMonto.textContent =
                "Monto mínimo: $" +
                minimo.toLocaleString("es-CO") +
                " COP.";
        } else if (maximo > 0) {
            ayudaMonto.textContent =
                "Monto máximo: $" +
                maximo.toLocaleString("es-CO") +
                " COP.";
        }

        if (plazoMinimo > 0) {
            plazoInput.min = plazoMinimo;
        }

        if (plazoMaximo > 0) {
            plazoInput.max = plazoMaximo;
        }

        if (plazoMinimo > 0 && plazoMaximo > 0) {
            ayudaPlazo.textContent =
                "Plazo permitido: " +
                plazoMinimo + " a " +
                plazoMaximo + " meses.";
        } else if (plazoMinimo > 0) {
            ayudaPlazo.textContent =
                "Plazo mínimo: " + plazoMinimo + " meses.";
        } else if (plazoMaximo > 0) {
            ayudaPlazo.textContent =
                "Plazo máximo: " + plazoMaximo + " meses.";
        }

    });

    // VALIDACIÓN DEL FORMULARIO
    document.getElementById("formSolicitud").addEventListener(
        "submit",
        function(event) {

            if (!selectCliente.value) {
                event.preventDefault();
                alert("Debes seleccionar un cliente.");
                selectCliente.focus();
                return;
            }

            if (!selectEntidad.value) {
                event.preventDefault();
                alert("Debes seleccionar una entidad financiera.");
                selectEntidad.focus();
                return;
            }

            if (!selectProducto.value) {
                event.preventDefault();
                alert("Debes seleccionar un producto financiero.");
                selectProducto.focus();
                return;
            }

            if (Number(montoInput.value) <= 0) {
                event.preventDefault();
                alert("El monto solicitado debe ser mayor que cero.");
                montoInput.focus();
                return;
            }

            if (Number(plazoInput.value) <= 0) {
                event.preventDefault();
                alert("El plazo debe ser mayor que cero.");
                plazoInput.focus();
                return;
            }

        }
    );

</script>

</body>
</html>
