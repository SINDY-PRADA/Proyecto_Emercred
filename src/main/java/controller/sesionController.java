
package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class sesionController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        cerrarSesion(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        cerrarSesion(req, resp);
    }

    // CERRAR SESIÓN
    private void cerrarSesion(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        // Evitar que el navegador almacene esta respuesta
        resp.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        resp.setHeader("Pragma", "no-cache");
        resp.setDateHeader("Expires", 0);

        // Obtener la sesión existente
        HttpSession sesion = req.getSession(false);

        // Destruir completamente la sesión
        if (sesion != null) {
            sesion.invalidate();
        }

        // Redirigir al login
        resp.sendRedirect(req.getContextPath() + "/login.jsp");
    }
}