<%-- 
    Document   : login
    Created on : 08/04/2026, 11:35:24 AM
    Author     : Estudiante203
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="conect.conectar" %>
<%@ page import="java.sql.*" %>

<%
    String mensaje = "";
    if(request.getMethod().equalsIgnoreCase("POST")){
        String login = request.getParameter("username");  
        String password = request.getParameter("password");

        try {
            Connection con = conectar.getConection();
            String sql = "SELECT * FROM usuarios WHERE login=? AND password=? AND estado='activo'";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, login);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if(rs.next()){
                session.setAttribute("usuario", rs.getString("usuario")); 
               session.setAttribute("rol",rs.getString("rol"));
                response.sendRedirect("index.html");                       
            } else {
                mensaje = "Usuario o contraseña incorrectos, o cuenta inactiva";
            }

            rs.close();
            ps.close();
            con.close();
        } catch(Exception e){
            mensaje = "Error de conexión: " + e.getMessage();
        }
    }
%>


<html>
<head>
    <meta charset="UTF-8">
    <title>Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5" style="max-width:400px;">
    <h2 class="text-center mb-4">Acceso al Sistema</h2>
    <form method="post" class="p-4 border rounded shadow-sm bg-light">
        <input type="text" name="username" placeholder="Usuario" class="form-control mb-3" required>
        <input type="password" name="password" placeholder="Contraseña" class="form-control mb-3" required>
        <button type="submit" class="btn btn-success w-100">Ingresar</button>
        <% if(!mensaje.isEmpty()){ %>
            <p class="text-danger mt-2"><%= mensaje %></p>
        <% } %>
    </form>
</div>
</body>
</html>