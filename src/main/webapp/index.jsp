<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>cookie</title>
</head>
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
<body style="background-color: <%=color%>">



<h1><%= "Bienvenido" %>
</h1>
<br/>
<p>color de fondo actual :<strong><%=color%></strong></p>
<p>quieres cambiar el color de fondo?</p>
<ul>
    <li><a href="color.jsp">si, cambiar color</a></li>
    <li><a href="preferencias"></a>borrar la preferencia</li>
</ul>
</body>
</html>