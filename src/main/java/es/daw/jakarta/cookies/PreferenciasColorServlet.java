package es.daw.jakarta.cookies;

import java.io.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

@WebServlet(name = "helloServlet", value = "/preferencias")
public class PreferenciasColorServlet extends HttpServlet {
    private String message;
    private static final String COOKIE_NAME = "colorfondo";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String accion = req.getParameter("accion");
        if(accion != null){
            if(accion.equals("borrar")){
                Cookie cookie = new Cookie(COOKIE_NAME, "");
                cookie.setMaxAge(0);
                cookie.setPath("/");
                resp.addCookie(cookie);
            }

        }
        resp.sendRedirect(req.getContextPath() + "/index.jsp");
    }

    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {


        String color = request.getParameter("color");

        // crear una cookie

        if(color != null && !color.isBlank()){
            Cookie cookie = new Cookie(COOKIE_NAME, color);
            cookie.setMaxAge(7 * 24 * 60 * 60);
            cookie.setPath("/"); //se envia en todas las rutas
            cookie.setHttpOnly(true); // si lo pones la cookie solo podra ser accesible por el servidor http/https pero novia javascript
            response.addCookie(cookie); // añadir la cookie
        }

        response.sendRedirect(request.getContextPath() + "/index.jsp");
    }
}