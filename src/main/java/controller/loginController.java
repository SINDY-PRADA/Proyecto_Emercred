package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.Operaciones;

public class loginController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        resp.sendRedirect(req.getContextPath() + "/login.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String nombre = req.getParameter("txtUsuario");
        String contra = req.getParameter("txtContra");

        if (nombre == null || nombre.trim().isEmpty()
                || contra == null || contra.trim().isEmpty()) {

            resp.sendRedirect(req.getContextPath()
                    + "/login.jsp?error=campos");

            return;
        }

        Operaciones op = new Operaciones();

        int rol = op.loguear(nombre.trim(), contra);

        if (rol == 0) {

            resp.sendRedirect(req.getContextPath()
                    + "/login.jsp?error=credenciales");

            return;
        }

        // OBTENER IDENTIFICADOR DEL USUARIO
        long idUsuario = op.obtenerIdUsuario(nombre.trim());

        if (idUsuario <= 0) {

            resp.sendRedirect(req.getContextPath()
                    + "/login.jsp?error=sesion");

            return;
        }

        String ruta;

        switch (rol) {

            case 1:
                ruta = "/administrador?accion=dashboardAdmin";
                break;

            case 2:
                ruta = "/asesor?accion=dashboardAsesor";
                break;

            case 3:
                ruta = "/analista?accion=dashboardAnalista";
                break;

            default:
                resp.sendRedirect(req.getContextPath()
                        + "/login.jsp?error=credenciales");
                return;
        }

        // CREAR UNA SESIÓN NUEVA
        HttpSession sesionAnterior = req.getSession(false);

        if (sesionAnterior != null) {
            sesionAnterior.invalidate();
        }

        HttpSession sesion = req.getSession(true);

        sesion.setAttribute("username", nombre.trim());
        sesion.setAttribute("nivel", String.valueOf(rol));
        sesion.setAttribute("idUsuario", idUsuario);

        resp.sendRedirect(req.getContextPath() + ruta);
    }
}