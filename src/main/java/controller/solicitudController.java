package controller;

import model.clienteDao;
import model.clienteVo;
import model.productoFinancieroDao;
import model.productoFinancieroVo;
import model.entidadFinancieraDao;
import model.entidadFinancieraVo;
import model.solicitudDao;
import model.solicitudVo;
import model.solicitudDetalleVo;
import model.solicitudListadoVo;
import model.estadoSolicitudDao;
import model.estadoSolicitudVo;
import model.historialSolicitudDao;
import model.usuarioDao;
import model.usuarioVo;
import model.asignacionSolicitudDao;
import model.asignacionSolicitudVo;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

public class solicitudController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // VALIDAR SESION
    private boolean validarSesion(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null
                || sesion.getAttribute("username") == null
                || sesion.getAttribute("idUsuario") == null) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");

            return false;
        }

        return true;
    }

    // OBTENER ROL
    private int obtenerRol(HttpServletRequest request) {

        HttpSession sesion = request.getSession(false);

        try {
            return Integer.parseInt(
                    String.valueOf(sesion.getAttribute("nivel")));

        } catch (Exception e) {
            return 0;
        }
    }

    // CARGAR DATOS DEL FORMULARIO
    private void cargarDatosFormulario(
            HttpServletRequest request) {

        clienteDao clienteDAO = new clienteDao();

        productoFinancieroDao productoDAO =
                new productoFinancieroDao();

        entidadFinancieraDao entidadDAO =
                new entidadFinancieraDao();

        request.setAttribute(
                "listaClientes",
                clienteDAO.listarActivos());

        request.setAttribute(
                "listaProductos",
                productoDAO.listarTodos());

        request.setAttribute(
                "listaEntidades",
                entidadDAO.listar());
    }

    // MOSTRAR FORMULARIO CON ERROR
    private void mostrarFormularioConError(
            HttpServletRequest request,
            HttpServletResponse response,
            String mensaje)
            throws ServletException, IOException {

        cargarDatosFormulario(request);

        request.setAttribute("errorSolicitud", mensaje);

        request.getRequestDispatcher(
                "/views/Solicitud/addSolicitud.jsp")
                .forward(request, response);
    }

    // GENERAR CODIGO DE SOLICITUD
    private String generarCodigoSolicitud() {

        return "EMC-" + Long.toString(
                System.currentTimeMillis(), 36
        ).toUpperCase();
    }

    // CONSULTAR SOLICITUDES
    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        if (!validarSesion(request, response)) {
            return;
        }

        int rol = obtenerRol(request);

        if (rol != 1 && rol != 2 && rol != 3) {

            response.sendError(
                    HttpServletResponse.SC_FORBIDDEN);

            return;
        }

        String accion = request.getParameter("accion");

        if (accion == null || accion.trim().isEmpty()) {
            accion = "listar";
        }

        switch (accion) {

            // FORMULARIO DE NUEVA SOLICITUD
            case "nuevo":

                if (rol != 2) {

                    response.sendError(
                            HttpServletResponse.SC_FORBIDDEN);

                    return;
                }

                cargarDatosFormulario(request);

                request.getRequestDispatcher(
                        "/views/Solicitud/addSolicitud.jsp")
                        .forward(request, response);

                break;

            // LISTAR SOLICITUDES
            case "listar": {

                HttpSession sesion = request.getSession(false);

                long idUsuario = Long.parseLong(
                        String.valueOf(
                                sesion.getAttribute("idUsuario")));

                solicitudDao solicitudDAO = new solicitudDao();

                request.setAttribute(
                        "listaSolicitudes",
                        solicitudDAO.listarPorUsuario(
                                rol, idUsuario));

                request.getRequestDispatcher(
                        "/views/Solicitud/listSolicitud.jsp")
                        .forward(request, response);

                break;
            }

            // FORMULARIO PARA ASIGNAR SOLICITUD
            case "asignar": {

                if (rol != 1) {

                    response.sendError(
                            HttpServletResponse.SC_FORBIDDEN);

                    return;
                }

                try {

                    long idSolicitud = Long.parseLong(
                            request.getParameter("id"));

                    if (idSolicitud <= 0) {

                        response.sendError(
                                HttpServletResponse.SC_NOT_FOUND);

                        return;
                    }

                    solicitudDao solicitudDAO =
                            new solicitudDao();

                    solicitudDetalleVo detalle =
                            solicitudDAO.buscarDetalle(idSolicitud);

                    if (detalle == null) {

                        response.sendError(
                                HttpServletResponse.SC_NOT_FOUND);

                        return;
                    }

                    asignacionSolicitudDao asignacionDAO =
                            new asignacionSolicitudDao();

                    if (asignacionDAO.tieneAsignacionActiva(
                            idSolicitud)) {

                        response.sendRedirect(
                                request.getContextPath()
                                + "/solicitud?accion=listar&error=yaAsignada");

                        return;
                    }

                    usuarioDao usuarioDAO = new usuarioDao();

                    request.setAttribute(
                            "listaAnalistas",
                            usuarioDAO.listarAnalistasActivos());

                    request.setAttribute(
                            "detalleSolicitud",
                            detalle);

                    request.getRequestDispatcher(
                            "/views/Solicitud/asignarSolicitud.jsp")
                            .forward(request, response);

                } catch (NumberFormatException e) {

                    response.sendError(
                            HttpServletResponse.SC_NOT_FOUND);

                } catch (Exception e) {

                    e.printStackTrace();

                    response.sendError(
                            HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                }

                break;
            }

            // CONSULTAR DETALLE DE SOLICITUD
            case "detalle": {

                try {

                    long idSolicitud = Long.parseLong(
                            request.getParameter("id"));

                    if (idSolicitud <= 0) {

                        response.sendError(
                                HttpServletResponse.SC_NOT_FOUND);

                        return;
                    }

                    HttpSession sesion =
                            request.getSession(false);

                    long idUsuario = Long.parseLong(
                            String.valueOf(
                                    sesion.getAttribute("idUsuario")));

                    solicitudDao solicitudDAO =
                            new solicitudDao();

                    List<solicitudListadoVo> solicitudes =
                            solicitudDAO.listarPorUsuario(
                                    rol, idUsuario);

                    boolean tieneAcceso = false;

                    for (solicitudListadoVo item : solicitudes) {

                        if (item.getIdSolicitud() == idSolicitud) {

                            tieneAcceso = true;
                            break;
                        }
                    }

                    if (!tieneAcceso) {

                        response.sendError(
                                HttpServletResponse.SC_NOT_FOUND);

                        return;
                    }

                    solicitudDetalleVo detalle =
                            solicitudDAO.buscarDetalle(idSolicitud);

                    if (detalle == null) {

                        response.sendError(
                                HttpServletResponse.SC_NOT_FOUND);

                        return;
                    }

                    request.setAttribute(
                            "detalleSolicitud", detalle);

                    historialSolicitudDao historialDAO =
                            new historialSolicitudDao();

                    request.setAttribute(
                            "historialSolicitud",
                            historialDAO.listarDetallePorSolicitud(
                                    idSolicitud));

                    if (rol == 3) {

                        estadoSolicitudDao estadoDAO =
                                new estadoSolicitudDao();

                        request.setAttribute(
                                "listaEstados",
                                estadoDAO.listar());
                    }

                    request.getRequestDispatcher(
                            "/views/Solicitud/detalleSolicitud.jsp")
                            .forward(request, response);

                } catch (NumberFormatException e) {

                    response.sendError(
                            HttpServletResponse.SC_NOT_FOUND);
                }

                break;
            }

            default:

                response.sendRedirect(
                        request.getContextPath()
                        + "/solicitud?accion=listar");

                break;
        }
    }

    // PROCESAR ACTUALIZACION DEL ESTADO
    private void actualizarEstado(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            HttpSession sesion = request.getSession(false);

            long idUsuario = Long.parseLong(
                    String.valueOf(
                            sesion.getAttribute("idUsuario")));

            long idSolicitud = Long.parseLong(
                    request.getParameter("idSolicitud"));

            long idEstadoNuevo = Long.parseLong(
                    request.getParameter("idEstado"));

            String comentario =
                    request.getParameter("comentario");

            if (idSolicitud <= 0 || idEstadoNuevo <= 0) {

                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST);

                return;
            }

            if (comentario == null
                    || comentario.trim().isEmpty()) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/solicitud?accion=detalle&id="
                        + idSolicitud + "&error=comentario");

                return;
            }

            comentario = comentario.trim();

            if (comentario.length() > 1000) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/solicitud?accion=detalle&id="
                        + idSolicitud + "&error=comentario");

                return;
            }

            solicitudDao solicitudDAO = new solicitudDao();

            List<solicitudListadoVo> solicitudes =
                    solicitudDAO.listarPorUsuario(
                            3, idUsuario);

            boolean asignada = false;

            for (solicitudListadoVo item : solicitudes) {

                if (item.getIdSolicitud() == idSolicitud) {

                    asignada = true;
                    break;
                }
            }

            if (!asignada) {

                response.sendError(
                        HttpServletResponse.SC_FORBIDDEN);

                return;
            }

            solicitudDetalleVo detalle =
                    solicitudDAO.buscarDetalle(idSolicitud);

            if (detalle == null
                    || "APROBADO".equals(
                            detalle.getEstadoCodigo())
                    || "RECHAZADO".equals(
                            detalle.getEstadoCodigo())) {

                response.sendError(
                        HttpServletResponse.SC_FORBIDDEN);

                return;
            }

            estadoSolicitudDao estadoDAO =
                    new estadoSolicitudDao();

            estadoSolicitudVo estado =
                    estadoDAO.buscarPorId(idEstadoNuevo);

            if (estado == null
                    || (!"EN_REVISION".equals(
                            estado.getCodigo())
                    && !"APROBADO".equals(
                            estado.getCodigo())
                    && !"RECHAZADO".equals(
                            estado.getCodigo()))) {

                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST);

                return;
            }

            boolean actualizado =
                    solicitudDAO.actualizarEstadoConHistorial(
                            idSolicitud,
                            idEstadoNuevo,
                            idUsuario,
                            comentario);

            if (actualizado) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/solicitud?accion=detalle&id="
                        + idSolicitud
                        + "&actualizado=exitoso");

            } else {

                response.sendRedirect(
                        request.getContextPath()
                        + "/solicitud?accion=detalle&id="
                        + idSolicitud
                        + "&error=actualizacion");
            }

        } catch (NumberFormatException e) {

            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST);

        } catch (Exception e) {

            e.printStackTrace();

            response.sendError(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }

    // PROCESAR ASIGNACION DE SOLICITUD
    private void asignarSolicitud(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        try {

            HttpSession sesion = request.getSession(false);

            long idUsuario = Long.parseLong(
                    String.valueOf(
                            sesion.getAttribute("idUsuario")));

            long idSolicitud = Long.parseLong(
                    request.getParameter("idSolicitud"));

            long idAnalista = Long.parseLong(
                    request.getParameter("idAnalista"));

            String observacion =
                    request.getParameter("observacion");

            if (idSolicitud <= 0 || idAnalista <= 0) {

                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST);

                return;
            }

            if (observacion != null
                    && observacion.trim().length() > 500) {

                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST);

                return;
            }

            // VERIFICAR QUE LA SOLICITUD EXISTA
            solicitudDao solicitudDAO = new solicitudDao();

            solicitudDetalleVo detalle =
                    solicitudDAO.buscarDetalle(idSolicitud);

            if (detalle == null) {

                response.sendError(
                        HttpServletResponse.SC_NOT_FOUND);

                return;
            }

            // VERIFICAR QUE EL USUARIO SEA UN ANALISTA ACTIVO
            usuarioDao usuarioDAO = new usuarioDao();

            List<usuarioVo> analistas =
                    usuarioDAO.listarAnalistasActivos();

            boolean analistaValido = false;

            for (usuarioVo analista : analistas) {

                if (analista.getIdUsuario() == idAnalista) {

                    analistaValido = true;
                    break;
                }
            }

            if (!analistaValido) {

                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST);

                return;
            }

            // VERIFICAR QUE NO EXISTA OTRA ASIGNACION ACTIVA
            asignacionSolicitudDao asignacionDAO =
                    new asignacionSolicitudDao();

            if (asignacionDAO.tieneAsignacionActiva(
                    idSolicitud)) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/solicitud?accion=listar&error=yaAsignada");

                return;
            }

            // CONSTRUIR ASIGNACION
            asignacionSolicitudVo asignacion =
                    new asignacionSolicitudVo();

            asignacion.setIdSolicitud(idSolicitud);
            asignacion.setIdAnalista(idAnalista);
            asignacion.setAsignadoPor(idUsuario);

            if (observacion != null
                    && !observacion.trim().isEmpty()) {

                asignacion.setObservacion(observacion.trim());

            } else {

                asignacion.setObservacion(null);
            }

            // REGISTRAR ASIGNACION
            int resultado = asignacionDAO.add(asignacion);

            if (resultado > 0) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/solicitud?accion=listar&asignacion=exitosa");

            } else {

                response.sendRedirect(
                        request.getContextPath()
                        + "/solicitud?accion=listar&error=asignacion");
            }

        } catch (NumberFormatException e) {

            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST);

        } catch (Exception e) {

            e.printStackTrace();

            response.sendError(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }

    // REGISTRAR SOLICITUD, ACTUALIZAR ESTADO O ASIGNAR
    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        if (!validarSesion(request, response)) {
            return;
        }

        int rol = obtenerRol(request);

        String accion = request.getParameter("accion");

        // ACTUALIZAR ESTADO: SOLO ANALISTA
        if ("actualizarEstado".equals(accion)) {

            if (rol != 3) {

                response.sendError(
                        HttpServletResponse.SC_FORBIDDEN);

                return;
            }

            actualizarEstado(request, response);

            return;
        }

        // ASIGNAR SOLICITUD: SOLO ADMINISTRADOR
        if ("asignarSolicitud".equals(accion)) {

            if (rol != 1) {

                response.sendError(
                        HttpServletResponse.SC_FORBIDDEN);

                return;
            }

            asignarSolicitud(request, response);

            return;
        }

        // REGISTRAR SOLICITUD: SOLO ASESOR
        if (!"registrar".equals(accion) || rol != 2) {

            response.sendError(
                    HttpServletResponse.SC_FORBIDDEN);

            return;
        }

        try {

            HttpSession sesion = request.getSession(false);

            long idUsuario = Long.parseLong(
                    String.valueOf(
                            sesion.getAttribute("idUsuario")));

            long idCliente = Long.parseLong(
                    request.getParameter("idCliente"));

            long idEntidad = Long.parseLong(
                    request.getParameter("idEntidad"));

            long idProducto = Long.parseLong(
                    request.getParameter("idProducto"));

            BigDecimal monto = new BigDecimal(
                    request.getParameter("montoSolicitado"));

            int plazo = Integer.parseInt(
                    request.getParameter("plazoMeses"));

            String observacion =
                    request.getParameter("observacionAsesor");

            if (idCliente <= 0
                    || idEntidad <= 0
                    || idProducto <= 0
                    || monto.compareTo(BigDecimal.ZERO) <= 0
                    || plazo <= 0) {

                mostrarFormularioConError(
                        request, response,
                        "Verifica los datos ingresados.");

                return;
            }

            clienteDao clienteDAO = new clienteDao();

            clienteVo cliente =
                    clienteDAO.buscarPorId(idCliente);

            if (cliente == null) {

                mostrarFormularioConError(
                        request, response,
                        "El cliente seleccionado no existe.");

                return;
            }

            entidadFinancieraDao entidadDAO =
                    new entidadFinancieraDao();

            entidadFinancieraVo entidad =
                    entidadDAO.buscarPorId(idEntidad);

            if (entidad == null) {

                mostrarFormularioConError(
                        request, response,
                        "La entidad financiera no existe o está inactiva.");

                return;
            }

            productoFinancieroDao productoDAO =
                    new productoFinancieroDao();

            productoFinancieroVo producto =
                    productoDAO.buscarPorId(idProducto);

            if (producto == null) {

                mostrarFormularioConError(
                        request, response,
                        "El producto financiero no existe o está inactivo.");

                return;
            }

            if (producto.getIdEntidad() != idEntidad) {

                mostrarFormularioConError(
                        request, response,
                        "El producto no corresponde a la entidad seleccionada.");

                return;
            }

            if (producto.getMontoMinimo() != null
                    && monto.compareTo(
                            producto.getMontoMinimo()) < 0) {

                mostrarFormularioConError(
                        request, response,
                        "El monto es inferior al mínimo permitido.");

                return;
            }

            if (producto.getMontoMaximo() != null
                    && monto.compareTo(
                            producto.getMontoMaximo()) > 0) {

                mostrarFormularioConError(
                        request, response,
                        "El monto supera el máximo permitido.");

                return;
            }

            int plazoMinimo =
                    producto.getPlazoMinimoMeses();

            int plazoMaximo =
                    producto.getPlazoMaximoMeses();

            if (plazoMinimo > 0 && plazo < plazoMinimo) {

                mostrarFormularioConError(
                        request, response,
                        "El plazo es inferior al mínimo permitido.");

                return;
            }

            if (plazoMaximo > 0 && plazo > plazoMaximo) {

                mostrarFormularioConError(
                        request, response,
                        "El plazo supera el máximo permitido.");

                return;
            }

            estadoSolicitudDao estadoDAO =
                    new estadoSolicitudDao();

            estadoSolicitudVo estado =
                    estadoDAO.buscarPorCodigo("PENDIENTE");

            if (estado == null) {

                mostrarFormularioConError(
                        request, response,
                        "No se encontró el estado inicial Pendiente.");

                return;
            }

            solicitudVo solicitud = new solicitudVo();

            solicitud.setCodigoSolicitud(
                    generarCodigoSolicitud());

            solicitud.setIdCliente(idCliente);
            solicitud.setIdProducto(idProducto);
            solicitud.setIdAsesor(idUsuario);
            solicitud.setIdEstado(estado.getIdEstado());
            solicitud.setMontoSolicitado(monto);
            solicitud.setPlazoMeses(plazo);
            solicitud.setTasaInteres(null);
            solicitud.setObservacionAsesor(observacion);

            solicitudDao solicitudDAO = new solicitudDao();

            long idRegistrado =
                    solicitudDAO.registrarConHistorial(
                            solicitud, idUsuario);

            if (idRegistrado > 0) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/solicitud?accion=listar&registro=exitoso");

            } else {

                mostrarFormularioConError(
                        request, response,
                        "No fue posible registrar la solicitud. "
                        + "Inténtalo nuevamente.");
            }

        } catch (NumberFormatException e) {

            mostrarFormularioConError(
                    request, response,
                    "Hay datos numéricos inválidos. "
                    + "Verifica el cliente, entidad, producto, monto y plazo.");

        } catch (Exception e) {

            e.printStackTrace();

            mostrarFormularioConError(
                    request, response,
                    "Ocurrió un error al procesar la solicitud.");
        }
    }
}
