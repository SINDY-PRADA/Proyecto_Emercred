
package controller;

import java.io.IOException;
import java.math.BigDecimal;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.productoFinancieroDao;
import model.productoFinancieroVo;
import model.entidadFinancieraDao;
import model.entidadFinancieraVo;

public class productoFinancieroController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    productoFinancieroDao dao = new productoFinancieroDao();
    entidadFinancieraDao entidadDao = new entidadFinancieraDao();

    // VALIDAR SESION
    private boolean validarSesion(HttpServletRequest request,
                                  HttpServletResponse response)
            throws IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null
                || sesion.getAttribute("username") == null
                || sesion.getAttribute("idUsuario") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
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

    // CONVERTIR MONTO
    private BigDecimal obtenerMonto(HttpServletRequest request,
                                    String nombre) {

        String valor = obtenerParametroLimpio(request, nombre);

        if (valor == null) {
            return null;
        }

        return new BigDecimal(valor);
    }

    // CONVERTIR PLAZO
    private int obtenerPlazo(HttpServletRequest request,
                             String nombre) {

        String valor = obtenerParametroLimpio(request, nombre);

        if (valor == null) {
            return 0;
        }

        return Integer.parseInt(valor);
    }

    // VALIDAR DATOS DEL PRODUCTO
    private boolean validarProducto(productoFinancieroVo producto) {

        if (producto.getIdEntidad() <= 0
                || producto.getNombre() == null
                || producto.getNombre().length() > 150
                || (producto.getDescripcion() != null
                    && producto.getDescripcion().length() > 500)) {

            return false;
        }

        BigDecimal minimo = producto.getMontoMinimo();
        BigDecimal maximo = producto.getMontoMaximo();

        if (minimo != null && minimo.compareTo(BigDecimal.ZERO) < 0) {
            return false;
        }

        if (maximo != null && maximo.compareTo(BigDecimal.ZERO) < 0) {
            return false;
        }

        if (minimo != null && maximo != null
                && minimo.compareTo(maximo) > 0) {
            return false;
        }

        int plazoMinimo = producto.getPlazoMinimoMeses();
        int plazoMaximo = producto.getPlazoMaximoMeses();

        if (plazoMinimo < 0 || plazoMaximo < 0) {
            return false;
        }

        if (plazoMinimo > 0 && plazoMaximo > 0
                && plazoMinimo > plazoMaximo) {
            return false;
        }

        return true;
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

            // LISTAR PRODUCTOS
            case "listar":

                if (rol == 1) {
                    request.setAttribute(
                        "listaProductos",
                        dao.listarTodos()
                    );
                } else {
                    request.setAttribute(
                        "listaProductos",
                        dao.listar()
                    );
                }

                request.setAttribute(
                    "listaEntidades",
                    entidadDao.listarTodas()
                );

                request.getRequestDispatcher(
                    "/views/ProductoFinanciero/listProducto.jsp"
                ).forward(request, response);

                break;

            // MOSTRAR FORMULARIO DE REGISTRO
            case "nuevo":

                if (!esAdministrador(request)) {
                    response.sendError(HttpServletResponse.SC_FORBIDDEN);
                    return;
                }

                request.setAttribute(
                    "listaEntidades",
                    entidadDao.listar()
                );

                request.getRequestDispatcher(
                    "/views/ProductoFinanciero/addProducto.jsp"
                ).forward(request, response);

                break;

            // MOSTRAR FORMULARIO DE EDICION
            case "editar":

                if (!esAdministrador(request)) {
                    response.sendError(HttpServletResponse.SC_FORBIDDEN);
                    return;
                }

                try {

                    long idProducto = Long.parseLong(
                        request.getParameter("idProducto")
                    );

                    productoFinancieroVo producto =
                        dao.buscarPorIdAdmin(idProducto);

                    if (producto == null) {
                        response.sendRedirect(
                            request.getContextPath()
                            + "/productoFinanciero?accion=listar&error=general"
                        );
                        return;
                    }

                    request.setAttribute("producto", producto);

                    request.setAttribute(
                        "listaEntidades",
                        entidadDao.listarTodas()
                    );

                    request.getRequestDispatcher(
                        "/views/ProductoFinanciero/editProducto.jsp"
                    ).forward(request, response);

                } catch (Exception e) {

                    response.sendRedirect(
                        request.getContextPath()
                        + "/productoFinanciero?accion=listar&error=general"
                    );
                }

                break;

            default:

                response.sendRedirect(
                    request.getContextPath()
                    + "/productoFinanciero?accion=listar"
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
            // REGISTRAR PRODUCTO
            // ==============================
            case "registrar":

                try {

                    productoFinancieroVo nuevoProducto =
                        new productoFinancieroVo();

                    nuevoProducto.setIdEntidad(
                        Long.parseLong(
                            obtenerParametroLimpio(request, "idEntidad")
                        )
                    );

                    nuevoProducto.setNombre(
                        obtenerParametroLimpio(request, "nombre")
                    );

                    nuevoProducto.setDescripcion(
                        obtenerParametroLimpio(request, "descripcion")
                    );

                    nuevoProducto.setMontoMinimo(
                        obtenerMonto(request, "montoMinimo")
                    );

                    nuevoProducto.setMontoMaximo(
                        obtenerMonto(request, "montoMaximo")
                    );

                    nuevoProducto.setPlazoMinimoMeses(
                        obtenerPlazo(request, "plazoMinimoMeses")
                    );

                    nuevoProducto.setPlazoMaximoMeses(
                        obtenerPlazo(request, "plazoMaximoMeses")
                    );

                    nuevoProducto.setEstado("ACTIVO");

                    // VALIDAR QUE LA ENTIDAD EXISTA Y ESTE ACTIVA
                    entidadFinancieraVo entidad =
                        entidadDao.buscarPorId(nuevoProducto.getIdEntidad());

                    if (entidad == null) {
                        response.sendRedirect(
                            request.getContextPath()
                            + "/productoFinanciero?accion=nuevo&error=entidad"
                        );
                        return;
                    }

                    if (!validarProducto(nuevoProducto)) {
                        response.sendRedirect(
                            request.getContextPath()
                            + "/productoFinanciero?accion=nuevo&error=datos"
                        );
                        return;
                    }

                    if (dao.registrar(nuevoProducto) > 0) {

                        response.sendRedirect(
                            request.getContextPath()
                            + "/productoFinanciero?accion=listar&mensaje=registrado"
                        );

                    } else {

                        response.sendRedirect(
                            request.getContextPath()
                            + "/productoFinanciero?accion=nuevo&error=registro"
                        );
                    }

                } catch (Exception e) {

                    response.sendRedirect(
                        request.getContextPath()
                        + "/productoFinanciero?accion=nuevo&error=datos"
                    );
                }

                break;

            // ==============================
            // ACTUALIZAR PRODUCTO
            // ==============================
            case "actualizar":

                try {

                    long idProducto = Long.parseLong(
                        request.getParameter("idProducto")
                    );

                    productoFinancieroVo producto =
                        new productoFinancieroVo();

                    producto.setIdProducto(idProducto);

                    producto.setIdEntidad(
                        Long.parseLong(
                            obtenerParametroLimpio(request, "idEntidad")
                        )
                    );

                    producto.setNombre(
                        obtenerParametroLimpio(request, "nombre")
                    );

                    producto.setDescripcion(
                        obtenerParametroLimpio(request, "descripcion")
                    );

                    producto.setMontoMinimo(
                        obtenerMonto(request, "montoMinimo")
                    );

                    producto.setMontoMaximo(
                        obtenerMonto(request, "montoMaximo")
                    );

                    producto.setPlazoMinimoMeses(
                        obtenerPlazo(request, "plazoMinimoMeses")
                    );

                    producto.setPlazoMaximoMeses(
                        obtenerPlazo(request, "plazoMaximoMeses")
                    );

                    // VALIDAR QUE LA ENTIDAD EXISTA
                    entidadFinancieraVo entidad =
                        entidadDao.buscarPorIdAdmin(producto.getIdEntidad());

                    if (entidad == null) {
                        response.sendRedirect(
                            request.getContextPath()
                            + "/productoFinanciero?accion=editar&idProducto="
                            + idProducto + "&error=entidad"
                        );
                        return;
                    }

                    if (!validarProducto(producto)) {
                        response.sendRedirect(
                            request.getContextPath()
                            + "/productoFinanciero?accion=editar&idProducto="
                            + idProducto + "&error=datos"
                        );
                        return;
                    }

                    if (dao.actualizar(producto) > 0) {

                        response.sendRedirect(
                            request.getContextPath()
                            + "/productoFinanciero?accion=listar&mensaje=actualizado"
                        );

                    } else {

                        response.sendRedirect(
                            request.getContextPath()
                            + "/productoFinanciero?accion=editar&idProducto="
                            + idProducto + "&error=actualizacion"
                        );
                    }

                } catch (Exception e) {

                    response.sendRedirect(
                        request.getContextPath()
                        + "/productoFinanciero?accion=listar&error=general"
                    );
                }

                break;

            // ==============================
            // CAMBIAR ESTADO
            // ==============================
            case "cambiarEstado":

                try {

                    long idProducto = Long.parseLong(
                        request.getParameter("idProducto")
                    );

                    String estado = request.getParameter("estado");

                    if (!"ACTIVO".equals(estado)
                            && !"INACTIVO".equals(estado)) {

                        response.sendError(
                            HttpServletResponse.SC_BAD_REQUEST
                        );

                        return;
                    }

                    if (dao.cambiarEstado(idProducto, estado) > 0) {

                        response.sendRedirect(
                            request.getContextPath()
                            + "/productoFinanciero?accion=listar&mensaje=estado"
                        );

                    } else {

                        response.sendRedirect(
                            request.getContextPath()
                            + "/productoFinanciero?accion=listar&error=general"
                        );
                    }

                } catch (Exception e) {

                    response.sendRedirect(
                        request.getContextPath()
                        + "/productoFinanciero?accion=listar&error=general"
                    );
                }

                break;

            default:

                response.sendError(HttpServletResponse.SC_BAD_REQUEST);

                break;
        }
    }
}
