
package controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.solicitudDao;
import model.solicitudListadoVo;

public class analistaController extends HttpServlet {

    private solicitudDao solicitudDAO = new solicitudDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession sesion = req.getSession(false);

        // VERIFICAR QUE EXISTA UNA SESIÓN ACTIVA
        if (sesion == null || sesion.getAttribute("username") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        // VERIFICAR QUE SEA ANALISTA
        String nivel = (String) sesion.getAttribute("nivel");

        if (!"3".equals(nivel)) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN,
                    "No tienes permisos para acceder a este módulo.");
            return;
        }

        String accion = req.getParameter("accion");

        if ("dashboardAnalista".equals(accion)) {

            // RECUPERAR ID DEL ANALISTA
            long idUsuario = ((Number) sesion.getAttribute("idUsuario"))
                    .longValue();

            // CONSULTAR SOLICITUDES ASIGNADAS
            List<solicitudListadoVo> solicitudes =
                    solicitudDAO.listarPorUsuario(3, idUsuario);

            // CONTAR SOLICITUDES POR ESTADO
            int totalSolicitudes = solicitudes.size();
            int pendientes = 0;
            int enRevision = 0;
            int aprobadas = 0;
            int rechazadas = 0;

            for (solicitudListadoVo solicitud : solicitudes) {

                String estado = solicitud.getEstadoCodigo();

                if ("PENDIENTE".equals(estado)) {
                    pendientes++;
                } else if ("EN_REVISION".equals(estado)) {
                    enRevision++;
                } else if ("APROBADO".equals(estado)) {
                    aprobadas++;
                } else if ("RECHAZADO".equals(estado)) {
                    rechazadas++;
                }
            }

            // ENVIAR INDICADORES AL DASHBOARD
            req.setAttribute("totalSolicitudes", totalSolicitudes);
            req.setAttribute("pendientes", pendientes);
            req.setAttribute("enRevision", enRevision);
            req.setAttribute("aprobadas", aprobadas);
            req.setAttribute("rechazadas", rechazadas);

            req.getRequestDispatcher(
                    "/views/Analista/dashboardAnalista.jsp")
                    .forward(req, resp);

        } else {

            resp.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Acción no válida.");
        }
    }
}
