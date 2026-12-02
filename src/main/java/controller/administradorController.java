package controller;

import java.io.IOException;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.dashboardAdminVo;
import model.solicitudDao;

public class administradorController extends HttpServlet {

    private solicitudDao solicitudDAO = new solicitudDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession sesion = req.getSession(false);

        // VERIFICAR SESION ACTIVA
        if (sesion == null || sesion.getAttribute("username") == null) {

            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        // VERIFICAR ROL DE ADMINISTRADOR
        String nivel = (String) sesion.getAttribute("nivel");

        if (!"1".equals(nivel)) {

            resp.sendError(HttpServletResponse.SC_FORBIDDEN,
                    "No tienes permisos para acceder a este módulo.");

            return;
        }

        String accion = req.getParameter("accion");

        if ("dashboardAdmin".equals(accion)) {

            // CONSULTAR INDICADORES
            dashboardAdminVo indicadores =
                    solicitudDAO.consultarIndicadoresAdmin();

            // CONSULTAR SOLICITUDES DE LOS ULTIMOS SEIS MESES
            Map<String, Integer> solicitudesMes =
                    solicitudDAO.consultarSolicitudesUltimosSeisMeses();

            // ENVIAR DATOS A LA VISTA
            req.setAttribute("indicadores", indicadores);
            req.setAttribute("solicitudesMes", solicitudesMes);

            req.getRequestDispatcher(
                    "/views/Administrador/dashboardAdmin.jsp")
                    .forward(req, resp);

        } else {

            resp.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Acción no válida.");
        }
    }
}