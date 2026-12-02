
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
        response.sendError(HttpServletResponse.SC_FORBIDDEN);
        return;
    }

    String usuario = session.getAttribute("username").toString();
    String rol = "Administrador";
%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Editar producto financiero | EMERCRED</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/emercred.admin.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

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

        .user-breadcrumb {
            color: #718096;
            font-size: 12px;
            margin-bottom: 9px;
        }

        .user-page-header h1 {
            color: #142d4e;
            font-size: 25px;
            font-weight: 800;
            margin: 0 0 7px;
        }

        .user-page-header p {
            color: #718096;
            font-size: 13px;
            margin: 0;
        }

        .users-card {
            background: #fff;
            border: 1px solid #e6ebf2;
            border-radius: 13px;
            box-shadow: 0 4px 15px rgba(20, 45, 78, 0.04);
            overflow: hidden;
        }

        .users-card-header {
            display: flex;
            align-items: center;
            gap: 13px;
            padding: 22px 24px;
            border-bottom: 1px solid #edf0f5;
        }

        .users-card-icon {
            width: 43px;
            height: 43px;
            background: #eaf3fb;
            color: #1769aa;
            border-radius: 11px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .users-card-heading h3 {
            color: #183b63;
            font-size: 15px;
            font-weight: 700;
            margin: 0 0 5px;
        }

        .users-card-heading p {
            color: #8793a3;
            font-size: 12px;
            margin: 0;
        }

        .form-content {
            padding: 24px;
        }

        .form-alert {
            padding: 13px 16px;
            border-radius: 8px;
            margin-bottom: 22px;
            font-size: 12px;
        }

        .form-alert-error {
            color: #a33b3b;
            background: #fff0f0;
            border: 1px solid #f5d1d1;
        }

        .form-alert-info {
            color: #245b88;
            background: #eef6fd;
            border: 1px solid #d6e8f7;
        }

        .form-section {
            margin-bottom: 26px;
        }

        .form-section-title {
            color: #183b63;
            font-size: 13px;
            font-weight: 700;
            padding-bottom: 12px;
            margin-bottom: 19px;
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
            color: #42536a;
            font-size: 12px;
            font-weight: 700;
        }

        .form-group label span {
            color: #d34b4b;
        }

        .form-control {
            width: 100%;
            min-height: 43px;
            padding: 10px 13px;
            border: 1px solid #dce3ec;
            border-radius: 7px;
            background: #fff;
            color: #34465c;
            font-family: inherit;
            font-size: 12px;
            outline: none;
            transition: .2s;
        }

        .form-control:focus {
            border-color: #1769aa;
            box-shadow: 0 0 0 3px rgba(23, 105, 170, .09);
        }

        .form-control::placeholder {
            color: #aab4c0;
        }

        .form-control:disabled {
            background: #f3f6f9;
            color: #718096;
            cursor: not-allowed;
        }

        textarea.form-control {
            min-height: 100px;
            resize: vertical;
        }

        .form-help {
            color: #8793a3;
            font-size: 10px;
            line-height: 1.5;
        }

        .form-actions {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            padding-top: 20px;
            border-top: 1px solid #edf0f5;
        }

        .btn-form {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            border: none;
            border-radius: 8px;
            padding: 11px 18px;
            font-family: inherit;
            font-size: 12px;
            font-weight: 700;
            text-decoration: none;
            cursor: pointer;
            transition: .2s;
        }

        .btn-cancel {
            background: #f0f3f7;
            color: #536477;
        }

        .btn-cancel:hover {
            background: #e4e9ef;
        }

        .btn-save {
            background: #1769aa;
            color: #fff;
        }

        .btn-save:hover {
            background: #12558b;
        }

        .admin-footer {
            color: #9aa5b1;
            font-size: 11px;
            text-align: center;
            padding: 25px 0 10px;
        }

        @media(max-width: 700px) {
            .form-grid {
                grid-template-columns: 1fr;
            }

            .form-group.full-width {
                grid-column: auto;
            }

            .form-content {
                padding: 18px;
            }

            .form-actions {
                flex-direction: column-reverse;
            }

            .form-actions .btn-form {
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

    <!-- MENÚ LATERAL -->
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

            <a href="${pageContext.request.contextPath}/administrador?accion=dashboardAdmin" class="nav-link">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                    <rect x="3" y="3" width="7" height="7" rx="1"/>
                    <rect x="14" y="3" width="7" height="7" rx="1"/>
                    <rect x="14" y="14" width="7" height="7" rx="1"/>
                    <rect x="3" y="14" width="7" height="7" rx="1"/>
                </svg>
                <span>Dashboard</span>
            </a>

            <a href="${pageContext.request.contextPath}/usuario?accion=consultarUsuario" class="nav-link">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                    <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                    <circle cx="9" cy="7" r="4"/>
                    <path d="M20 8v6m3-3h-6"/>
                </svg>
                <span>Usuarios</span>
            </a>

            <a href="${pageContext.request.contextPath}/cliente?accion=consultarCliente" class="nav-link">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                    <circle cx="12" cy="8" r="4"/>
                    <path d="M4 21a8 8 0 0 1 16 0"/>
                </svg>
                <span>Clientes</span>
            </a>

            <a href="${pageContext.request.contextPath}/solicitud?accion=listar" class="nav-link">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                    <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                    <path d="M14 2v6h6M8 13h8M8 17h8"/>
                </svg>
                <span>Solicitudes</span>
            </a>

            <a href="${pageContext.request.contextPath}/entidadFinanciera?accion=listar" class="nav-link">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                    <path d="M3 10h18M5 10V20M9 10V20M15 10V20M19 10V20M3 20h18M12 3 3 8h18z"/>
                </svg>
                <span>Entidades financieras</span>
            </a>

            <a href="${pageContext.request.contextPath}/productoFinanciero?accion=listar" class="nav-link active">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                    <rect x="3" y="5" width="18" height="14" rx="2"/>
                    <path d="M3 10h18M7 15h4"/>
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

                <button class="menu-toggle" id="menuToggle" type="button">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <path d="M4 6h16M4 12h16M4 18h16"/>
                    </svg>
                </button>

                <div class="topbar-title">
                    <span class="topbar-eyebrow">GESTIÓN DEL SISTEMA</span>
                    <h2>Editar producto financiero</h2>
                </div>

            </div>

            <div class="topbar-right">

                <span class="topbar-date" id="currentDate"></span>

                <div class="notification-container">

                    <button class="notification-button" id="notificationButton"
                            type="button" aria-expanded="false" aria-label="Notificaciones">

                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                            <path d="M18 8a6 6 0 0 0-12 0c0 7-3 7-3 9h18c0-2-3-2-3-9"/>
                            <path d="M10 21h4"/>
                        </svg>

                    </button>

                    <div class="notification-dropdown" id="notificationDropdown">
                        <div class="notification-heading">Notificaciones</div>
                        <div class="notification-empty">
                            No tienes notificaciones nuevas.
                        </div>
                    </div>

                </div>

                <div class="user-profile">

                    <div class="user-avatar">
                        <%= usuario.substring(0, 1).toUpperCase() %>
                    </div>

                    <div class="user-details">
                        <strong><%= usuario %></strong>
                        <span><%= rol %></span>
                    </div>

                </div>

            </div>

        </header>

        <!-- FORMULARIO -->
        <section class="admin-content">

            <div class="user-page-header">

                <div class="user-breadcrumb">
                    Inicio / Gestión del sistema / Productos financieros / Editar producto
                </div>

                <h1>Editar producto financiero</h1>

                <p>
                    Actualiza la información del producto financiero seleccionado.
                </p>

            </div>

            <section class="users-card">

                <div class="users-card-header">

                    <div class="users-card-icon">

                        <svg width="22" height="22" viewBox="0 0 24 24"
                             fill="none" stroke="currentColor" stroke-width="1.8"
                             stroke-linecap="round" stroke-linejoin="round">

                            <path d="M12 20h9"/>
                            <path d="M16.5 3.5a2.12 2.12 0 0 1 3 3L8 18l-4 1 1-4Z"/>

                        </svg>

                    </div>

                    <div class="users-card-heading">
                        <h3>Información del producto</h3>
                        <p>Modifica los datos que deseas actualizar.</p>
                    </div>

                </div>

                <div class="form-content">

                    <div class="form-alert form-alert-info">
                        Revisa los datos antes de guardar los cambios.
                        El estado del producto se administra desde el listado.
                    </div>

                    <c:if test="${param.error == 'longitud'}">
                        <div class="form-alert form-alert-error">
                            Uno de los campos supera la longitud permitida.
                        </div>
                    </c:if>

                    <c:if test="${param.error == 'entidad'}">
                        <div class="form-alert form-alert-error">
                            Selecciona una entidad financiera válida.
                        </div>
                    </c:if>

                    <c:if test="${param.error == 'datos'}">
                        <div class="form-alert form-alert-error">
                            Verifica los datos ingresados. Algunos valores no son válidos.
                        </div>
                    </c:if>

                    <c:if test="${param.error == 'actualizacion'}">
                        <div class="form-alert form-alert-error">
                            No fue posible actualizar el producto. Inténtalo nuevamente.
                        </div>
                    </c:if>

                    <c:if test="${empty producto}">
                        <div class="form-alert form-alert-error">
                            No se encontró el producto financiero solicitado.
                            Regresa al listado e inténtalo nuevamente.
                        </div>
                    </c:if>

                    <c:if test="${not empty producto}">

                        <form method="post"
                              action="${pageContext.request.contextPath}/productoFinanciero">

                            <input type="hidden" name="accion" value="actualizar">

                            <input type="hidden" name="idProducto"
                                   value="${producto.idProducto}">

                            <!-- DATOS GENERALES -->
                            <div class="form-section">

                                <div class="form-section-title">
                                    Datos generales
                                </div>

                                <div class="form-grid">

                                    <div class="form-group full-width">

                                        <label for="idEntidad">
                                            Entidad financiera <span>*</span>
                                        </label>

                                        <select id="idEntidad"
                                                name="idEntidad"
                                                class="form-control"
                                                required>

                                            <option value="">
                                                Selecciona una entidad financiera
                                            </option>

                                            <c:forEach var="entidad" items="${listaEntidades}">

                                                <option value="${entidad.idEntidad}"
                                                    <c:if test="${producto.idEntidad == entidad.idEntidad}">
                                                        selected
                                                    </c:if>>
                                                    <c:out value="${entidad.nombre}"/>
                                                </option>

                                            </c:forEach>

                                        </select>

                                    </div>

                                    <div class="form-group full-width">

                                        <label for="nombre">
                                            Nombre del producto <span>*</span>
                                        </label>

                                        <input type="text"
                                               id="nombre"
                                               name="nombre"
                                               class="form-control"
                                               value="<c:out value='${producto.nombre}'/>"
                                               maxlength="150"
                                               required>

                                    </div>

                                    <div class="form-group full-width">

                                        <label for="descripcion">
                                            Descripción
                                        </label>

                                        <textarea id="descripcion"
                                                  name="descripcion"
                                                  class="form-control"
                                                  maxlength="500"><c:out value="${producto.descripcion}"/></textarea>

                                        <span class="form-help">
                                            Máximo 500 caracteres.
                                        </span>

                                    </div>

                                </div>

                            </div>

                            <!-- CONDICIONES FINANCIERAS -->
                            <div class="form-section">

                                <div class="form-section-title">
                                    Condiciones financieras
                                </div>

                                <div class="form-grid">

                                    <div class="form-group">

                                        <label for="montoMinimo">
                                            Monto mínimo
                                        </label>

                                        <input type="number"
                                               id="montoMinimo"
                                               name="montoMinimo"
                                               class="form-control"
                                               value="${producto.montoMinimo}"
                                               min="0"
                                               step="0.01">

                                        <span class="form-help">
                                            Valor mínimo del crédito en pesos colombianos.
                                        </span>

                                    </div>

                                    <div class="form-group">

                                        <label for="montoMaximo">
                                            Monto máximo
                                        </label>

                                        <input type="number"
                                               id="montoMaximo"
                                               name="montoMaximo"
                                               class="form-control"
                                               value="${producto.montoMaximo}"
                                               min="0"
                                               step="0.01">

                                        <span class="form-help">
                                            Valor máximo del crédito en pesos colombianos.
                                        </span>

                                    </div>

                                    <div class="form-group">

                                        <label for="plazoMinimoMeses">
                                            Plazo mínimo (meses)
                                        </label>

                                        <input type="number"
                                               id="plazoMinimoMeses"
                                               name="plazoMinimoMeses"
                                               class="form-control"
                                               value="${producto.plazoMinimoMeses > 0 ? producto.plazoMinimoMeses : ''}"
                                               min="0"
                                               step="1">

                                    </div>

                                    <div class="form-group">

                                        <label for="plazoMaximoMeses">
                                            Plazo máximo (meses)
                                        </label>

                                        <input type="number"
                                               id="plazoMaximoMeses"
                                               name="plazoMaximoMeses"
                                               class="form-control"
                                               value="${producto.plazoMaximoMeses > 0 ? producto.plazoMaximoMeses : ''}"
                                               min="0"
                                               step="1">

                                    </div>

                                    <div class="form-group">

                                        <label>Estado actual</label>

                                        <input type="text"
                                               class="form-control"
                                               value="${producto.estado == 'ACTIVO' ? 'Activo' : 'Inactivo'}"
                                               disabled>

                                        <span class="form-help">
                                            Para cambiar el estado utiliza las opciones del listado.
                                        </span>

                                    </div>

                                </div>

                            </div>

                            <div class="form-actions">

                                <a href="${pageContext.request.contextPath}/productoFinanciero?accion=listar"
                                   class="btn-form btn-cancel">
                                    Cancelar
                                </a>

                                <button type="submit" class="btn-form btn-save">
                                    Guardar cambios
                                </button>

                            </div>

                        </form>

                    </c:if>

                </div>

            </section>

            <footer class="admin-footer">
                EMERCRED · Sistema de gestión de créditos
            </footer>

        </section>

    </main>

</div>

<div class="sidebar-overlay" id="sidebarOverlay"></div>

<script>
    // MENÚ LATERAL

    const sidebar = document.getElementById("sidebar");
    const menuToggle = document.getElementById("menuToggle");
    const closeSidebar = document.getElementById("closeSidebar");
    const sidebarOverlay = document.getElementById("sidebarOverlay");

    function abrirMenu() {
        sidebar.classList.add("sidebar-open");
        sidebarOverlay.classList.add("overlay-visible");
    }

    function cerrarMenu() {
        sidebar.classList.remove("sidebar-open");
        sidebarOverlay.classList.remove("overlay-visible");
    }

    if (menuToggle) {
        menuToggle.addEventListener("click", abrirMenu);
    }

    if (closeSidebar) {
        closeSidebar.addEventListener("click", cerrarMenu);
    }

    if (sidebarOverlay) {
        sidebarOverlay.addEventListener("click", cerrarMenu);
    }

    // NOTIFICACIONES

    const notificationButton = document.getElementById("notificationButton");
    const notificationDropdown = document.getElementById("notificationDropdown");

    if (notificationButton && notificationDropdown) {

        notificationButton.addEventListener("click", function() {

            notificationDropdown.classList.toggle("show");

            const abierto = notificationDropdown.classList.contains("show");

            notificationButton.setAttribute("aria-expanded", abierto);

        });

        document.addEventListener("click", function(event) {

            if (!event.target.closest(".notification-container")) {

                notificationDropdown.classList.remove("show");

                notificationButton.setAttribute("aria-expanded", "false");

            }

        });

    }

    // FECHA ACTUAL

    const fecha = document.getElementById("currentDate");

    if (fecha) {

        fecha.textContent = new Date().toLocaleDateString("es-CO", {
            weekday: "long",
            day: "2-digit",
            month: "long",
            year: "numeric"
        });

    }
</script>

</body>
</html>
