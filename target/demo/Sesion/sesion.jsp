<%
    HttpSession sesion = request.getSession(false);

    if (sesion == null || sesion.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String nombre = String.valueOf(sesion.getAttribute("username"));
%>