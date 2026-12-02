
package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.clienteDao;
import model.dashboardAsesorVo;
import model.solicitudDao;
import model.historialSolicitudDao;

public class asesorController extends HttpServlet {

    private solicitudDao solicitudDAO = new solicitudDao();
    private clienteDao clienteDAO = new clienteDao();
    private historialSolicitudDao historialDAO =
            new historialSolicitudDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession sesion = req.getSession(false);

        // VERIFICAR SESION ACTIVA
        if (sesion == null || sesion.getAttribute("username") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        // VERIFICAR ROL DEL USUARIO
        String nivel = (String) sesion.getAttribute("nivel");

        if (!"2".equals(nivel)) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN,
                    "No tienes permisos para acceder a este módulo.");
            return;
        }

        String accion = req.getParameter("accion");

        if ("dashboardAsesor".equals(accion)) {

            // OBTENER ID DEL ASESOR
            Object idSesion = sesion.getAttribute("idUsuario");

            if (!(idSesion instanceof Number)) {
                resp.sendError(HttpServletResponse.SC_UNAUTHORIZED,
                        "No se pudo identificar al asesor.");
                return;
            }

            long idAsesor = ((Number) idSesion).longValue();

            // CONSULTAR INDICADORES DE SOLICITUDES
            dashboardAsesorVo indicadores =
                    solicitudDAO.consultarIndicadoresAsesor(idAsesor);

            // CONSULTAR CANTIDAD DE CLIENTES
            int clientesRegistrados =
                    clienteDAO.contarClientesPorAsesor(idAsesor);

            indicadores.setClientesRegistrados(clientesRegistrados);

            // CONSULTAR ACTIVIDAD RECIENTE
            indicadores.setActividadReciente(
                    historialDAO.listarActividadRecientePorAsesor(idAsesor));

            // ENVIAR DATOS AL DASHBOARD
            req.setAttribute("indicadores", indicadores);

            req.getRequestDispatcher(
                    "/views/Asesor/dashboardAsesor.jsp")
                    .forward(req, resp);

        } else {

            resp.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Acción no válida.");
        }
    }
}