
package controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.clienteDao;
import model.clienteVo;
import model.ciudadVo;

public class clienteController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    clienteDao rd = new clienteDao();

    // VALIDAR SESIÓN
    private boolean validarSesion(HttpServletRequest req,
                                  HttpServletResponse resp)
            throws IOException {

        HttpSession sesion = req.getSession(false);

        if (sesion == null || sesion.getAttribute("username") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return false;
        }

        return true;
    }

    // VALIDAR PERMISO DE CONSULTA
    private boolean puedeConsultar(HttpServletRequest req) {

        HttpSession sesion = req.getSession(false);

        if (sesion == null) {
            return false;
        }

        String nivel = String.valueOf(sesion.getAttribute("nivel"));

        return "1".equals(nivel)
                || "2".equals(nivel)
                || "3".equals(nivel);
    }

    // VALIDAR PERMISO DE GESTIÓN
    private boolean puedeGestionar(HttpServletRequest req) {

        HttpSession sesion = req.getSession(false);

        if (sesion == null) {
            return false;
        }

        String nivel = String.valueOf(sesion.getAttribute("nivel"));

        return "1".equals(nivel) || "2".equals(nivel);
    }

    // VALIDAR ESTADO
    private boolean estadoValido(String estado) {

        return "ACTIVO".equals(estado)
                || "INACTIVO".equals(estado);
    }

    // CARGAR CIUDADES PARA LOS FORMULARIOS
    private void cargarCiudades(HttpServletRequest req) {

        List<ciudadVo> ciudades = rd.listarCiudades();

        req.setAttribute("ciudades", ciudades);
    }

    // MÉTODO GET
    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        if (!validarSesion(req, resp)) {
            return;
        }

        if (!puedeConsultar(req)) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String accion = req.getParameter("accion");

        if (accion == null || accion.isEmpty()) {
            accion = "consultarCliente";
        }

        switch (accion) {

            case "consultarCliente":
                listar(req, resp);
                break;

            case "añadirCliente":
                if (puedeGestionar(req)) {
                    formulario(req, resp);
                } else {
                    resp.sendRedirect(req.getContextPath()
                            + "/cliente?accion=consultarCliente");
                }
                break;

            case "editarCliente":
                if (puedeGestionar(req)) {
                    editar(req, resp);
                } else {
                    resp.sendRedirect(req.getContextPath()
                            + "/cliente?accion=consultarCliente");
                }
                break;

            default:
                listar(req, resp);
                break;
        }
    }

    // MÉTODO POST
    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        if (!validarSesion(req, resp)) {
            return;
        }

        if (!puedeGestionar(req)) {
            resp.sendRedirect(req.getContextPath()
                    + "/cliente?accion=consultarCliente");
            return;
        }

        String accion = req.getParameter("accion");

        if (accion == null) {
            resp.sendRedirect(req.getContextPath()
                    + "/cliente?accion=consultarCliente");
            return;
        }

        switch (accion) {

            case "add":
                add(req, resp);
                break;

            case "actualizar":
                actualizar(req, resp);
                break;

            case "estado":
                cambiarEstado(req, resp);
                break;

            case "eliminar":
                eliminar(req, resp);
                break;

            default:
                resp.sendRedirect(req.getContextPath()
                        + "/cliente?accion=consultarCliente");
                break;
        }
    }

    // MOSTRAR FORMULARIO DE REGISTRO
    private void formulario(HttpServletRequest req,
                            HttpServletResponse resp)
            throws ServletException, IOException {

        cargarCiudades(req);

        req.getRequestDispatcher("/views/Cliente/addCliente.jsp")
                .forward(req, resp);
    }

    // REGISTRAR CLIENTE
    private void add(HttpServletRequest req,
                     HttpServletResponse resp)
            throws ServletException, IOException {

        clienteVo cliente = new clienteVo();

        String tipoDocumento = req.getParameter("tipoDocumento");
        String numeroDocumento = req.getParameter("numeroDocumento");
        String nombres = req.getParameter("nombres");
        String apellidos = req.getParameter("apellidos");
        String correo = req.getParameter("correo");
        String telefono = req.getParameter("telefono");
        String direccion = req.getParameter("direccion");
        String idCiudadTexto = req.getParameter("idCiudad");

        if (vacio(tipoDocumento) || vacio(numeroDocumento)
                || vacio(nombres) || vacio(apellidos)) {

            req.setAttribute("error",
                    "Por favor completa los campos obligatorios.");

            formulario(req, resp);
            return;
        }

        try {

            int idCiudad = Integer.parseInt(idCiudadTexto);

            if (idCiudad <= 0) {
                throw new NumberFormatException();
            }

            cliente.setIdCiudad(idCiudad);

        } catch (NumberFormatException e) {

            req.setAttribute("error",
                    "Por favor selecciona una ciudad válida.");

            formulario(req, resp);
            return;
        }

        cliente.setTipoDocumento(tipoDocumento.trim());
        cliente.setNumeroDocumento(numeroDocumento.trim());
        cliente.setNombres(nombres.trim());
        cliente.setApellidos(apellidos.trim());
        cliente.setCorreo(correo == null ? null : correo.trim());
        cliente.setTelefono(telefono == null ? null : telefono.trim());
        cliente.setDireccion(direccion == null ? null : direccion.trim());

        HttpSession sesion = req.getSession(false);

        Object idUsuarioSesion = sesion.getAttribute("idUsuario");

        if (idUsuarioSesion instanceof Number) {
            cliente.setRegistradoPor(
                    ((Number) idUsuarioSesion).longValue());
        } else {
            req.setAttribute("error",
                    "No se pudo identificar el usuario que registra el cliente.");
            formulario(req, resp);
            return;
        }

        int resultado = rd.add(cliente);

        if (resultado > 0) {

            resp.sendRedirect(req.getContextPath()
                    + "/cliente?accion=consultarCliente&mensaje=registrado");

        } else {

            req.setAttribute("error",
                    "No fue posible registrar el cliente. "
                    + "Verifica que el documento no esté registrado.");

            formulario(req, resp);
        }
    }

    // LISTAR CLIENTES
    private void listar(HttpServletRequest req,
                        HttpServletResponse resp)
            throws ServletException, IOException {

        List<clienteVo> lista = rd.listar();

        req.setAttribute("listar", lista);

        req.getRequestDispatcher("/views/Cliente/listCliente.jsp")
                .forward(req, resp);
    }

    // CONSULTAR CLIENTE PARA EDITAR
    private void editar(HttpServletRequest req,
                        HttpServletResponse resp)
            throws ServletException, IOException {

        String idTexto = req.getParameter("id");

        try {

            long id = Long.parseLong(idTexto);

            clienteVo cliente = rd.buscarPorId(id);

            if (cliente == null) {
                resp.sendRedirect(req.getContextPath()
                        + "/cliente?accion=consultarCliente");
                return;
            }

            req.setAttribute("cliente", cliente);

            cargarCiudades(req);

            req.getRequestDispatcher("/views/Cliente/editCliente.jsp")
                    .forward(req, resp);

        } catch (NumberFormatException e) {

            resp.sendRedirect(req.getContextPath()
                    + "/cliente?accion=consultarCliente");
        }
    }

    // ACTUALIZAR CLIENTE
    private void actualizar(HttpServletRequest req,
                            HttpServletResponse resp)
            throws ServletException, IOException {

        clienteVo cliente = new clienteVo();

        try {

            long idCliente = Long.parseLong(
                    req.getParameter("idCliente"));

            int idCiudad = Integer.parseInt(
                    req.getParameter("idCiudad"));

            if (idCliente <= 0 || idCiudad <= 0) {
                throw new NumberFormatException();
            }

            String tipoDocumento = req.getParameter("tipoDocumento");
            String numeroDocumento = req.getParameter("numeroDocumento");
            String nombres = req.getParameter("nombres");
            String apellidos = req.getParameter("apellidos");
            String correo = req.getParameter("correo");
            String telefono = req.getParameter("telefono");
            String direccion = req.getParameter("direccion");
            String estado = req.getParameter("estado");

            if (vacio(tipoDocumento) || vacio(numeroDocumento)
                    || vacio(nombres) || vacio(apellidos)
                    || !estadoValido(estado)) {

                req.setAttribute("error",
                        "Verifica los campos obligatorios.");

                editar(req, resp);
                return;
            }

            cliente.setIdCliente(idCliente);
            cliente.setIdCiudad(idCiudad);
            cliente.setTipoDocumento(tipoDocumento.trim());
            cliente.setNumeroDocumento(numeroDocumento.trim());
            cliente.setNombres(nombres.trim());
            cliente.setApellidos(apellidos.trim());
            cliente.setCorreo(correo == null ? null : correo.trim());
            cliente.setTelefono(telefono == null ? null : telefono.trim());
            cliente.setDireccion(direccion == null ? null : direccion.trim());
            cliente.setEstado(estado);

            int resultado = rd.actualizar(cliente);

            if (resultado > 0) {

                resp.sendRedirect(req.getContextPath()
                        + "/cliente?accion=consultarCliente&mensaje=actualizado");

            } else {

                req.setAttribute("error",
                        "No fue posible actualizar el cliente.");

                editar(req, resp);
            }

        } catch (NumberFormatException e) {

            resp.sendRedirect(req.getContextPath()
                    + "/cliente?accion=consultarCliente");
        }
    }

    // CAMBIAR ESTADO DEL CLIENTE
    private void cambiarEstado(HttpServletRequest req,
                               HttpServletResponse resp)
            throws IOException {

        try {

            long idCliente = Long.parseLong(
                    req.getParameter("idCliente"));

            String estado = req.getParameter("estado");

            if (idCliente > 0 && estadoValido(estado)) {
                rd.estado(idCliente, estado);
            }

        } catch (NumberFormatException e) {
            System.out.println("ID de cliente inválido.");
        }

        resp.sendRedirect(req.getContextPath()
                + "/cliente?accion=consultarCliente");
    }

    // ELIMINAR CLIENTE (BAJA LÓGICA)
    private void eliminar(HttpServletRequest req,
                          HttpServletResponse resp)
            throws IOException {

        try {

            long idCliente = Long.parseLong(
                    req.getParameter("idCliente"));

            if (idCliente > 0) {
                rd.eliminar(idCliente);
            }

        } catch (NumberFormatException e) {
            System.out.println("ID de cliente inválido.");
        }

        resp.sendRedirect(req.getContextPath()
                + "/cliente?accion=consultarCliente");
    }

    // VALIDAR CAMPOS VACÍOS
    private boolean vacio(String valor) {

        return valor == null || valor.trim().isEmpty();
    }
}