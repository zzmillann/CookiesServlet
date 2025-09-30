<%--
  Created by IntelliJ IDEA.
  User: alumnot
  Date: 29/9/25
  Time: 19:26
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Cookkie</title>
</head>
<body>

<%
    String color = "#ffffff";
    final String COOKIE_NAME = "colorfondo";


    //BUCLE PARA VER EL VALOR DE LAS COOKIES
    if(request.getCookies() != null){
        for (Cookie cookie : request.getCookies()){
            if(cookie.getName().equals(COOKIE_NAME)){
                color = cookie.getValue();
                break;
            }
        }
    }
%>
<h1>Elige tu color de fondo</h1>
<form action="preferencias" method="POST">
    <label for="color">Color:</label>
    <input type="color" name="color" id="color" value="<%=color%>">
    <button type="submit">Guardar</button>
</form>

<p>
    <a href="index.jsp">Volver a inicio</a>
    <a href="preferencias?accion=borrar">Borrar preferencia</a>
</p>
</body>
</html>
