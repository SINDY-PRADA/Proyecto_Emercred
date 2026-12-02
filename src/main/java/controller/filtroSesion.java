
package controller;

import java.io.IOException;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class filtroSesion implements Filter {

    @Override
    public void init(FilterConfig filterConfig)
            throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request,
                         ServletResponse response,
                         FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        // Evitar que el navegador almacene las respuestas
        resp.setHeader("Cache-Control",
                "no-store, no-cache, must-revalidate, private");
        resp.setHeader("Pragma", "no-cache");
        resp.setDateHeader("Expires", 0);

        String ruta = req.getRequestURI()
                .substring(req.getContextPath().length());

        // Rutas públicas
        boolean rutaPublica =
                ruta.equals("/login.jsp")
                || ruta.equals("/login")
                || ruta.equals("/index.jsp")
                || ruta.startsWith("/assets/")
                || ruta.startsWith("/css/")
                || ruta.startsWith("/js/")
                || ruta.startsWith("/images/")
                || ruta.startsWith("/img/");

        if (rutaPublica) {
            chain.doFilter(request, response);
            return;
        }

        // Comprobar sesión sin crear una nueva
        HttpSession sesion = req.getSession(false);

        if (sesion == null
                || sesion.getAttribute("username") == null
                || sesion.getAttribute("nivel") == null) {

            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
    }
}
