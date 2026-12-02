
package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.entidadFinancieraDao;
import model.entidadFinancieraVo;

public class entidadFinancieraController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    entidadFinancieraDao dao = new entidadFinancieraDao();

    // VALIDAR SESION
    private boolean validarSesion(HttpServletRequest request,
                                  HttpServletResponse response)
            throws IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null
                || sesion.getAttribute("username") == null
                || sesion.getAttribute("idUsuario") == null) {

            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return false;
        }

        return true;
    }

    // OBTENER ROL DEL USUARIO
    private int obtenerRol(HttpServletRequest request) {

        HttpSession sesion = request.getSession(false);

        try {
            return Integer.parseInt(
                String.valueOf(sesion.getAttribute("nivel"))
            );
        } catch (Exception e) {
            return 0;
        }
    }

    // VALIDAR ADMINISTRADOR
    private boolean esAdministrador(HttpServletRequest request) {
        return obtenerRol(request) == 1;
    }

    // OBTENER PARAMETRO LIMPIO
    private String obtenerParametroLimpio(HttpServletRequest request,
                                          String nombre) {

        String valor = request.getParameter(nombre);

        if (valor == null) {
            return null;
        }

        valor = valor.trim();

        return valor.isEmpty() ? null : valor;
    }

    // VALIDAR LONGITUDES
    private boolean validarLongitudes(entidadFinancieraVo entidad) {

        return entidad.getNombre() != null
                && entidad.getNombre().length() <= 150
                && (entidad.getNit() == null
                    || entidad.getNit().length() <= 30)
                && (entidad.getTelefono() == null
                    || entidad.getTelefono().length() <= 30)
                && (entidad.getCorreo() == null
                    || entidad.getCorreo().length() <= 150)
                && (entidad.getSitioWeb() == null
                    || entidad.getSitioWeb().length() <= 200);
    }

    // ==============================
    // METODO GET
    // ==============================
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        if (!validarSesion(request, response)) {
            return;
        }

        int rol = obtenerRol(request);

        if (rol != 1 && rol != 2 && rol != 3) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        String accion = request.getParameter("accion");

        if (accion == null || accion.trim().isEmpty()) {
            accion = "listar";
        }

        switch (accion) {

            // LISTAR ENTIDADES
            case "listar":

                if (rol == 1) {
                    request.setAttribute(
                        "listaEntidades",
                        dao.listarTodas()
                    );
                } else {
                    request.setAttribute(
                        "listaEntidades",
                        dao.listar()
                    );
                }

                request.getRequestDispatcher(
                    "/views/EntidadFinanciera/listEntidad.jsp"
                ).forward(request, response);

                break;

            // MOSTRAR FORMULARIO DE REGISTRO
            case "nuevo":

                if (!esAdministrador(request)) {
                    response.sendError(HttpServletResponse.SC_FORBIDDEN);
                    return;
                }

                request.getRequestDispatcher(
                    "/views/EntidadFinanciera/addEntidad.jsp"
                ).forward(request, response);

                break;

            // MOSTRAR FORMULARIO DE EDICION
            case "editar":

                if (!esAdministrador(request)) {
                    response.sendError(HttpServletResponse.SC_FORBIDDEN);
                    return;
                }

                try {

                    long idEntidad = Long.parseLong(
                        request.getParameter("idEntidad")
                    );

                    entidadFinancieraVo entidad =
                        dao.buscarPorIdAdmin(idEntidad);

                    if (entidad == null) {
                        response.sendRedirect(
                            request.getContextPath()
                            + "/entidadFinanciera?accion=listar&error=general"
                        );
                        return;
                    }

                    request.setAttribute("entidad", entidad);

                    request.getRequestDispatcher(
                        "/views/EntidadFinanciera/editEntidad.jsp"
                    ).forward(request, response);

                } catch (Exception e) {

                    response.sendRedirect(
                        request.getContextPath()
                        + "/entidadFinanciera?accion=listar&error=general"
                    );
                }

                break;

            default:

                response.sendRedirect(
                    request.getContextPath()
                    + "/entidadFinanciera?accion=listar"
                );

                break;
        }
    }

    // ==============================
    // METODO POST
    // ==============================
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        if (!validarSesion(request, response)) {
            return;
        }

        // SOLO EL ADMINISTRADOR PUEDE MODIFICAR
        if (!esAdministrador(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        request.setCharacterEncoding("UTF-8");

        String accion = request.getParameter("accion");

        if (accion == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        switch (accion) {

            // ==============================
            // REGISTRAR ENTIDAD
            // ==============================
            case "registrar":

                entidadFinancieraVo nuevaEntidad =
                    new entidadFinancieraVo();

                nuevaEntidad.setNombre(
                    obtenerParametroLimpio(request, "nombre")
                );

                nuevaEntidad.setNit(
                    obtenerParametroLimpio(request, "nit")
                );

                nuevaEntidad.setTelefono(
                    obtenerParametroLimpio(request, "telefono")
                );

                nuevaEntidad.setCorreo(
                    obtenerParametroLimpio(request, "correo")
                );

                nuevaEntidad.setSitioWeb(
                    obtenerParametroLimpio(request, "sitioWeb")
                );

                nuevaEntidad.setEstado("ACTIVA");

                if (!validarLongitudes(nuevaEntidad)) {

                    response.sendRedirect(
                        request.getContextPath()
                        + "/entidadFinanciera?accion=nuevo&error=longitud"
                    );

                    return;
                }

                if (dao.registrar(nuevaEntidad) > 0) {

                    response.sendRedirect(
                        request.getContextPath()
                        + "/entidadFinanciera?accion=listar&mensaje=registrada"
                    );

                } else {

                    response.sendRedirect(
                        request.getContextPath()
                        + "/entidadFinanciera?accion=nuevo&error=registro"
                    );
                }

                break;

            // ==============================
            // ACTUALIZAR ENTIDAD
            // ==============================
            case "actualizar":

                try {

                    long idEntidad = Long.parseLong(
                        request.getParameter("idEntidad")
                    );

                    entidadFinancieraVo entidad =
                        new entidadFinancieraVo();

                    entidad.setIdEntidad(idEntidad);

                    entidad.setNombre(
                        obtenerParametroLimpio(request, "nombre")
                    );

                    entidad.setNit(
                        obtenerParametroLimpio(request, "nit")
                    );

                    entidad.setTelefono(
                        obtenerParametroLimpio(request, "telefono")
                    );

                    entidad.setCorreo(
                        obtenerParametroLimpio(request, "correo")
                    );

                    entidad.setSitioWeb(
                        obtenerParametroLimpio(request, "sitioWeb")
                    );

                    if (!validarLongitudes(entidad)) {

                        response.sendRedirect(
                            request.getContextPath()
                            + "/entidadFinanciera?accion=editar&idEntidad="
                            + idEntidad + "&error=longitud"
                        );

                        return;
                    }

                    if (dao.actualizar(entidad) > 0) {

                        response.sendRedirect(
                            request.getContextPath()
                            + "/entidadFinanciera?accion=listar&mensaje=actualizada"
                        );

                    } else {

                        response.sendRedirect(
                            request.getContextPath()
                            + "/entidadFinanciera?accion=editar&idEntidad="
                            + idEntidad + "&error=actualizacion"
                        );
                    }

                } catch (Exception e) {

                    response.sendRedirect(
                        request.getContextPath()
                        + "/entidadFinanciera?accion=listar&error=general"
                    );
                }

                break;

            // ==============================
            // CAMBIAR ESTADO
            // ==============================
            case "cambiarEstado":

                try {

                    long idEntidad = Long.parseLong(
                        request.getParameter("idEntidad")
                    );

                    String estado = request.getParameter("estado");

                    if (!"ACTIVA".equals(estado)
                            && !"INACTIVA".equals(estado)) {

                        response.sendError(
                            HttpServletResponse.SC_BAD_REQUEST
                        );

                        return;
                    }

                    if (dao.cambiarEstado(idEntidad, estado) > 0) {

                        response.sendRedirect(
                            request.getContextPath()
                            + "/entidadFinanciera?accion=listar&mensaje=estado"
                        );

                    } else {

                        response.sendRedirect(
                            request.getContextPath()
                            + "/entidadFinanciera?accion=listar&error=general"
                        );
                    }

                } catch (Exception e) {

                    response.sendRedirect(
                        request.getContextPath()
                        + "/entidadFinanciera?accion=listar&error=general"
                    );
                }

                break;

            default:

                response.sendError(HttpServletResponse.SC_BAD_REQUEST);

                break;
        }
    }
}
