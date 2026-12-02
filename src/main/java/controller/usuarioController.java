package controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.usuarioDao;
import model.usuarioVo;

public class usuarioController extends HttpServlet {

    private usuarioDao rd = new usuarioDao();

    // VERIFICAR QUE SEA ADMINISTRADOR
    private boolean validarAdministrador(
            HttpServletRequest req,
            HttpServletResponse resp) throws IOException {

        HttpSession sesion = req.getSession(false);

        if (sesion == null
                || sesion.getAttribute("username") == null) {

            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return false;
        }

        String nivel = (String) sesion.getAttribute("nivel");

        if (!"1".equals(nivel)) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN,
                    "No tienes permisos para gestionar usuarios.");
            return false;
        }

        return true;
    }

    // VALIDAR ESTADOS
    private boolean estadoValido(String estado) {

        return "ACTIVO".equals(estado)
                || "INACTIVO".equals(estado)
                || "BLOQUEADO".equals(estado);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!validarAdministrador(req, resp)) {
            return;
        }

        String accion = req.getParameter("accion");

        if (accion == null) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "No se especificó una acción.");
            return;
        }

        switch (accion) {

            case "index":
                req.getRequestDispatcher("/index.jsp").forward(req, resp);
                break;

            case "añadirUsuario":
                formulario(req, resp);
                break;

            case "consultarUsuario":
                listar(req, resp);
                break;

            case "editarUsuario":
                editar(req, resp);
                break;

            default:
                resp.sendError(HttpServletResponse.SC_BAD_REQUEST,
                        "Acción no válida.");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!validarAdministrador(req, resp)) {
            return;
        }

        req.setCharacterEncoding("UTF-8");

        String accion = req.getParameter("accion");

        if (accion == null) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "No se especificó una acción.");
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
                resp.sendError(HttpServletResponse.SC_BAD_REQUEST,
                        "Acción no válida.");
                break;
        }
    }

    // ABRIR FORMULARIO DE REGISTRO
    private void formulario(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.getRequestDispatcher("/views/Usuario/addUsuario.jsp")
                .forward(req, resp);
    }

    // REGISTRAR USUARIO
    private void add(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {

            String nombres = req.getParameter("nombres");
            String apellidos = req.getParameter("apellidos");
            String tipoDocumento = req.getParameter("tipoDocumento");
            String numeroDocumento = req.getParameter("numeroDocumento");
            String correo = req.getParameter("correo");
            String nombreUsuario = req.getParameter("nombreUsuario");
            String password = req.getParameter("password");
            String telefono = req.getParameter("telefono");
            String idRol = req.getParameter("idRol");
            String estado = req.getParameter("estado");

            if (vacio(nombres) || vacio(apellidos)
                    || vacio(tipoDocumento) || vacio(numeroDocumento)
                    || vacio(correo) || vacio(nombreUsuario)
                    || vacio(password) || vacio(idRol)
                    || vacio(estado)) {

                req.setAttribute("error",
                        "Completa todos los campos obligatorios.");

                formulario(req, resp);
                return;
            }

            long rol = Long.parseLong(idRol);

            if (rol < 1 || rol > 3 || !estadoValido(estado)) {
                throw new IllegalArgumentException("Datos no válidos.");
            }

            usuarioVo usuario = new usuarioVo();

            usuario.setNombres(nombres.trim());
            usuario.setApellidos(apellidos.trim());
            usuario.setTipoDocumento(tipoDocumento);
            usuario.setNumeroDocumento(numeroDocumento.trim());
            usuario.setCorreo(correo.trim());
            usuario.setNombreUsuario(nombreUsuario.trim());
            usuario.setPasswordHash(password);
            usuario.setTelefono(telefono);
            usuario.setIdRol(rol);
            usuario.setEstado(estado);

            rd.add(usuario);

            resp.sendRedirect(req.getContextPath()
                    + "/usuario?accion=consultarUsuario&registro=exitoso");

        } catch (NumberFormatException e) {

            req.setAttribute("error", "El cargo seleccionado no es válido.");
            formulario(req, resp);

        } catch (Exception e) {

            System.out.println("Error al registrar usuario: " + e.getMessage());

            req.setAttribute("error",
                    "No fue posible registrar el usuario. "
                    + "Verifica los datos y que no estén duplicados.");

            formulario(req, resp);
        }
    }

    // CONSULTAR TODOS LOS USUARIOS
    private void listar(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {

            List<usuarioVo> usuarioList = rd.listar();

            req.setAttribute("listar", usuarioList);

            req.getRequestDispatcher("/views/Usuario/listUsuario.jsp")
                    .forward(req, resp);

        } catch (Exception e) {

            System.out.println("Error al consultar usuarios: " + e.getMessage());

            req.setAttribute("error",
                    "No fue posible consultar los usuarios.");

            req.getRequestDispatcher("/views/Usuario/listUsuario.jsp")
                    .forward(req, resp);
        }
    }

    // CONSULTAR USUARIO PARA EDITAR
    private void editar(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {

            String id = req.getParameter("idUsuario");

            if (vacio(id)) {
                resp.sendRedirect(req.getContextPath()
                        + "/usuario?accion=consultarUsuario");
                return;
            }

            long idUsuario = Long.parseLong(id);

            if (idUsuario <= 0) {
                throw new NumberFormatException();
            }

            List<usuarioVo> usuarioLists = rd.listarUsuarios(idUsuario);

            if (usuarioLists.isEmpty()) {
                resp.sendRedirect(req.getContextPath()
                        + "/usuario?accion=consultarUsuario&error=noEncontrado");
                return;
            }

            req.setAttribute("usuarioLists", usuarioLists);

            req.getRequestDispatcher("/views/Usuario/editUsuario.jsp")
                    .forward(req, resp);

        } catch (Exception e) {

            System.out.println("Error al consultar usuario: " + e.getMessage());

            resp.sendRedirect(req.getContextPath()
                    + "/usuario?accion=consultarUsuario&error=consulta");
        }
    }

    // ACTUALIZAR USUARIO
    private void actualizar(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {

            String idUsuario = req.getParameter("idUsuario");
            String nombres = req.getParameter("nombres");
            String apellidos = req.getParameter("apellidos");
            String tipoDocumento = req.getParameter("tipoDocumento");
            String numeroDocumento = req.getParameter("numeroDocumento");
            String correo = req.getParameter("correo");
            String nombreUsuario = req.getParameter("nombreUsuario");
            String password = req.getParameter("password");
            String telefono = req.getParameter("telefono");
            String idRol = req.getParameter("idRol");
            String estado = req.getParameter("estado");

            if (vacio(idUsuario) || vacio(nombres)
                    || vacio(apellidos) || vacio(tipoDocumento)
                    || vacio(numeroDocumento) || vacio(correo)
                    || vacio(nombreUsuario) || vacio(idRol)
                    || vacio(estado)) {

                req.setAttribute("error",
                        "Completa todos los campos obligatorios.");

                editar(req, resp);
                return;
            }

            long id = Long.parseLong(idUsuario);
            long rol = Long.parseLong(idRol);

            if (id <= 0 || rol < 1 || rol > 3
                    || !estadoValido(estado)) {
                throw new IllegalArgumentException("Datos no válidos.");
            }

            usuarioVo usuario = new usuarioVo();

            usuario.setIdUsuario(id);
            usuario.setNombres(nombres.trim());
            usuario.setApellidos(apellidos.trim());
            usuario.setTipoDocumento(tipoDocumento);
            usuario.setNumeroDocumento(numeroDocumento.trim());
            usuario.setCorreo(correo.trim());
            usuario.setNombreUsuario(nombreUsuario.trim());
            usuario.setPasswordHash(password == null ? "" : password);
            usuario.setTelefono(telefono);
            usuario.setIdRol(rol);
            usuario.setEstado(estado);

            rd.actualizar(usuario);

            resp.sendRedirect(req.getContextPath()
                    + "/usuario?accion=consultarUsuario&actualizacion=exitosa");

        } catch (NumberFormatException e) {

            req.setAttribute("error",
                    "El identificador o el cargo seleccionado no es válido.");

            editar(req, resp);

        } catch (Exception e) {

            System.out.println("Error al actualizar usuario: " + e.getMessage());

            req.setAttribute("error",
                    "No fue posible actualizar el usuario. "
                    + "Verifica que los datos no estén duplicados.");

            editar(req, resp);
        }
    }

    // CAMBIAR ESTADO DEL USUARIO
    private void cambiarEstado(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {

            String idUsuario = req.getParameter("idUsuario");
            String estado = req.getParameter("estado");

            if (vacio(idUsuario) || vacio(estado)
                    || !estadoValido(estado)) {

                throw new IllegalArgumentException("Datos no válidos.");
            }

            long id = Long.parseLong(idUsuario);

            if (id <= 0) {
                throw new IllegalArgumentException("Identificador no válido.");
            }

            rd.estado(id, estado);

            resp.sendRedirect(req.getContextPath()
                    + "/usuario?accion=consultarUsuario&estado=actualizado");

        } catch (Exception e) {

            System.out.println("Error al cambiar estado: " + e.getMessage());

            resp.sendRedirect(req.getContextPath()
                    + "/usuario?accion=consultarUsuario&error=estado");
        }
    }

    // ELIMINACION LOGICA DEL USUARIO
    private void eliminar(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {

            String idUsuario = req.getParameter("idUsuario");

            if (vacio(idUsuario)) {
                throw new IllegalArgumentException("Falta el identificador.");
            }

            long id = Long.parseLong(idUsuario);

            if (id <= 0) {
                throw new IllegalArgumentException("Identificador no válido.");
            }

            rd.eliminar(id);

            resp.sendRedirect(req.getContextPath()
                    + "/usuario?accion=consultarUsuario&eliminacion=exitosa");

        } catch (Exception e) {

            System.out.println("Error al dar de baja usuario: " + e.getMessage());

            resp.sendRedirect(req.getContextPath()
                    + "/usuario?accion=consultarUsuario&error=eliminacion");
        }
    }

    // VALIDAR CAMPOS VACIOS
    private boolean vacio(String valor) {
        return valor == null || valor.trim().isEmpty();
    }
}